package com.nt.entity;


	import java.time.LocalDateTime;

	public class Users {

	    private long userId;
	    private String fullname;   
	    private String username;
	    private String email;
	    private String passwordHash;
	    private String accountStatus;
	    private boolean emailVerified;
	    private boolean searchable;
	    private LocalDateTime createdAt;
	    private LocalDateTime updatedAt;
	    private LocalDateTime lastLoginAt;
	    private LocalDateTime deletedAt;

	    // Constructors

	    public Users() {
	    }

	    public Users(String fullname, String username,
	             String email, String passwordHash) {

	    this.fullname = fullname;
	    this.username = username;
	    this.email = email;
	    this.passwordHash = passwordHash;
	}

	    // Getters and Setters..
	    
	

	    public long getUserId() {
	        return userId;
	    }

	    public String getFullname() {
			return fullname;
		}

		public void setFullname(String fullname) {
			this.fullname = fullname;
		}

		public void setUserId(long userId) {
	        this.userId = userId;
	    }

	    public String getUsername() {
	        return username;
	    }

	    public void setUsername(String username) {
	        this.username = username;
	    }

	    public String getEmail() {
	        return email;
	    }

	    public void setEmail(String email) {
	        this.email = email;
	    }

	    public String getPasswordHash() {
	        return passwordHash;
	    }

	    public void setPasswordHash(String passwordHash) {
	        this.passwordHash = passwordHash;
	    }

	    public String getAccountStatus() {
	        return accountStatus;
	    }

	    public void setAccountStatus(String accountStatus) {
	        this.accountStatus = accountStatus;
	    }

	    public boolean isEmailVerified() {
	        return emailVerified;
	    }

	    public void setEmailVerified(boolean emailVerified) {
	        this.emailVerified = emailVerified;
	    }

	    public boolean isSearchable() {
	        return searchable;
	    }

	    public void setSearchable(boolean searchable) {
	        this.searchable = searchable;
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

	    public LocalDateTime getLastLoginAt() {
	        return lastLoginAt;
	    }

	    public void setLastLoginAt(LocalDateTime lastLoginAt) {
	        this.lastLoginAt = lastLoginAt;
	    }

	    public LocalDateTime getDeletedAt() {
	        return deletedAt;
	    }

	    public void setDeletedAt(LocalDateTime deletedAt) {
	        this.deletedAt = deletedAt;
	    }
	}
