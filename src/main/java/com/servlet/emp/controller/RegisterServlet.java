package com.servlet.emp.controller;

import java.io.IOException;

import com.servlet.emp.dao.EmployeeDAO;
import com.servlet.emp.dao.EmployeeDAOImpl;
import com.servlet.emp.dto.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet{
	
	private static final long serialVersionUID = 1L;
	
	EmployeeDAO edao=null; 
	public RegisterServlet()
	{
		System.out.println("registration object is created");
		edao=new EmployeeDAOImpl();
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	int eid=Integer.parseInt(req.getParameter("empId"));
	String ename=req.getParameter("ename");
	String dept=req.getParameter("dept");
	double salary=Double.parseDouble(req.getParameter("salary"));
	long phone=Long.parseLong(req.getParameter("phone"));
	String email=req.getParameter("email");
	String password=req.getParameter("password");
	
	Employee employee=new Employee(eid, ename, dept, salary, phone, email, password);
	 
	boolean isRegistered=edao.registerEmployee(employee);
	
	if(isRegistered==true)
	{
		req.getRequestDispatcher("Login.jsp").forward(req, resp);
	}
	else
	{
		System.out.println("failed to regiser");
		req.getRequestDispatcher("Register.jsp").forward(req, resp);
		
	}
	
		
}
}
