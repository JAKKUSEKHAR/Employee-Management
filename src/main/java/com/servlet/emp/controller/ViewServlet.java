package com.servlet.emp.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.servlet.emp.dao.EmployeeDAO;
import com.servlet.emp.dao.EmployeeDAOImpl;
import com.servlet.emp.dto.Employee;

import jakarta.servlet.annotation.WebServlet;


@WebServlet("/View")
public class ViewServlet extends HttpServlet{
	
	private static final long serialVersionUID = 1L;

	EmployeeDAO edao=null;
	public ViewServlet()
	{
		edao=new EmployeeDAOImpl();
	}
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<Employee> eList=edao.getAllEmployees();
	    if(!eList.isEmpty())
	    {
	    	req.setAttribute("emplist", eList);	      	
	    	req.getRequestDispatcher("View_All.jsp")
	    	.forward(req, resp);
	    	
//	    	resp.sendRedirect("View_All.jsp");  if we use this it was a new request so list will null in the viewall.jsp
	    	
	    }
		
			}

}
