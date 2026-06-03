package com.demo;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AdminRegisterServlet")
public class AdminRegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String adminName = req.getParameter("adminName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String mobile = req.getParameter("mobile");
        String role = req.getParameter("role");

        if (!password.equals(confirmPassword)) {
            resp.sendRedirect(req.getContextPath() + "/admin-register?msg=password_not_match");
            return;
        }

        if (AdminDAO.checkEmailExists(email)) {
            resp.sendRedirect(req.getContextPath() + "/admin-register?msg=email_exists");
            return;
        }

        Admin admin = new Admin();
        admin.setAdminName(adminName);
        admin.setEmail(email);
        admin.setPassword(password);
        admin.setMobile(mobile);
        admin.setRole(role);

        boolean status = AdminDAO.registerAdmin(admin);

        if (status) {
            resp.sendRedirect(req.getContextPath() + "/admin-login?msg=registered");
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin-register?msg=error");
        }
    }
}
