<!DOCTYPE html>
<html>
<head>
    <title>Admin Register</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-lg border-0">
                <div class="card-header bg-primary text-white text-center">
                    <h3>Admin Register</h3>
                </div>

                <div class="card-body p-4">

                    <%
                        String msg = request.getParameter("msg");

                        if ("error".equals(msg)) {
                    %>
                        <div class="alert alert-danger text-center">
                            Admin registration failed.
                        </div>
                    <%
                        } else if ("password_not_match".equals(msg)) {
                    %>
                        <div class="alert alert-warning text-center">
                            Password and confirm password do not match.
                        </div>
                    <%
                        } else if ("email_exists".equals(msg)) {
                    %>
                        <div class="alert alert-danger text-center">
                            Email already exists.
                        </div>
                    <%
                        }
                    %>

                    <form action="<%= request.getContextPath() %>/AdminRegisterServlet" method="post">

                        <div class="mb-3">
                            <label class="form-label">Admin Name</label>
                            <input type="text" name="adminName" class="form-control" placeholder="Enter admin name" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email" class="form-control" placeholder="Enter email" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Password</label>
                            <div class="input-group">
                                <input type="password" id="password" name="password" class="form-control" placeholder="Enter password" required>
                                <span class="input-group-text" onclick="togglePassword()" style="cursor: pointer;">
                                    <i class="bi bi-eye-slash" id="toggleIcon"></i>
                                </span>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Confirm Password</label>
                            <div class="input-group">
                                <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" placeholder="Confirm password" required>
                                <span class="input-group-text" onclick="toggleConfirmPassword()" style="cursor: pointer;">
                                    <i class="bi bi-eye-slash" id="toggleConfirmIcon"></i>
                                </span>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Mobile Number</label>
                            <input type="text" name="mobile" class="form-control" placeholder="Enter mobile number" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Role</label>
                            <select name="role" class="form-select" required>
                                <option value="">Select Role</option>
                                <option value="Admin">Admin</option>
                                <option value="Super Admin">Super Admin</option>
                            </select>
                        </div>

                        <div class="text-center">
                            <button type="submit" class="btn btn-primary px-4">Register Admin</button>
                            <a href="admin-login" class="btn btn-secondary px-4">Back</a>
                        </div>
                    </form>

                    <div class="text-center mt-3">
                        <a href="admin-login">Already have admin account? Login</a>
                    </div>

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

function toggleConfirmPassword() {
    let passwordInput = document.getElementById("confirmPassword");
    let toggleIcon = document.getElementById("toggleConfirmIcon");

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
