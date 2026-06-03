package com.demo;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EmployeeLoginServlet")
public class EmployeeLoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 String email = req.getParameter("email");
	        String password = req.getParameter("password");

	        Employee e = EmployeeDAO.login(email, password);

	        if (e != null) {
	            HttpSession session = req.getSession();

	            session.setAttribute("employee", e);
	            session.setAttribute("employeeName", e.getEmpName());
	            session.setAttribute("employeeEmail", e.getEmail());

	            resp.sendRedirect("index");
	        } else {
	            resp.sendRedirect("employee-login?msg=invalid");
	        }
	}
}
