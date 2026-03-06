package com.employee.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.employee.pojo.UserPOJO;
import com.employee.repository.UserRepository;



@Service
public class UserService {

	@Autowired
	UserRepository repo;
	
	public UserPOJO addAdmin(String user, String pass) {
		
		return repo.addAdmin(user, pass);
	}
	
	

}
