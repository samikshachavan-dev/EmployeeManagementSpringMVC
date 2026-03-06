package com.employee.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.employee.pojo.EmployeePOJO;
import com.employee.repository.EmployeeRepository;

@Service
public class EmployeeService {

	@Autowired
	EmployeeRepository repo;
	
	public EmployeePOJO addEmployee(String name, String email, long contact, String des, double sal) {
		return repo.addEmployee(name,email,contact,des,sal);
	}

	public EmployeePOJO searchEmployee(int id) {
		return repo.searchEmployee(id);
	}

	public List<EmployeePOJO> searchAllEmployees() {
		return repo.searchAllEmployees();
	}

	public EmployeePOJO removeEmployee(int id) {
		return repo.removeEmployee(id);
	}

	

}
