package com.nt.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.nt.entity.ChatFriend;

@Repository
public class ConversationDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public List<ChatFriend> getFriends(Long currentUserId) {

        String sql =
        """
        SELECT
            other.conversation_id AS conversationId,
            u.user_id AS userId,
            u.username AS username

        FROM conversation_members mine

        JOIN conversation_members other
            ON mine.conversation_id = other.conversation_id

        JOIN users u
            ON other.user_id = u.user_id

        WHERE mine.user_id = ?
          AND other.user_id != ?
          AND mine.left_at IS NULL
          AND other.left_at IS NULL
        """;

        return jdbcTemplate.query(
            sql,
            new BeanPropertyRowMapper<>(ChatFriend.class),
            currentUserId,
            currentUserId
        );
    }
}