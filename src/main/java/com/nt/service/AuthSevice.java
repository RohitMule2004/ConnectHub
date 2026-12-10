package com.nt.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nt.dao.Homedao;
import com.nt.entity.Users;

@Service
public class AuthSevice {
	@Autowired
	  private Homedao homedao;

	    public Users login(String email, String password) {

	        Users users = homedao.findByEmail(email);

	        if (users == null) {
	            return null;
	        }

	        if (!users.getPasswordHash().equals(password)) {
	            return null;
	        }

	        return users;
	    }

}
