package com.demo;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        Admin admin = AdminDAO.login(email, password);

        if (admin != null) {
            HttpSession session = req.getSession();
            session.setAttribute("admin", admin);
            session.setAttribute("adminName", admin.getAdminName());
            session.setAttribute("adminEmail", admin.getEmail());

            resp.sendRedirect(req.getContextPath() + "/admin-dashboard");
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin-login?msg=invalid");
        }
    }
}
