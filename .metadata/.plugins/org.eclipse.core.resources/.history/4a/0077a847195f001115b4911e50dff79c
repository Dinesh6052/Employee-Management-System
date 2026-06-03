package com.demo;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminProfileUpdateServlet")
public class AdminProfileUpdateServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		  HttpSession session = req.getSession(false);

	        if (session == null || session.getAttribute("admin") == null) {
	            resp.sendRedirect("admin-login?msg=invalid");
	            return;
	        }

	        Admin oldAdmin = (Admin) session.getAttribute("admin");

	        int adminId = oldAdmin.getAdminId();
	        String adminName = req.getParameter("adminName");
	        String email = req.getParameter("email");
	        String password = req.getParameter("password");
	        String mobile = req.getParameter("mobile");
	        String role = req.getParameter("role");

	        Admin admin = new Admin();
	        admin.setAdminId(adminId);
	        admin.setAdminName(adminName);
	        admin.setEmail(email);
	        admin.setPassword(password);
	        admin.setMobile(mobile);
	        admin.setRole(role);

	        boolean status = AdminDAO.updateAdmin(admin);

	        if (status) {
	            Admin updatedAdmin = AdminDAO.getAdminById(adminId);

	            session.setAttribute("admin", updatedAdmin);
	            session.setAttribute("adminName", updatedAdmin.getAdminName());

	            resp.sendRedirect("admin-edit-profile?msg=success");
	        } else {
	            resp.sendRedirect("admin-edit-profile?msg=error");
	        }
	}
}
