<%@ page import="com.demo.Employee" %>

<%
    Employee e = (Employee) session.getAttribute("employee");

    if (e == null) {
        response.sendRedirect("employee-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Employee Profile</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow-lg border-0">
        <div class="card-header bg-primary text-white text-center">
            <h3 class="mb-0">Edit My Profile</h3>
        </div>

        <div class="card-body p-4">

            <form action="<%= request.getContextPath() %>/EmployeeProfileUpdateServlet" method="post">

                <input type="hidden" name="empId" value="<%= e.getEmpId() %>">

                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">Photo Name / URL</label>
                        <input type="text" name="photo" value="<%= e.getPhoto() %>" class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Employee Name</label>
                        <input type="text" name="empName" value="<%= e.getEmpName() %>" class="form-control" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Age</label>
                        <input type="number" name="age" value="<%= e.getAge() %>" class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" value="<%= e.getEmail() %>" class="form-control" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Password</label>

                        <div class="input-group">
                            <input type="password"
                                   name="password"
                                   id="password"
                                   value="<%= e.getPassword() %>"
                                   class="form-control"
                                   required>

                            <span class="input-group-text" onclick="togglePassword()" style="cursor:pointer;">
                                <i class="bi bi-eye-slash" id="toggleIcon"></i>
                            </span>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Mobile</label>
                        <input type="text" name="mobile" value="<%= e.getMobile() %>" class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Gender</label>
                        <select name="gender" class="form-select">
                            <option value="">Select Gender</option>
                            <option value="Male" <%= "Male".equalsIgnoreCase(e.getGender()) ? "selected" : "" %>>Male</option>
                            <option value="Female" <%= "Female".equalsIgnoreCase(e.getGender()) ? "selected" : "" %>>Female</option>
                            <option value="Other" <%= "Other".equalsIgnoreCase(e.getGender()) ? "selected" : "" %>>Other</option>
                        </select>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Country</label>
                        <input type="text" name="country" value="<%= e.getCountry() %>" class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">State</label>
                        <input type="text" name="state" value="<%= e.getState() %>" class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">City</label>
                        <input type="text" name="city" value="<%= e.getCity() %>" class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Village</label>
                        <input type="text" name="village" value="<%= e.getVillage() %>" class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Department</label>
                        <input type="text" value="<%= e.getDepartment() %>" class="form-control" readonly>
                        <small class="text-muted">You cannot update department.</small>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Designation</label>
                        <input type="text" value="<%= e.getDesignation() %>" class="form-control" readonly>
                        <small class="text-muted">You cannot update designation.</small>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Salary</label>
                        <input type="text" value="<%= e.getSalary() %>" class="form-control" readonly>
                        <small class="text-muted">You cannot update salary.</small>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Joining Date</label>
                        <input type="text" value="<%= e.getJoiningDate() %>" class="form-control" readonly>
                        <small class="text-muted">You cannot update joining date.</small>
                    </div>

                </div>

                <div class="mt-4 text-center">
                    <button type="submit" class="btn btn-success px-4">
                        Update Profile
                    </button>

                    <a href="index" class="btn btn-secondary px-4">
                        Back
                    </a>
                </div>

            </form>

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