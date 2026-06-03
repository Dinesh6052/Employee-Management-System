<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.demo.Employee" %>
<%@ page import="com.demo.EmployeeDAO" %>
<%@ page import="com.demo.Admin" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Employees</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: #f4f4f6;
            font-family: Arial, sans-serif;
        }

        .main-wrapper {
            background: #ffffff;
            margin: 25px;
            border-radius: 25px;
            min-height: 90vh;
            padding: 0;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        }

        .top-navbar {
            height: 70px;
            border-bottom: 1px solid #eeeeee;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 35px;
        }

        .nav-left a {
            text-decoration: none;
        }

        .profile-box {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .admin-profile-btn {
            border: none;
            background: transparent;
            display: flex;
            align-items: center;
            gap: 12px;
            cursor: pointer;
            padding: 5px 8px;
            border-radius: 12px;
        }

        .admin-profile-btn:hover {
            background: #f7f7f7;
        }

        .profile-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: #ff6847;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 16px;
        }

        .admin-name {
            font-weight: 700;
            font-size: 13px;
            color: #222;
        }

        .admin-role {
            font-size: 12px;
            color: #777;
        }

        .modal-admin-icon {
            width: 75px;
            height: 75px;
            border-radius: 18px;
            background: #ff6847;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
            font-size: 32px;
            margin: auto;
        }

        .admin-detail-row {
            display: flex;
            justify-content: space-between;
            border-bottom: 1px solid #eeeeee;
            padding: 12px 0;
            font-size: 14px;
        }

        .admin-detail-row span:first-child {
            font-weight: 700;
            color: #555;
        }

        .admin-detail-row span:last-child {
            color: #222;
            text-align: right;
        }

        .content-section {
            padding: 20px 85px;
        }

        .page-title {
            font-size: 28px;
            font-weight: 700;
            color: #222;
        }

        .action-buttons {
            display: flex;
            gap: 12px;
        }

        .btn-add {
            background: #ff6847;
            color: white;
            border-radius: 25px;
            padding: 10px 22px;
            font-weight: 600;
            font-size: 14px;
            border: none;
            text-decoration: none;
        }

        .btn-add:hover {
            background: #f25432;
            color: white;
        }

        .table-card {
            margin-top: 28px;
            background: white;
            border-radius: 12px;
            border: 1px solid #e8e8e8;
            box-shadow: 0 5px 18px rgba(0,0,0,0.04);
            overflow: visible;
        }

        .table-toolbar {
            min-height: 65px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px 22px;
            border-bottom: 1px solid #eeeeee;
        }

        .search-box {
            width: 450px;
            overflow: hidden;
        }

        .input-icon {
            position: relative;
            flex: 1;
        }

        .input-icon i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #777;
            font-size: 16px;
        }

        .input-icon input {
            padding-left: 42px;
            border: none;
            box-shadow: none;
            height: 42px;
        }

        .input-icon input:focus {
            box-shadow: none;
            border: none;
        }

        .search-box .btn:focus {
            box-shadow: none;
            border: none;
        }

        .employee-table {
            margin-bottom: 0;
            font-size: 13px;
        }

        .employee-table thead th {
            background: #fafafa;
            color: #666;
            font-size: 12px;
            text-transform: uppercase;
            font-weight: 700;
            padding: 10px 10px;
            border-bottom: 1px solid #eeeeee;
            white-space: nowrap;
        }

        .employee-table tbody td {
            padding: 10px 10px;
            color: #333;
            border-bottom: 1px solid #eeeeee;
            vertical-align: middle;
        }

        .employee-name {
            font-weight: 700;
            color: #222;
        }

        .photo-box {
            width: 35px;
            height: 35px;
            border-radius: 10px;
            background: #f1f1f1;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #777;
            font-size: 16px;
            margin: auto;
        }

        .icon-btn {
            color: #666;
            text-decoration: none;
            font-size: 17px;
            margin: 0 6px;
        }

        .icon-btn:hover {
            color: #ff6847;
        }

        .footer-pagination {
            min-height: 70px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 22px;
            font-size: 13px;
        }

        .table-responsive {
            overflow-x: auto;
        }

        /* Pagination Design */
        .custom-pagination {
            display: flex;
            align-items: center;
            margin-bottom: 0;
            padding-left: 0;
            list-style: none;
            gap: 6px;
        }

        .custom-pagination .page-item {
            margin: 0;
        }

        .custom-pagination .page-link {
            background: #ffffff;
            
            border: 1px solid #ff6847;
            padding: 10px 16px;
            font-size: 15px;
            font-weight: 700;
            border-radius: 8px;
            min-width: 45px;
            text-align: center;
            box-shadow: none;
        }

        
       

        

        @media(max-width: 768px) {
            .content-section {
                padding: 20px;
            }

            .table-toolbar {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }

            .search-box {
                width: 100%;
            }

            .footer-pagination {
                flex-direction: column;
                gap: 15px;
                padding: 15px;
            }

            .custom-pagination {
                flex-wrap: wrap;
                justify-content: center;
            }
        }
    </style>
</head>

<body>

<%
    Admin loggedAdmin = (Admin) session.getAttribute("admin");

    if (loggedAdmin == null) {
        response.sendRedirect("admin-login?msg=invalid");
        return;
    }

    List<Employee> allList = EmployeeDAO.getAllEmployees();
    List<Employee> list = new ArrayList<Employee>();

    String search = request.getParameter("search");

    if (search == null) {
        search = "";
    }

    search = search.trim().toLowerCase();

    if (search.equals("")) {
        list = allList;
    } else {
        for (Employee emp : allList) {

            String data =
                String.valueOf(emp.getEmpId()).toLowerCase() + " " +
                String.valueOf(emp.getEmpName()).toLowerCase() + " " +
                String.valueOf(emp.getAge()).toLowerCase() + " " +
                String.valueOf(emp.getJoiningDate()).toLowerCase() + " " +
                String.valueOf(emp.getDesignation()).toLowerCase() + " " +
                String.valueOf(emp.getDepartment()).toLowerCase() + " " +
                String.valueOf(emp.getEmail()).toLowerCase() + " " +
                String.valueOf(emp.getPassword()).toLowerCase() + " " +
                String.valueOf(emp.getMobile()).toLowerCase() + " " +
                String.valueOf(emp.getSalary()).toLowerCase() + " " +
                String.valueOf(emp.getVillage()).toLowerCase() + " " +
                String.valueOf(emp.getCity()).toLowerCase() + " " +
                String.valueOf(emp.getState()).toLowerCase() + " " +
                String.valueOf(emp.getCountry()).toLowerCase();

            if (data.contains(search)) {
                list.add(emp);
            }
        }
    }

    int recordsPerPage = 7;
    int currentPage = 1;

    String pageNo = request.getParameter("page");

    if (pageNo != null && !pageNo.equals("")) {
        currentPage = Integer.parseInt(pageNo);
    }

    int totalRecords = list.size();
    int totalPages = (int) Math.ceil(totalRecords * 1.0 / recordsPerPage);

    if (currentPage < 1) {
        currentPage = 1;
    }

    if (currentPage > totalPages && totalPages > 0) {
        currentPage = totalPages;
    }

    int start = (currentPage - 1) * recordsPerPage;
    int end = Math.min(start + recordsPerPage, totalRecords);

    String searchParam = search.replace(" ", "+");
%>

<div class="main-wrapper">

    <div class="top-navbar">

        <div class="nav-left">
           
        </div>

        <div class="profile-box">

            <button type="button"
                    class="admin-profile-btn"
                    data-bs-toggle="modal"
                    data-bs-target="#adminProfileModal">

                <div class="profile-icon">
                    <%= loggedAdmin.getAdminName() != null && loggedAdmin.getAdminName().length() > 0
                        ? loggedAdmin.getAdminName().substring(0, 1).toUpperCase()
                        : "A" %>
                </div>

                <div class="text-start">
                    <div class="admin-name">
                        <%= loggedAdmin.getAdminName() %>
                    </div>
                    <div class="admin-role">
                        <%= loggedAdmin.getRole() %>
                    </div>
                </div>
            </button>

        </div>
    </div>

    <div class="content-section">

        <div class="d-flex justify-content-between align-items-center">
            <h2 class="page-title">Employee Management System</h2>

            <div class="action-buttons">
                <a href="add-employee" class="btn-add">
                    <i class="bi bi-person-plus me-1"></i>
                    Add Employee
                </a>
            </div>
        </div>

        <div class="table-card">

            <div class="table-toolbar">

                <form action="view-employees" method="get" class="search-box d-flex align-items-center shadow-lg bg-body-secondary rounded">

                    <div class="input-icon border-end-0">
                        <i class="bi bi-search"></i>
                        <input class="form-control bg-body-secondary"
                               type="text"
                               name="search"
                               value="<%= search %>"
                               placeholder="Search Employee Details...">
                    </div>

                    <button type="submit" class="btn bg-body-secondary border-start-0">
                        Search
                    </button>

                </form>

                <% if (!search.equals("")) { %>
                    <a href="view-employees" class="btn btn-outline-secondary btn-sm">
                        Clear Search
                    </a>
                <% } %>

            </div>

            <div class="table-responsive">
                <table class="table employee-table">

                    <thead>
                        <tr>
                            <th class="text-center">Emp_ID</th>
                            <th class="text-center">Photo</th>
                            <th class="text-center">Employee Name</th>
                            <th class="text-center">Age</th>
                            <th class="text-center">Joining Date</th>
                            <th class="text-center">Designation</th>
                            <th class="text-center">Department</th>
                            <th class="text-center">Email</th>
                            <th class="text-center">Password</th>
                            <th class="text-center">Mobile</th>
                            <th class="text-center">Salary</th>
                            <th class="text-center">Address</th>
                            <th class="text-center">Edit</th>
                            <th class="text-center">Delete</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        if (totalRecords == 0) {
                    %>

                        <tr>
                            <td colspan="14" class="text-center text-danger fw-bold">
                                No employee found
                            </td>
                        </tr>

                    <%
                        } else {
                            for (int i = start; i < end; i++) {
                                Employee e = list.get(i);
                    %>

                        <tr>
                            <td class="text-center"><%= e.getEmpId() %></td>

                            <td class="text-center">
                                <div class="photo-box">
                                    <i class="bi bi-person"></i>
                                </div>
                            </td>

                            <td class="text-center">
                                <span class="employee-name"><%= e.getEmpName() %></span>
                            </td>

                            <td class="text-center"><%= e.getAge() %></td>

                            <td class="text-center"><%= e.getJoiningDate() %></td>

                            <td class="text-center"><%= e.getDesignation() %></td>

                            <td class="text-center"><%= e.getDepartment() %></td>

                            <td class="text-center"><%= e.getEmail() %></td>

                            <td class="text-center"><%= e.getPassword() %></td>

                            <td class="text-center"><%= e.getMobile() %></td>

                            <td class="text-center"><%= e.getSalary() %></td>

                            <td class="text-center">
                                <%= e.getVillage() %>, <%= e.getCity() %>, <%= e.getState() %>, <%= e.getCountry() %>
                            </td>

                            <td class="text-center">
                                <a href="edit-employee?id=<%= e.getEmpId() %>" class="icon-btn" title="Edit">
                                    <i class="bi bi-pencil-square"></i>
                                </a>
                            </td>

                            <td class="text-center">
                                <a href="DeleteEmployeeServlet?id=<%= e.getEmpId() %>"
                                   class="icon-btn"
                                   title="Delete"
                                   onclick="return confirm('Are you sure you want to delete this employee?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>

                    <%
                            }
                        }
                    %>

                    </tbody>

                </table>
            </div>

            <div class="footer-pagination">

                <div>
                    <% if (totalRecords == 0) { %>
                        <b>Showing 0</b> employee records
                    <% } else { %>
                        <b>Showing <%= start + 1 %> to <%= end %></b> of <b><%= totalRecords %></b> employee records
                    <% } %>
                </div>

                <nav>
                    <ul class="custom-pagination text-truncate">

                        <!-- Previous Button -->
                        <li class="page-item <%= (currentPage == 1 || totalPages == 0) ? "disabled" : "" %>">
                            <a class="page-link border-primary bg-primary-subtle" href="view-employees?page=<%= currentPage - 1 %>&search=<%= searchParam %>">
                                Previous
                            </a>
                        </li>

                        <%
                            if (totalPages > 0) {

                                int lastPage = totalPages;

                                int startPage = currentPage - 2;
                                int endPage = currentPage + 2;

                                if (startPage < 2) {
                                    startPage = 2;
                                    endPage = Math.min(6, totalPages - 1);
                                }

                                if (endPage > totalPages - 1) {
                                    endPage = totalPages - 1;
                                    startPage = Math.max(2, endPage - 4);
                                }
                        %>

                            <!-- First Page -->
                            <li class="page-item <%= (currentPage == 1) ? "active" : "" %>">
                                <a class="page-link border-primary bg-primary-subtle" href="view-employees?page=1&search=<%= searchParam %>">
                                    1
                                </a>
                            </li>

                            <!-- Left Dots -->
                            <% if (startPage > 2) { %>
                                <li class="page-item disabled">
                                    <span class="page-link border-primary bg-primary-subtle">...</span>
                                </li>
                            <% } %>

                            <!-- Middle Pages -->
                            <%
                                for (int i = startPage; i <= endPage; i++) {
                                    if (i > 1 && i < totalPages) {
                            %>

                                <li class="page-item <%= (i == currentPage) ? "active" : "" %>">
                                    <a class="page-link border-primary bg-primary-subtle" href="view-employees?page=<%= i %>&search=<%= searchParam %>">
                                        <%= i %>
                                    </a>
                                </li>

                            <%
                                    }
                                }
                            %>

                            <!-- Right Dots -->
                            <% if (endPage < totalPages - 1) { %>
                                <li class="page-item disabled">
                                    <span class="page-link border-primary bg-primary-subtle">...</span>
                                </li>
                            <% } %>

                            <!-- Last Page -->
                            <% if (totalPages > 1) { %>
                                <li class="page-item <%= (currentPage == lastPage) ? "active" : "" %>">
                                    <a class="page-link border-primary bg-primary-subtle" href="view-employees?page=<%= lastPage %>&search=<%= searchParam %>">
                                        <%= lastPage %>
                                    </a>
                                </li>
                            <% } %>

                        <%
                            }
                        %>

                        <!-- Next Button -->
                        <li class="page-item <%= (currentPage == totalPages || totalPages == 0) ? "disabled" : "" %>">
                            <a class="page-link border-primary bg-primary-subtle" href="view-employees?page=<%= currentPage + 1 %>&search=<%= searchParam %>">
                                Next <i class="bi bi-chevron-right"></i>
                            </a>
                        </li>

                    </ul>
                </nav>

            </div>

        </div>

    </div>

</div>

<!-- Admin Details Modal -->
<div class="modal fade" id="adminProfileModal" tabindex="-1" aria-labelledby="adminProfileModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg">

            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title" id="adminProfileModalLabel">
                    <i class="bi bi-person-lock me-2"></i>
                    Admin Details
                </h5>

                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body p-4">

                <div class="text-center mb-4">
                    <div class="modal-admin-icon">
                        <%= loggedAdmin.getAdminName() != null && loggedAdmin.getAdminName().length() > 0
                            ? loggedAdmin.getAdminName().substring(0, 1).toUpperCase()
                            : "A" %>
                    </div>

                    <h4 class="mt-3 mb-0"><%= loggedAdmin.getAdminName() %></h4>
                    <p class="text-muted mb-0"><%= loggedAdmin.getEmail() %></p>
                </div>

                <div class="admin-detail-row">
                    <span>Admin ID</span>
                    <span><%= loggedAdmin.getAdminId() %></span>
                </div>

                <div class="admin-detail-row">
                    <span>Admin Name</span>
                    <span><%= loggedAdmin.getAdminName() %></span>
                </div>

                <div class="admin-detail-row">
                    <span>Email</span>
                    <span><%= loggedAdmin.getEmail() %></span>
                </div>

                <div class="admin-detail-row">
                    <span>Mobile</span>
                    <span><%= loggedAdmin.getMobile() %></span>
                </div>

                <div class="admin-detail-row">
                    <span>Role</span>
                    <span><%= loggedAdmin.getRole() %></span>
                </div>

                <div class="alert alert-info mt-4 mb-0">
                    <i class="bi bi-info-circle me-1"></i>
                    Admin can add, view, edit and delete employee records.
                </div>

            </div>

            <div class="modal-footer">
                <a href="<%= request.getContextPath() %>/admin-edit-profile" class="btn btn-primary">
                    <i class="bi bi-pencil-square me-1"></i>
                    Edit Profile
                </a>

                <a href="admin-logout" class="btn btn-danger">
                    <i class="bi bi-box-arrow-right me-1"></i>
                    Logout
                </a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>