package com.employee.repository;

import org.springframework.stereotype.Repository;

import com.employee.pojo.UserPOJO;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;

@Repository
public class UserRepository {


	private static EntityManagerFactory factory;
	private static EntityManager manager;
	private static EntityTransaction transaction;
	
	public static void  openConnection() {
		factory=Persistence.createEntityManagerFactory("emp");
		manager=factory.createEntityManager();
		transaction = manager.getTransaction();

	}
	
	public static void closeConnection() {
		if(manager!=null) {
			manager.close();
		}
		if(factory!=null) {
			factory.close();
		}
		if(transaction.isActive()) {
			transaction.rollback();
		}
	}
	public UserPOJO addAdmin(String user, String pass) {
	openConnection();
	transaction.begin();
	UserPOJO admin=new UserPOJO();
	admin.setUname(user);
	admin.setPass(pass);
	manager.persist(admin);
	transaction.commit();
	closeConnection();
	return admin;
		
	}

}
