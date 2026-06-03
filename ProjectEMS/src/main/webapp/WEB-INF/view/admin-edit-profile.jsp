<%@ page import="com.demo.Admin" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect("admin-login?msg=invalid");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Admin Profile</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card border-0">

                <div class="card-header bg-primary text-white text-center">
                    <h3>
                        Edit Admin Profile
                    </h3>
                </div>

                <div class="card-body p-4">

                    <%
                        String msg = request.getParameter("msg");

                        if ("success".equals(msg)) {
                    %>
                        <div class="alert alert-success text-center">
                            Admin profile updated successfully.
                        </div>
                    <%
                        } else if ("error".equals(msg)) {
                    %>
                        <div class="alert alert-danger text-center">
                            Admin profile update failed.
                        </div>
                    <%
                        }
                    %>

                    <form action="AdminProfileUpdateServlet" method="post">

                        <div class="mb-3">
                            <label class="form-label">Admin ID</label>
                            <input type="text"
                                   class="form-control"
                                   value="<%= admin.getAdminId() %>"
                                   readonly>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Admin Name</label>
                            <input type="text"
                                   name="adminName"
                                   class="form-control"
                                   value="<%= admin.getAdminName() %>"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   value="<%= admin.getEmail() %>"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Password</label>

                            <div class="input-group">
                                <input type="password"
                                       id="password"
                                       name="password"
                                       class="form-control"
                                       value="<%= admin.getPassword() %>"
                                       required>

                                <span class="input-group-text" onclick="togglePassword()" style="cursor:pointer;">
                                    <i class="bi bi-eye-slash" id="toggleIcon"></i>
                                </span>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Mobile Number</label>
                            <input type="text"
                                   name="mobile"
                                   class="form-control"
                                   value="<%= admin.getMobile() %>"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Role</label>
                            <select name="role" class="form-select" required>
                                <option value="Admin" <%= "Admin".equals(admin.getRole()) ? "selected" : "" %>>
                                    Admin
                                </option>
                                <option value="Super Admin" <%= "Super Admin".equals(admin.getRole()) ? "selected" : "" %>>
                                    Super Admin
                                </option>
                            </select>
                        </div>
							
						<div class="text-center">
                        <button type="submit" class="btn btn-primary w-50">
                            <i class="bi bi-check-circle me-1"></i>
                            Update Profile
                        </button>
                        <a href="admin-dashboard" type="submit" class="btn btn-secondary w-30">
                            Back
                        </a>
                        </div>

                    </form>

                    

                </div>
            </div>

        </div>
    </div>

</div>

<script>
    function togglePassword() {
        let passwordInput = document.getElementById("password");
        let toggleIcon = document.getElementById("toggleIcon");

        if (passwordInput.type === "password") {
            passwordInput.type = "text";
            toggleIcon.classList.remove("bi-eye-slash");
            toggleIcon.classList.add("bi-eye");
        } else {
            passwordInput.type = "password";
            toggleIcon.classList.remove("bi-eye");
            toggleIcon.classList.add("bi-eye-slash");
        }
    }
</script>

</body>
</html>