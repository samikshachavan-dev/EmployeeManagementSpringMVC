package com.employee.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.employee.pojo.UserPOJO;
import com.employee.service.UserService;

@Controller
public class UserController {

	@Autowired
	UserService service;
	
	@GetMapping("/login")
	public String getLogin() {
		return "Login";
	}
	
	@GetMapping("/signup")
	public String getRegister() {
		return "SignUp";
	}
	
	@PostMapping("/signup")
	public String createAdminAccount(@RequestParam("username") String user, @RequestParam("password") String pass) {
	
		UserPOJO  admin=service.addAdmin(user,pass);
		if(admin!=null) {
			
			return "Login";
		}
		return "SignUp";
		
	}
}
