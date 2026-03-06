package com.employee.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.employee.pojo.EmployeePOJO;
import com.employee.service.EmployeeService;

@Controller
public class EmployeeController {

	@Autowired
	EmployeeService service;
	
	@GetMapping("/home")
	public String Home() {
		return "Home";
	}
	
	@GetMapping("/add")
	public String add() {
		return "Add";
	}
	
	@PostMapping("/add")
	public String addEmployee(
			@RequestParam("name") String name,
			@RequestParam("email") String email,
			@RequestParam("contact") long contact,
			@RequestParam("designation") String des,
			@RequestParam("salary") double sal) {
		EmployeePOJO emp=service.addEmployee(name,email,contact,des,sal);
		if(emp!=null) {
			return "Home";
		}
		return "Add";
	}
	
	@GetMapping("/search")
	public String Search() {
		return "Search";
	}
	
	@PostMapping("/search")
	public String searchEmployee(@RequestParam("id") int id,ModelMap map) {
		EmployeePOJO pojo=service.searchEmployee(id);
		
		if(pojo!=null) {
			System.out.println(pojo);
			map.addAttribute("emp",pojo);
			map.addAttribute("msg","Employee Found");
			return "Search";
		}
		map.addAttribute("msg", "Employee Not Found");
		return "Search";
	}
	
	@GetMapping("/remove")
	public String removePage(ModelMap map) {
		List<EmployeePOJO> emps=service.searchAllEmployees();
		map.addAttribute("employees",emps);
		return "Remove";
	}
	
	@PostMapping("/remove")
	public String removeEmployee(@RequestParam("id") int id, ModelMap map) {
		EmployeePOJO emp=service.removeEmployee(id);
		List<EmployeePOJO> emps=service.searchAllEmployees();
		map.addAttribute("employees", emps);
		if(emp!=null) {
			map.addAttribute("msg", "Employee with Id "+emp.getId()+" is removed successfully!");
			return "Remove";
		}
		map.addAttribute("msg", "No Employee Found!");
		return "Remove";
	}
	
	@GetMapping("/update")
	public String updatePage(){
		return "Update";
	}
	
	@PostMapping("/update")
	public String updateEmployee() {
		return "Update";
	}
	
}
