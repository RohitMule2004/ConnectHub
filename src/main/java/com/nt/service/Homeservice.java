package com.nt.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nt.dao.Homedao;
import com.nt.entity.Users;

@Service
public class Homeservice {
	
	@Autowired
	Homedao homedao ;

	public void userRegister(Users u) {

	  homedao.userRegister(u);
	}

}
