package com.nt.controller;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import com.mysql.cj.Session;
import com.nt.entity.ChatFriend;
import com.nt.entity.Message;
import com.nt.service.ChatService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

/*@Controller
@RequestMapping("/chat")
public class ChatController {


Here, /chat is the common URL for all methods in this controller.*/


@Controller
@RequestMapping("/chat")
public class ChatController {

    @Autowired
    private ChatService chatService;

    // Temporary user ID for testing i have to use the session later here
    private Long getCurrentUserId(HttpSession session) {
       // return 1L; // change it to 1 later   //2 
        return (Long) session.getAttribute("userId"); //by  session later 
    }

    // Load friends
    private List<ChatFriend> loadFriends(Model model,HttpSession session ) {

    	// hardcoded 2l is inserted
        Long currentUserId = getCurrentUserId(session);

        List<ChatFriend> friends =
                chatService.getFriends(currentUserId);

        model.addAttribute("friends", friends);
        model.addAttribute("currentUserId", currentUserId);

        return friends;
    }

    // Open chat dashboard
    @GetMapping
    public String openChatDashboard(Model model,HttpSession session) {

        loadFriends(model,session);

        return "dashboard";
    }

    @GetMapping("/conversation")
    public String openConversation(
            @RequestParam("conversationId") Long conversationId,
            Model model,
            HttpSession session) {

        Long currentUserId = getCurrentUserId(session);

        if (currentUserId == null) {
            return "redirect:/login";
        }

        List<ChatFriend> friends = loadFriends(model, session);

        ChatFriend selectedFriend = null;

        for (ChatFriend friend : friends) {

            if (friend.getConversationId().equals(conversationId)) {

                selectedFriend = friend;
                break;
            }
        }

        // Check whether this conversation belongs to the logged-in user
        if (selectedFriend == null) {
            return "redirect:/chat";
        }

        model.addAttribute("activeFriend", selectedFriend);

        List<Message> messages =
                chatService.getMessages(conversationId);

        model.addAttribute("conversationId", conversationId);
        model.addAttribute("messages", messages);

        return "dashboard";
    }

    // Send message
    @PostMapping("/send")
    
    public String sendMessage(
            @RequestParam("conversationId") Long conversationId,
            @RequestParam("content") String content,HttpSession session) {
       // <input type="text" name="content" placeholder="Type a message..." required style="flex: 1; padding: 8px;" />

        Long currentUserId = getCurrentUserId(session);

        if (content == null || content.trim().isEmpty())
        {
            return "redirect:/chat/conversation?conversationId="
                    + conversationId;
        }

        Message message = new Message();

        message.setConversationId(conversationId);
//        message.setSenderId(getCurrentUserId());
      message.setSenderId(currentUserId);

        message.setMessageType("TEXT");  
        message.setContent(content.trim()); // space will be removed 

        chatService.saveMessage(message);
        System.out.println(message);

        return "redirect:/chat/conversation?conversationId="
                + conversationId;
    }
    
    
    @PostMapping("/send-file")
    public String sendFile(
            @RequestParam("conversationId") Long conversationId,
            @RequestParam("attachment") MultipartFile attachment,
            HttpServletRequest request,HttpSession session) {

    	// in the multipartFile file is strored // in form input type is file 
    	//note the file will be stored temprary on server whent we clean it he file will removed 
        Long currentUserId = getCurrentUserId(session);

        try {

            if (attachment.isEmpty()) {
                return "redirect:/chat/conversation?conversationId=" + conversationId;
            }

            // Get uploads folder inside deployed application
            String uploadPath = request.getServletContext()
                                       .getRealPath("/uploads");
            System.out.println("Upload path: " + uploadPath);

            if (uploadPath == null) {
                throw new IOException("Upload folder path is not available");
            }

            // Create folder if it does not exist
            Path uploadDir = Path.of(uploadPath);
            Files.createDirectories(uploadDir);
            System.out.println("Folder created: " + Files.exists(uploadDir));

            // Get original file extension
            String originalName = attachment.getOriginalFilename();

            String extension = originalName.substring(
                    originalName.lastIndexOf(".")).toLowerCase();

            // Allow only selected file types
            List<String> allowedExtensions =
                    List.of(".png", ".jpg", ".jpeg", ".gif",
                            ".webp", ".pdf");

            if (!allowedExtensions.contains(extension)) {
                return "redirect:/chat/conversation?conversationId=" + conversationId;
            }

            // Generate unique filename
            String newFileName = UUID.randomUUID() + extension;

            // Save physical file
            Path filePath = uploadDir.resolve(newFileName);

            Files.copy(attachment.getInputStream(), filePath);
            
            System.out.println("File saved: " + Files.exists(filePath));
            System.out.println("Saved at: " + filePath);

            // Prepare Message object
            Message message = new Message();

            message.setConversationId(conversationId);
            message.setSenderId(currentUserId);

            if (extension.matches("\\.(png|jpg|jpeg|gif|webp)")) {
                message.setMessageType("IMAGE");
            } else {
                message.setMessageType("FILE");
            }

            // Store relative file path in database
            message.setContent("/uploads/" + newFileName);

            // Reuse existing service and DAO
            chatService.saveMessage(message);

            System.out.println("File uploaded successfully: " + newFileName);

        } catch (IOException e) {
            e.printStackTrace();
        }

        return "redirect:/chat/conversation?conversationId=" + conversationId;
    }
    
	/*
	 * @PostMapping("/send-file") public String sendFile(
	 * 
	 * @RequestParam("conversationId") Long conversationId,
	 * 
	 * @RequestParam("attachment") MultipartFile attachment,
	 * 
	 * @RequestParam(value = "content", required = false) String content) {
	 * 
	 * // File upload logic will be added here
	 * 
	 * System.out.println("Conversation ID: " + conversationId);
	 * 
	 * System.out.println("File: " + attachment.getOriginalFilename());
	 * 
	 * System.out.println("Content: " + content);
	 * 
	 * return "redirect:/chat/conversation?conversationId=" + conversationId; }
	 */
    
    // Search contacts i will implement later
    @GetMapping("/search")
    public String searchContacts(
            @RequestParam("query") String query,
            Model model,HttpSession session) {
    	

        loadFriends(model,session);

        return "dashboard";
    }
}


/*
 * package com.nt.controller;
 * 
 * import java.util.List;
 * 
 * import org.springframework.beans.factory.annotation.Autowired; import
 * org.springframework.stereotype.Controller; import
 * org.springframework.ui.Model; import
 * org.springframework.web.bind.annotation.*;
 * 
 * import com.nt.entity.ChatFriend; import com.nt.service.ChatService;
 * 
 * @Controller
 * 
 * @RequestMapping("/chat") public class ChatController {
 * 
 * @Autowired private ChatService chatService;
 * 
 * // Load friends in the dashboard private void loadFriends(Model model) {
 * 
 * // Temporary user ID for testing Long currentUserId = 1L;
 * 
 * List<ChatFriend> friends = chatService.getFriends(currentUserId);
 * 
 * model.addAttribute("friends", friends); model.addAttribute("currentUserId",
 * currentUserId); }
 * 
 * // Open chat dashboard
 * 
 * @GetMapping public String openChatDashboard(Model model) {
 * 
 * loadFriends(model);
 * 
 * return "dashboard"; }
 * 
 * // Open selected conversation
 * 
 * @GetMapping("/conversation") public String openConversation(
 * 
 * @RequestParam("conversationId") Long conversationId, Model model) {
 * 
 * loadFriends(model);
 * 
 * model.addAttribute("conversationId", conversationId);
 * 
 * return "dashboard"; }
 * 
 * // Send message
 * 
 * @PostMapping("/send") public String sendMessage(
 * 
 * @RequestParam("conversationId") Long conversationId,
 * 
 * @RequestParam("content") String content) {
 * 
 * // Message implementation will be added next
 * 
 * return "redirect:/chat/conversation?conversationId=" + conversationId; }
 * 
 * // Search contacts
 * 
 * @GetMapping("/search") public String searchContacts(
 * 
 * @RequestParam("query") String query, Model model) {
 * 
 * loadFriends(model);
 * 
 * return "dashboard"; } }
 * 
 * 
 * 
 * 
 * 
 * 
 * 
 * 
 * 
 * package com.nt.controller;
 * 
 * import java.util.List;
 * 
 * import org.springframework.beans.factory.annotation.Autowired; import
 * org.springframework.stereotype.Controller; import
 * org.springframework.ui.Model; import
 * org.springframework.web.bind.annotation.GetMapping; import
 * org.springframework.web.bind.annotation.PostMapping; import
 * org.springframework.web.bind.annotation.RequestMapping; import
 * org.springframework.web.bind.annotation.RequestParam;
 * 
 * import com.nt.entity.ChatFriend; import com.nt.service.ChatService;
 * 
 * @Controller
 * 
 * @RequestMapping("/chat") public class ChatController {
 * 
 * @Autowired private ChatService chatService;
 * 
 * // Open chat dashboard
 * 
 * @GetMapping public String openChatDashboard(Model model) {
 * 
 * // TEMPORARY: Use your actual user ID Long currentUserId = 1L;
 * 
 * List<ChatFriend> friends = chatService.getFriends(currentUserId);
 * 
 * model.addAttribute("friends", friends);
 * 
 * return "dashboard"; }
 * 
 * // Open selected conversation
 * 
 * @GetMapping("/conversation") public String openConversation(
 * 
 * @RequestParam("conversationId") Long conversationId, Model model) {
 * 
 * model.addAttribute("conversationId", conversationId);
 * 
 * return "dashboard"; }
 * 
 * // Send message
 * 
 * @PostMapping("/send") public String sendMessage(
 * 
 * @RequestParam("conversationId") Long conversationId,
 * 
 * @RequestParam("content") String content) {
 * 
 * // We will implement this next
 * 
 * return "redirect:/chat/conversation?conversationId=" + conversationId; }
 * 
 * // Search contacts
 * 
 * @GetMapping("/search") public String searchContacts(
 * 
 * @RequestParam("query") String query, Model model) {
 * 
 * // We will implement this later
 * 
 * return "dashboard"; } }
 */