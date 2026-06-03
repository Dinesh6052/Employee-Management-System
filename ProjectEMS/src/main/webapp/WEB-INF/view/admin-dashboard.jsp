<%@ page import="com.demo.Employee" %>
<%@ page import="com.demo.Admin" %>
<%@ page isELIgnored="false" %>

<%
    Employee loggedEmployee = (Employee) session.getAttribute("employee");
    Admin loggedAdmin = (Admin) session.getAttribute("admin");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Management System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: #e9e6e2;
            font-family: Arial, sans-serif;
        }

        .main-wrapper {
            background: #f8f8f8;
            margin: 20px;
            border-radius: 22px;
            min-height: 95vh;
            overflow: hidden;
        }

        .top-navbar {
            background: #ffffff;
            height: 70px;
            border-bottom: 1px solid #eeeeee;
            padding: 0 45px;
        }

        .brand-logo {
            font-weight: 800;
            font-size: 22px;
            color: #222;
            text-decoration: none;
        }

        .nav-link {
            color: #777;
            font-weight: 500;
            margin-left: 20px;
            text-decoration: none;
        }

        .nav-link.active {
            color: #ff6848;
        }

        .hero-section {
            padding: 70px 90px 40px;
        }

        .hero-title {
            font-size: 45px;
            font-weight: 800;
            color: #222;
        }

        .hero-text {
            color: #777;
            font-size: 17px;
            line-height: 1.8;
            max-width: 620px;
        }

        .btn-orange {
            background: #ff6848;
            color: #fff;
            border-radius: 30px;
            padding: 13px 25px;
            border: none;
            font-weight: 600;
            text-decoration: none;
        }

        .btn-orange:hover {
            background: #ef5738;
            color: #fff;
        }

        .btn-outline-custom {
            border: 1px solid #ddd;
            background: #fff;
            color: #222;
            border-radius: 30px;
            padding: 13px 25px;
            font-weight: 600;
            text-decoration: none;
        }

        .info-card {
            background: #fff;
            border-radius: 18px;
            padding: 30px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
            height: 100%;
            transition: 0.3s;
        }

        .info-card:hover {
            transform: translateY(-5px);
        }

        .icon-box {
            width: 55px;
            height: 55px;
            border-radius: 14px;
            background: #fff0ec;
            color: #ff6848;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            margin-bottom: 20px;
        }

        .stats-card {
            background: #ffffff;
            border-radius: 18px;
            padding: 25px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
            text-align: center;
        }

        .stats-card h3 {
            font-weight: 800;
            color: #222;
        }

        .stats-card p {
            color: #777;
            margin-bottom: 0;
        }

        .section-title {
            font-weight: 800;
            color: #222;
        }

        .footer {
            padding: 25px;
            text-align: center;
            color: #777;
            border-top: 1px solid #eee;
            background: #fff;
            margin-top: 50px;
        }

        .user-avatar {
            width: 42px;
            height: 42px;
            background: #8b6df6;
            color: #fff;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 18px;
        }

        .admin-avatar {
            width: 42px;
            height: 42px;
            background: #ff6848;
            color: #fff;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 18px;
        }

        .profile-btn {
            border: none;
            background: transparent;
            display: flex;
            align-items: center;
            gap: 12px;
            cursor: pointer;
        }

        .profile-btn:hover strong {
            color: #ff6848;
        }

        .profile-detail-row {
            display: flex;
            justify-content: space-between;
            border-bottom: 1px solid #eee;
            padding: 10px 0;
            font-size: 14px;
        }

        .profile-detail-row span:first-child {
            font-weight: 700;
            color: #555;
        }

        .profile-detail-row span:last-child {
            color: #222;
            text-align: right;
        }

        .modal-avatar {
            width: 70px;
            height: 70px;
            background: #8b6df6;
            color: white;
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: 800;
            margin: auto;
        }

        .modal-admin-avatar {
            width: 70px;
            height: 70px;
            background: #ff6848;
            color: white;
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: 800;
            margin: auto;
        }
    </style>
</head>

<body>

<div class="main-wrapper">

    <!-- Navbar -->
    <nav class="top-navbar d-flex align-items-center justify-content-between">

        <a href="<%= request.getContextPath() %>/admin-dashboard" class="brand-logo">
            <i class="bi bi-building-check me-2 text-danger"></i>
            EmployeeMS
        </a>

        <div class="d-flex align-items-center">
            <a href="<%= request.getContextPath() %>/admin-dashboard" class="nav-link active">
                <i class="bi bi-house-door me-1"></i> Home
            </a>

            <% if (loggedAdmin != null) { %>
                <a href="<%= request.getContextPath() %>/view-employees" class="nav-link">
                    <i class="bi bi-people me-1"></i>View Employees
                </a>

                <a href="<%= request.getContextPath() %>/add-employee" class="nav-link">
                    <i class="bi bi-person-plus me-1"></i> Add Employee
                </a>
            <% } %>

            <a href="#" class="nav-link">
                <i class="bi bi-telephone me-1"></i> Contact
            </a>
        </div>

        <div class="d-flex align-items-center gap-3">

            <i class="bi bi-bell fs-5"></i>

            <% if (loggedAdmin != null) { %>

                <!-- Admin Account Button -->
                <button type="button"
                        class="profile-btn"
                        data-bs-toggle="modal"
                        data-bs-target="#adminProfileModal">

                    <div class="admin-avatar">
                        <%= loggedAdmin.getAdminName() != null && loggedAdmin.getAdminName().length() > 0
                            ? loggedAdmin.getAdminName().substring(0, 1).toUpperCase()
                            : "A" %>
                    </div>

                    <div class="text-start">
                        <strong><%= loggedAdmin.getAdminName() %></strong><br>
                        <small class="text-muted">Admin Account</small>
                    </div>
                </button>

            <% } else if (loggedEmployee != null) { %>

                <!-- Employee Account Button -->
                <button type="button"
                        class="profile-btn"
                        data-bs-toggle="modal"
                        data-bs-target="#employeeProfileModal">

                    <div class="user-avatar">
                        <%= loggedEmployee.getEmpName() != null && loggedEmployee.getEmpName().length() > 0
                            ? loggedEmployee.getEmpName().substring(0, 1).toUpperCase()
                            : "E" %>
                    </div>

                    <div class="text-start">
                        <strong><%= loggedEmployee.getEmpName() %></strong><br>
                        <small class="text-muted">Employee Account</small>
                    </div>
                </button>

            <% } else { %>

                <a href="<%= request.getContextPath() %>/employee-login" class="btn btn-orange">
                    <i class="bi bi-box-arrow-in-right me-1"></i> EMP Login
                </a>

                <a href="<%= request.getContextPath() %>/admin-login" class="btn btn-outline-custom">
                    <i class="bi bi-person-lock me-1"></i> Admin
                </a>

            <% } %>
        </div>

    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="row align-items-center">

            <div class="col-md-7">
                <h1 class="hero-title">
                    Employee Management System
                </h1>

                <p class="hero-text mt-3">
                    Manage employee records easily with a clean and modern dashboard.
                    Admin can add, view, update and delete employee records.
                    Employees can login, view profile and update basic account details.
                </p>

                <% if (loggedAdmin != null) { %>

                    <a href="<%= request.getContextPath() %>/view-employees" class="btn-outline-custom">
                        <i class="bi bi-people me-1"></i> View Employees
                    </a>
                <% } else if (loggedEmployee != null) { %>
                    <a href="<%= request.getContextPath() %>/employee-dashboard" class="btn-orange me-2">
                        <i class="bi bi-speedometer2 me-1"></i> Go to Employee Dashboard
                    </a>

                    <a href="<%= request.getContextPath() %>/employee-edit-profile" class="btn-outline-custom">
                        <i class="bi bi-pencil-square me-1"></i> Edit Profile
                    </a>
                <% } %>
            </div>

            <div class="col-md-5 mt-5 mt-md-0">
                <div class="info-card">
                    <h4 class="fw-bold mb-3">System Information</h4>

                    <p class="text-muted">
                        This project stores and manages employee data.
                        Admin manages all employee records. Employee can manage personal profile.
                    </p>

                    <hr>

                    <p><strong>Project Name:</strong> Employee Management System</p>
                    <p><strong>Technology:</strong> Java, Servlet/JSP, Spring MVC, Bootstrap, MySQL</p>
                    <p><strong>Module:</strong> Add, View, Update, Delete Employee</p>
                    <p><strong>User Role:</strong> Admin / Employee</p>
                </div>
            </div>

        </div>
    </section>

    <!-- Stats Section -->
    <div class="container px-5">
        <div class="row g-4">

            <div class="col-md-3">
                <div class="stats-card">
                    <h3>${totalEmployees}+</h3>
                    <p>Total Employees</p>
                </div>
            </div>

            <div class="col-md-3">
                <div class="stats-card">
                    <h3>5+</h3>
                    <p>Departments</p>
                </div>
            </div>

            <div class="col-md-3">
                <div class="stats-card">
                    <h3>10+</h3>
                    <p>Active Staff</p>
                </div>
            </div>

            <div class="col-md-3">
                <div class="stats-card">
                    <h3>100%</h3>
                    <p>Data Managed</p>
                </div>
            </div>

        </div>
    </div>

    <!-- Features Section -->
    <div class="container px-5 mt-5">
        <h2 class="section-title mb-4">Main Features</h2>

        <div class="row g-4">

            <div class="col-md-4">
                <div class="info-card">
                    <div class="icon-box">
                        <i class="bi bi-person-plus"></i>
                    </div>

                    <h5 class="fw-bold">Employee Management</h5>
                    <p class="text-muted">
                        Admin can add, update, delete and view employee records.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="info-card">
                    <div class="icon-box">
                        <i class="bi bi-pencil-square"></i>
                    </div>

                    <h5 class="fw-bold">Profile Update</h5>
                    <p class="text-muted">
                        Employees can update name, age, email, mobile, password, address and photo.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="info-card">
                    <div class="icon-box">
                        <i class="bi bi-lock"></i>
                    </div>

                    <h5 class="fw-bold">Admin Control</h5>
                    <p class="text-muted">
                        Admin has full control of employee data and system records.
                    </p>
                </div>
            </div>

        </div>
    </div>

    <!-- Footer -->
    <div class="footer">
        <small>
            © 2026 Employee Management System | Designed by Dinesh Patil
        </small>
    </div>

</div>

<!-- Admin Details Modal -->
<% if (loggedAdmin != null) { %>

<div class="modal fade" id="adminProfileModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg">

            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">
                    <i class="bi bi-person-lock me-2"></i>
                    Admin Account Details
                </h5>

                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body p-4">

                <div class="text-center mb-4">
                    <div class="modal-admin-avatar">
                        <%= loggedAdmin.getAdminName() != null && loggedAdmin.getAdminName().length() > 0
                            ? loggedAdmin.getAdminName().substring(0, 1).toUpperCase()
                            : "A" %>
                    </div>

                    <h4 class="mt-3 mb-0"><%= loggedAdmin.getAdminName() %></h4>
                    <p class="text-muted mb-0"><%= loggedAdmin.getEmail() %></p>
                </div>

                <div class="profile-detail-row">
                    <span>Admin ID</span>
                    <span><%= loggedAdmin.getAdminId() %></span>
                </div>

                <div class="profile-detail-row">
                    <span>Name</span>
                    <span><%= loggedAdmin.getAdminName() %></span>
                </div>

                <div class="profile-detail-row">
                    <span>Email</span>
                    <span><%= loggedAdmin.getEmail() %></span>
                </div>

                <div class="profile-detail-row">
                    <span>Mobile</span>
                    <span><%= loggedAdmin.getMobile() %></span>
                </div>

                <div class="profile-detail-row">
                    <span>Role</span>
                    <span><%= loggedAdmin.getRole() %></span>
                </div>

                <div class="alert alert-info mt-4 mb-0">
                    <i class="bi bi-info-circle me-1"></i>
                    Admin can manage employee records from dashboard.
                </div>

            </div>

            <div class="modal-footer">
                <a href="<%= request.getContextPath() %>/admin-edit-profile" class="btn btn-primary">
                     <i class="bi bi-pencil-square me-1"></i>
                    Edit Profile
                </a>

                <a href="<%= request.getContextPath() %>/admin-logout" class="btn btn-danger">
                    <i class="bi bi-box-arrow-right me-1"></i>
                    Logout
                </a>
            </div>

        </div>
    </div>
</div>

<% } %>

<!-- Employee Details Modal -->
<% if (loggedEmployee != null) { %>

<div class="modal fade" id="employeeProfileModal" tabindex="-1" aria-labelledby="employeeProfileModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow-lg">

            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title" id="employeeProfileModalLabel">
                    <i class="bi bi-person-circle me-2"></i>
                    Employee Account Details
                </h5>

                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body p-4">

                <div class="text-center mb-4">
                    <div class="modal-avatar">
                        <%= loggedEmployee.getEmpName() != null && loggedEmployee.getEmpName().length() > 0
                            ? loggedEmployee.getEmpName().substring(0, 1).toUpperCase()
                            : "E" %>
                    </div>

                    <h4 class="mt-3 mb-0"><%= loggedEmployee.getEmpName() %></h4>
                    <p class="text-muted mb-0"><%= loggedEmployee.getEmail() %></p>
                </div>

                <div class="row">
                    <div class="col-md-6">

                        <div class="profile-detail-row">
                            <span>Employee ID</span>
                            <span><%= loggedEmployee.getEmpId() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Name</span>
                            <span><%= loggedEmployee.getEmpName() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Age</span>
                            <span><%= loggedEmployee.getAge() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Email</span>
                            <span><%= loggedEmployee.getEmail() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Mobile</span>
                            <span><%= loggedEmployee.getMobile() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Gender</span>
                            <span><%= loggedEmployee.getGender() %></span>
                        </div>

                    </div>

                    <div class="col-md-6">

                        <div class="profile-detail-row">
                            <span>Department</span>
                            <span><%= loggedEmployee.getDepartment() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Designation</span>
                            <span><%= loggedEmployee.getDesignation() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Salary</span>
                            <span><%= loggedEmployee.getSalary() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Joining Date</span>
                            <span><%= loggedEmployee.getJoiningDate() %></span>
                        </div>

                        <div class="profile-detail-row">
                            <span>Address</span>
                            <span>
                                <%= loggedEmployee.getVillage() %>,
                                <%= loggedEmployee.getCity() %>,
                                <%= loggedEmployee.getState() %>,
                                <%= loggedEmployee.getCountry() %>
                            </span>
                        </div>

                    </div>
                </div>

                <div class="alert alert-info mt-4 mb-0">
                    <i class="bi bi-info-circle me-1"></i>
                    You can update only basic details like name, email, password, age, mobile, gender, photo and address.
                </div>

            </div>

            <div class="modal-footer">

                <a href="<%= request.getContextPath() %>/employee-edit-profile" class="btn btn-success">
                    <i class="bi bi-pencil-square me-1"></i>
                    Edit Profile
                </a>

                <a href="<%= request.getContextPath() %>/AdminLogoutServlet" class="btn btn-danger">
                    <i class="bi bi-box-arrow-right me-1"></i>
                    Logout
                </a>

            </div>

        </div>
    </div>
</div>

<% } %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>