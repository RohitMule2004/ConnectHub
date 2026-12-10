
package com.nt.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.nt.entity.Users;
import com.nt.service.AuthSevice;
import com.nt.service.ChatService;

import jakarta.servlet.http.HttpSession;

@Controller
@SessionAttributes("user")
public class AuthController {

    @Autowired
    private AuthSevice authService;

    @Autowired
    private ChatService chatService;

    // Open login page
    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    // Login authentication
    @PostMapping("/login")
    public String login(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            RedirectAttributes redirectAttributes,Model model) {

        Users users = authService.login(email, password);
        //session.setAttribute("user", users);
        model.addAttribute("user", users);

        if (users == null) {
            redirectAttributes.addFlashAttribute(
                "loginError",
                "Invalid email or password. Please try again."
            );

            return "redirect:/login";
        }

        // Store logged-in user in session
        session.setAttribute("loggedInUser", users);
        session.setAttribute("userId", users.getUserId());

        return "redirect:/dashboard";
    }
    // Open dashboard
    @GetMapping("/dashboard")
    public String dashboard(
            HttpSession session,
            Model model) {

        Long currentUserId =
                (Long) session.getAttribute("userId");

        if (currentUserId == null) {
            return "redirect:/login";
        }

        model.addAttribute(
                "friends",
                chatService.getFriends(currentUserId)
        );

        model.addAttribute("currentUserId", currentUserId);

        return "dashboard";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }
}
