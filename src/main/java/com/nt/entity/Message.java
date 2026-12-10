package com.nt.entity;

import java.time.LocalDateTime;

public class Message {

    private Long messageId;
    private Long conversationId;  //used 
    private Long senderId;        //used 

    private String messageType;    //used 
    private String content;        // used other i will use after 

    private Long replyToMessageId;

    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private LocalDateTime deletedAt;
    
    public Message() {
		// TODO Auto-generated method stub
	}
    
	public Message(Long messageId, Long conversationId, Long senderId, String messageType, String content,
			Long replyToMessageId, LocalDateTime createdAt, LocalDateTime updatedAt, LocalDateTime deletedAt) {
		super();
		this.messageId = messageId;
		this.conversationId = conversationId;
		this.senderId = senderId;
		this.messageType = messageType;
		this.content = content;
		this.replyToMessageId = replyToMessageId;
		this.createdAt = createdAt;
		this.updatedAt = updatedAt;
		this.deletedAt = deletedAt;
	}
	public Long getMessageId() {
		return messageId;
	}
	public void setMessageId(Long messageId) {
		this.messageId = messageId;
	}
	public Long getConversationId() {
		return conversationId;
	}
	public void setConversationId(Long conversationId) {
		this.conversationId = conversationId;
	}
	public Long getSenderId() {
		return senderId;
	}
	public void setSenderId(Long senderId) {
		this.senderId = senderId;
	}
	public String getMessageType() {
		return messageType;
	}
	public void setMessageType(String messageType) {
		this.messageType = messageType;
	}
	public String getContent() {
		return content;
	}
	public void setContent(String content) {
		this.content = content;
	}
	public Long getReplyToMessageId() {
		return replyToMessageId;
	}
	public void setReplyToMessageId(Long replyToMessageId) {
		this.replyToMessageId = replyToMessageId;
	}
	public LocalDateTime getCreatedAt() {
		return createdAt;
	}
	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}
	public LocalDateTime getUpdatedAt() {
		return updatedAt;
	}
	public void setUpdatedAt(LocalDateTime updatedAt) {
		this.updatedAt = updatedAt;
	}
	public LocalDateTime getDeletedAt() {
		return deletedAt;
	}
	public void setDeletedAt(LocalDateTime deletedAt) {
		this.deletedAt = deletedAt;
	}

	@Override
	public String toString() {
		return "Message [messageId=" + messageId + ", conversationId=" + conversationId + ", senderId=" + senderId
				+ ", messageType=" + messageType + ", content=" + content + ", replyToMessageId=" + replyToMessageId
				+ ", createdAt=" + createdAt + ", updatedAt=" + updatedAt + ", deletedAt=" + deletedAt + "]";
	}

    
    
    
}