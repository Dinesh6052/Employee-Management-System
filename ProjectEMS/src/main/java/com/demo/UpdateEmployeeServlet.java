package com.demo;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 Employee e = new Employee();

	        e.setEmpId(Integer.parseInt(request.getParameter("empId")));
	        e.setPhoto(request.getParameter("photo"));
	        e.setEmpName(request.getParameter("empName"));
	        e.setAge(Integer.parseInt(request.getParameter("age")));
	        e.setEmail(request.getParameter("email"));
	        e.setPassword(request.getParameter("password"));
	        e.setMobile(request.getParameter("mobile"));
	        e.setGender(request.getParameter("gender"));
	        e.setDepartment(request.getParameter("department"));
	        e.setDesignation(request.getParameter("designation"));
	        e.setSalary(Double.parseDouble(request.getParameter("salary")));
	        e.setJoiningDate(request.getParameter("joiningDate"));
	        e.setCountry(request.getParameter("country"));
	        e.setState(request.getParameter("state"));
	        e.setCity(request.getParameter("city"));
	        e.setVillage(request.getParameter("village"));

	        int status = EmployeeDAO.update(e);

	        if (status > 0) {
	        	System.out.println("data update sucessfully...");
	            response.sendRedirect("view-employees");
	        } else {
	            response.getWriter().println("Employee not updated");
	        }
	    }
}
