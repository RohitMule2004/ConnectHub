package com.nt.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.nt.entity.Users;
import com.nt.service.Homeservice;



@Controller
public class Homecontroller {
	
	@Autowired
	Homeservice homeservice;
 
	@RequestMapping("/")
	public String page() {
		return "dashboard";
	}
	//my index page will open
	
	/*
	 * @RequestMapping("/register") public String register() { return "register"; }
	 * 
	 * //@RequestMapping("/register") public String
	 * userRegister(@ModelAttribute("Users") Users u) { //data is added to user
	 * fields
	 * 
	 * homeservice.userRegister(u);
	 * 
	 * 
	 * return "register"; }
	 */
	 
	//i faced one problem that two mapping of same name is not allow so i take
	//reference of get and post method
	
	// Display registration page
//	GET is an HTTP method used to request information or a page from the server.
	@RequestMapping(value = "/register", method = RequestMethod.GET)
	public String register() {

	    return "register";
	}


	// Handle registration form submission
//	POST is an HTTP method used to send data from the browser to the server.
//	When the user clicks the Register button, the browser sends this data to your Spring controller.
//
//	Your POST method receives it.
	@RequestMapping(value = "/register", method = RequestMethod.POST)
	public String userRegister(@ModelAttribute("Users") Users u) {

	    homeservice.userRegister(u);

	    System.out.println("Full Name: " + u.getFullname());
	    System.out.println("Username: " + u.getUsername());
	    System.out.println("Email: " + u.getEmail());
	    //suppose this is dashboard
	    return "redirect:/login";
	}
	
	
	
}
