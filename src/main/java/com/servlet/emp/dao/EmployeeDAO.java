package com.servlet.emp.dao;

import java.util.List;

import com.servlet.emp.dto.Employee;

public interface EmployeeDAO {
 
	 boolean registerEmployee(Employee emp);
	 Employee loginEmployee(String email,String password);
	 List<Employee> getAllEmployees();
	 
	 boolean deleteEmployee(int empId);
	 Employee findEmployeeById(int empId);
	 boolean updateEmployee(Employee emp);
	
}
