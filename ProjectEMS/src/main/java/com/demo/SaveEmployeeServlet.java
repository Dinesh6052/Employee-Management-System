package com.demo;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/SaveEmployeeServlet")
public class SaveEmployeeServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 Employee e = new Employee();

	        e.setPhoto(req.getParameter("photo"));
	        e.setEmpName(req.getParameter("empName"));

	        String ageStr = req.getParameter("age");
	        if (ageStr == null || ageStr.trim().isEmpty()) {
	            e.setAge(0);
	        } else {
	            e.setAge(Integer.parseInt(ageStr));
	        }

	        String email = req.getParameter("email");

	        if (EmployeeDAO.emailExists(email)) {
	            resp.sendRedirect(req.getContextPath() + "/add-employee?msg=email_exists");
	            return;
	        }

	        e.setEmail(email);
	        e.setPassword(req.getParameter("password"));
	        e.setMobile(req.getParameter("mobile"));
	        e.setGender(req.getParameter("gender"));
	        e.setDepartment(req.getParameter("department"));
	        e.setDesignation(req.getParameter("designation"));

	        String salaryStr = req.getParameter("salary");
	        if (salaryStr == null || salaryStr.trim().isEmpty()) {
	            e.setSalary(0.0);
	        } else {
	            e.setSalary(Double.parseDouble(salaryStr));
	        }

	        e.setJoiningDate(req.getParameter("joiningDate"));
	        e.setCountry(req.getParameter("country"));
	        e.setState(req.getParameter("state"));
	        e.setCity(req.getParameter("city"));
	        e.setVillage(req.getParameter("village"));

	        int status = EmployeeDAO.save(e);

	        if (status > 0) {

	            Employee savedEmployee = EmployeeDAO.getEmployeeByEmail(email);

	            HttpSession session = req.getSession();
	            session.setAttribute("employee", savedEmployee);
	            session.setAttribute("employeeName", savedEmployee.getEmpName());
	            session.setAttribute("employeeEmail", savedEmployee.getEmail());

	            System.out.println("Employee registered and logged in successfully");

	            resp.sendRedirect(req.getContextPath() + "/index");

	        } else {
	            resp.sendRedirect(req.getContextPath() + "/add-employee?msg=failed");
	        }
	}

}
