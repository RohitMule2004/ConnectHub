
package com.nt.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nt.dao.ConversationDao;
import com.nt.dao.Messagedao;
import com.nt.entity.ChatFriend;
import com.nt.entity.Message;

@Service
public class ChatService {

    @Autowired
    private ConversationDao conversationDao;

    @Autowired
    private Messagedao messagedao;

    // Get friends
    public List<ChatFriend> getFriends(Long currentUserId) {
        return conversationDao.getFriends(currentUserId);
    }

    // Get messages
    public List<Message> getMessages(Long conversationId) {
        return messagedao.getMessages(conversationId);
    }

    // Save message
    public int saveMessage(Message message) {
        return messagedao.saveMessage(message);
    }
}
