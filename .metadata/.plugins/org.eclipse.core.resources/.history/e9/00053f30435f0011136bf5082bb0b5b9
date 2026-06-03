package com.demo;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class EmployeeController {

    private EmployeeDAO dao = new EmployeeDAO();

    @GetMapping({"/", "/index"})
    public String home(Model model) {
        List<Employee> list = dao.getAllEmployees();
        model.addAttribute("totalEmployees", list.size());
        return "index";
    }

    @GetMapping("/add-employee")
    public String addEmployeePage() {
        return "add-employee";
    }

    @GetMapping("/view-employees")
    public String viewEmployees(Model model) {
        List<Employee> list = dao.getAllEmployees();
        model.addAttribute("list", list);
        return "view-employees";
    }

    @GetMapping("/employee-login")
    public String employeeLogin() {
        return "employee-login";
    }

    @GetMapping("/employee-dashboard")
    public String employeeDashboard(Model model) {
        List<Employee> list = dao.getAllEmployees();
        model.addAttribute("totalEmployees", list.size());
        return "employee-dashboard";
    }

    @GetMapping("/employee-edit-profile")
    public String editProfile() {
        return "employee-edit-profile";
    }

    @GetMapping("/admin-login")
    public String adminLogin() {
        return "admin-login";
    }

    @GetMapping("/admin-register")
    public String adminRegister() {
        return "admin-register";
    }

    @GetMapping("/admin-dashboard")
    public String adminDashboard(Model model) {
        List<Employee> list = dao.getAllEmployees();
        model.addAttribute("totalEmployees", list.size());
        return "admin-dashboard";
    }
        
    @GetMapping("/admin-edit-profile")
    public String adminEditProfile() {
        return "admin-edit-profile";
    }
    
    

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        if (session != null) {
            session.invalidate();
        }
        return "redirect:/employee-login?msg=logout";
    }

    @GetMapping("/admin-logout")
    public String adminLogout(HttpSession session) {
        if (session != null) {
            session.invalidate();
        }
        return "redirect:/admin-login?msg=logout";
    }
}