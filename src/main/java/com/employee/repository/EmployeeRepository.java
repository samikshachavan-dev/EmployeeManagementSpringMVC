package com.employee.repository;

import java.util.List;

import org.springframework.stereotype.Repository;

import com.employee.pojo.EmployeePOJO;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

@Repository
public class EmployeeRepository {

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
	
	
	public EmployeePOJO addEmployee(String name, String email, long contact, String des, double sal) {
		openConnection();
		transaction.begin();
		EmployeePOJO pojo=new EmployeePOJO();
		pojo.setName(name);
		pojo.setEmail(email);
		pojo.setContact(contact);
		pojo.setDesignation(des);
		pojo.setSalary(sal);
		
		manager.persist(pojo);
		transaction.commit();
		closeConnection();
		return pojo;
		
	}

	public EmployeePOJO searchEmployee(int id) {
		openConnection();
		transaction.begin();
		EmployeePOJO emp=manager.find(EmployeePOJO.class, id);
		transaction.commit();
		closeConnection();
		return emp;
	}

	public List<EmployeePOJO> searchAllEmployees() {
		openConnection();
		transaction.begin();
		String jpql="From EmployeePOJO";
		Query query=manager.createQuery(jpql);
		List<EmployeePOJO> emps=query.getResultList();
		transaction.commit();
		closeConnection();
		return emps;
	}

	public EmployeePOJO removeEmployee(int id) {
		openConnection();
		transaction.begin();
		EmployeePOJO emp=manager.find(EmployeePOJO.class, id);
		if(emp!=null) {
			manager.remove(emp);
			transaction.commit();
			closeConnection();
			return emp;
		}
		
		transaction.commit();
		closeConnection();
		return null;
	}

}
