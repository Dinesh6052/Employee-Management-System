<!DOCTYPE html>
<html>
<head>
    <title>Add Employee</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<body>

<%
    String msg = request.getParameter("msg");

    if ("email_exists".equals(msg)) {
%>
    <div class="alert alert-danger text-center">
        Email already exists. Please use another email.
    </div>
<%
    } else if ("failed".equals(msg)) {
%>
    <div class="alert alert-danger text-center">
        Employee not saved. Please try again.
    </div>
<%
    }
%>

<div class="container mt-5">

    <div class="container mt-5">
    <div class="card shadow-lg border-0">
        <div class="card-header bg-primary text-white text-center">
            <h3 class="mb-0">Employee Registration Page</h3>
        </div>

        <div class="card-body p-4">
            <form action="<%= request.getContextPath() %>/SaveEmployeeServlet" method="post">

                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">Photo Name / URL</label>
                        <input type="text" name="photo" class="form-control" placeholder="Enter photo URL">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Employee Name</label>
                        <input type="text" name="empName" class="form-control" placeholder="Enter employee name" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Age</label>
                        <input type="number" name="age" class="form-control" placeholder="Enter age" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control" placeholder="Enter email" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Mobile</label>
                        <input type="text" name="mobile" class="form-control" placeholder="Enter mobile number">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Gender</label>
                        <select name="gender" class="form-select">
                            <option value="">Select Gender</option>
                            <option>Male</option>
                            <option>Female</option>
                            <option>Other</option>
                        </select>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Department</label>
                        <input type="text" name="department" class="form-control" placeholder="Enter department">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Designation</label>
                        <input type="text" name="designation" class="form-control" placeholder="Enter designation">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Salary</label>
                       <input type="number" step="0.01" name="salary" class="form-control" placeholder="Enter salary" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Joining Date</label>
                        <input type="date" name="joiningDate" class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Country</label>
                        <input type="text" name="country" class="form-control" placeholder="Enter country">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">State</label>
                        <input type="text" name="state" class="form-control" placeholder="Enter state">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">City</label>
                        <input type="text" name="city" class="form-control" placeholder="Enter city">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Village</label>
                        <input type="text" name="village" class="form-control" placeholder="Enter village">
                    </div>

                   <div class="col-md-4">
    					<label class="form-label">Password</label>
						<div class="input-group">
        					<input type="password" id="password" name="password" class="form-control" placeholder="Enter password" required>
								<span class="input-group-text" onclick="togglePassword()" style="cursor: pointer;">
            						<i class="bi bi-eye-slash" id="toggleIcon"></i>
        						</span>
    					</div>
					</div>

                </div>

                <div class="mt-4 text-center">
                    <button type="submit" class="btn btn-success px-4">
                        Save Employee
                    </button>

                    <a href="employee-login" class="btn btn-secondary px-4">
                        Back
                    </a>
                </div>

            </form>
            
            
              <div class="text-center mt-3">
                        <a href="employee-login">Already have Employee account? Login</a>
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