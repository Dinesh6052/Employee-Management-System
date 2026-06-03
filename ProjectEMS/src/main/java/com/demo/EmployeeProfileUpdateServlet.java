package com.demo;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EmployeeProfileUpdateServlet")
public class EmployeeProfileUpdateServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Employee sessionEmployee = (Employee) req.getSession().getAttribute("employee");

        if (sessionEmployee == null) {
            resp.sendRedirect("employee-login");
            return;
        }

        Employee e = new Employee();

        e.setEmpId(sessionEmployee.getEmpId());
        e.setPhoto(req.getParameter("photo"));
        e.setEmpName(req.getParameter("empName"));

        String ageStr = req.getParameter("age");
        if (ageStr == null || ageStr.trim().equals("")) {
            e.setAge(0);
        } else {
            e.setAge(Integer.parseInt(ageStr));
        }

        e.setEmail(req.getParameter("email"));
        e.setPassword(req.getParameter("password"));
        e.setMobile(req.getParameter("mobile"));
        e.setGender(req.getParameter("gender"));
        e.setCountry(req.getParameter("country"));
        e.setState(req.getParameter("state"));
        e.setCity(req.getParameter("city"));
        e.setVillage(req.getParameter("village"));

        int status = EmployeeDAO.updateEmployeeProfile(e);

        if (status > 0) {
            Employee updatedEmployee = EmployeeDAO.getEmployeeById(sessionEmployee.getEmpId());

            HttpSession session = req.getSession();
            session.setAttribute("employee", updatedEmployee);
            session.setAttribute("employeeName", updatedEmployee.getEmpName());
            session.setAttribute("employeeEmail", updatedEmployee.getEmail());

            resp.sendRedirect("index");
        } else {
            resp.sendRedirect("employee-edit-profile?msg=failed");
        }
	}
}
