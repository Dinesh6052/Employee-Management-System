<!DOCTYPE html>
<html>
<head>
    <title>Employee Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="row justify-content-center">
        <div class="col-md-5">

            <div class="card shadow-lg border-0">
                <div class="card-header bg-primary text-white text-center">
                    <h3>Employee Login</h3>
                </div>
                
                

                <div class="card-body p-4">

                    <form action="EmployeeLoginServlet" method="post">

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email" class="form-control" placeholder="Enter email" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Password</label>

                            <div class="input-group">
                                <input type="password" 
                                       id="password" 
                                       name="password" 
                                       class="form-control" 
                                       placeholder="Enter password" 
                                       required>

                                <span class="input-group-text" onclick="togglePassword()" style="cursor: pointer;">
                                    <i class="bi bi-eye-slash" id="toggleIcon"></i>
                                </span>
                            </div>
                        </div>

					<div class="text-center">
                        <button type="submit" class="btn btn-success w-30 ">
                            Login
                        </button>
						 <a href="index" class="btn btn-secondary px-4">
                        Back
                   		 </a>
                   	</div>
                    </form>

                    <div class="text-center mt-3">
                        <a href="add-employee">Create New Employee Account</a>
                    </div>

                    <%
                        String msg = request.getParameter("msg");

                        if ("invalid".equals(msg)) {
                    %>
                        <div class="alert alert-danger mt-3 text-center">
                            Invalid email or password
                        </div>
                    <%
                        } else if ("logout".equals(msg)) {
                    %>
                        <div class="alert alert-success mt-3 text-center">
                            Logout successfully
                        </div>
                    <%
                        }
                    %>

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