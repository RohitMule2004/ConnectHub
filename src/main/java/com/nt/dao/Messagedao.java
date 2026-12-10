package com.nt.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.nt.entity.Message;

@Repository
public class Messagedao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Fetch messages of a conversation
    public List<Message> getMessages(Long conversationId) {

        String sql = """
            SELECT *
            FROM messages
            WHERE conversation_id = ?
            AND deleted_at IS NULL
            ORDER BY created_at ASC
        """;

        return jdbcTemplate.query(
            sql,
            new BeanPropertyRowMapper<>(Message.class),
            conversationId
        );
    }

    // Save new message
    public int saveMessage(Message message) {

        String sql = """
            INSERT INTO messages
            (conversation_id, sender_id, message_type, content, created_at)
            VALUES (?, ?, ?, ?, CURRENT_TIMESTAMP)
        """;

        return jdbcTemplate.update(
            sql,
            message.getConversationId(),
            message.getSenderId(),
            message.getMessageType(),
            message.getContent()
        );
    }
}