<%@ page import="com.demo.Employee" %>
<%@ page import="com.demo.EmployeeDAO" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Employee e = EmployeeDAO.getEmployeeById(id);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Employee</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="theme-mode.css">
</head>

<body>

<button type="button" onclick="toggleMode()" class="btn btn-dark theme-toggle" id="modeBtn">
    <i class="bi bi-moon-stars-fill me-1"></i> Dark Mode
</button>

<div class="container mt-5">

    <div class="card shadow-lg border-0">
        <div class="card-header bg-primary text-white text-center">
            <h3 class="mb-0">Edit Employee</h3>
        </div>

        <div class="card-body p-4">

            <form action="UpdateEmployeeServlet" method="post">

                <input type="hidden" name="empId" value="<%= e.getEmpId() %>">

                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">Photo Name / URL</label>
                        <input type="text"
                               name="photo"
                               value="<%= e.getPhoto() %>"
                               class="form-control"
                               placeholder="Enter photo URL">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Employee Name</label>
                        <input type="text"
                               name="empName"
                               value="<%= e.getEmpName() %>"
                               class="form-control"
                               placeholder="Enter employee name"
                               required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Age</label>
                        <input type="number"
                               name="age"
                               value="<%= e.getAge() %>"
                               class="form-control"
                               placeholder="Enter age">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Email</label>
                        <input type="email"
                               name="email"
                               value="<%= e.getEmail() %>"
                               class="form-control"
                               placeholder="Enter email"
                               required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Mobile</label>
                        <input type="text"
                               name="mobile"
                               value="<%= e.getMobile() %>"
                               class="form-control"
                               placeholder="Enter mobile number">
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
                        <label class="form-label">Department</label>
                        <input type="text"
                               name="department"
                               value="<%= e.getDepartment() %>"
                               class="form-control"
                               placeholder="Enter department">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Designation</label>
                        <input type="text"
                               name="designation"
                               value="<%= e.getDesignation() %>"
                               class="form-control"
                               placeholder="Enter designation">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Salary</label>
                        <input type="number"
                               step="0.01"
                               name="salary"
                               value="<%= e.getSalary() %>"
                               class="form-control"
                               placeholder="Enter salary">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Joining Date</label>
                        <input type="date"
                               name="joiningDate"
                               value="<%= e.getJoiningDate() %>"
                               class="form-control">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Country</label>
                        <input type="text"
                               name="country"
                               value="<%= e.getCountry() %>"
                               class="form-control"
                               placeholder="Enter country">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">State</label>
                        <input type="text"
                               name="state"
                               value="<%= e.getState() %>"
                               class="form-control"
                               placeholder="Enter state">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">City</label>
                        <input type="text"
                               name="city"
                               value="<%= e.getCity() %>"
                               class="form-control"
                               placeholder="Enter city">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Village</label>
                        <input type="text"
                               name="village"
                               value="<%= e.getVillage() %>"
                               class="form-control"
                               placeholder="Enter village">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Password</label>

                        <div class="input-group">
                            <input type="password"
                                   name="password"
                                   id="password"
                                   value="<%= e.getPassword() %>"
                                   class="form-control"
                                   placeholder="Enter password">

                            <span class="input-group-text" onclick="togglePassword()" style="cursor: pointer;">
                                <i class="bi bi-eye-slash" id="toggleIcon"></i>
                            </span>
                        </div>
                    </div>

                </div>

                <div class="mt-4 text-center">
                    <button type="submit" class="btn btn-success px-4">
                        Update Employee
                    </button>

                    <a href="view-employees" class="btn btn-secondary px-4">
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

<script src="theme-mode.js"></script>
</body>
</html>