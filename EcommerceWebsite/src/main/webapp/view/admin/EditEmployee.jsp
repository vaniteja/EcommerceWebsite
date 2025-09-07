<%@page import="com.example.model.Employee"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <jsp:include page="headers.jsp" />
    <jsp:include page="Styles.jsp" />

    <style>
        body {
            background: linear-gradient(to right, #dfe9f3, #ffffff);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .card {
            border-radius: 20px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
            padding: 40px;
            transition: all 0.3s ease-in-out;
        }

        .card:hover {
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.2);
            transform: scale(1.01);
        }

        .form-control, .form-select {
            border-radius: 12px;
            padding: 12px 18px;
            transition: 0.3s ease;
        }

        .form-control:hover, .form-select:hover {
            background-color: #f1f5f9;
        }

        .form-label {
            font-weight: 600;
            color: #333;
        }

        .btn-primary {
            border-radius: 12px;
            padding: 12px;
            background: linear-gradient(45deg, #5e60ce, #48bfe3);
            border: none;
            transition: 0.3s ease;
        }

        .btn-primary:hover {
            background: linear-gradient(45deg, #4361ee, #4cc9f0);
        }

        .container {
            margin-top: 60px;
        }

        .form-check-label {
            margin-right: 20px;
        }

        .alert {
            width: 80%;
            margin: 20px auto;
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <jsp:include page="admenu.jsp" />

    <%
        if (request.getParameter("res") != null) {
            int res = Integer.parseInt(request.getParameter("res"));
            if (res == 1) {
    %>
    <div class="alert alert-success">
        <strong>Success!</strong> Employee Updated.
    </div>
    <%
        } else if (res == 0) {
    %>
    <div class="alert alert-danger">
        <strong>Failed!</strong> Update Failed.
    </div>
    <%
        }
    }
    %>

    <%
        Employee employee = (Employee) session.getAttribute("employee");
    %>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-10 col-lg-8">
                <div class="card bg-white">
                    <h3 class="text-center mb-4">Edit Employee</h3>
                    <form action="/EcommerceWebsite/Admin/UpdateEmployee" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Employee Id</label>
                                <input type="number" name="employeeId" class="form-control" value="<%=employee.getEmployeeId()%>" readonly>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">First Name</label>
                                <input type="text" name="firstName" class="form-control" value="<%=employee.getFirstName()%>" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Last Name</label>
                                <input type="text" name="lastName" class="form-control" value="<%=employee.getLastName()%>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label d-block">Gender</label>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="gender" id="male" value="Male" <%= "Male".equals(employee.getGender()) ? "checked" : "" %>>
                                    <label class="form-check-label" for="male">Male</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="gender" id="female" value="Female" <%= "Female".equals(employee.getGender()) ? "checked" : "" %>>
                                    <label class="form-check-label" for="female">Female</label>
                                </div>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Mobile Number</label>
                                <input type="text" name="mobile" class="form-control" value="<%=employee.getMobile()%>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email Address</label>
                                <input type="email" name="email" class="form-control" value="<%=employee.getEmail()%>" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Designation</label>
                                <select name="designation" class="form-select" required>
                                    <option value="<%=employee.getDesignation()%>" selected><%=employee.getDesignation()%></option>
                                    <option>Manager</option>
                                    <option>Developer</option>
                                    <option>Tester</option>
                                    <option>HR</option>
                                    <option>Intern</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Salary</label>
                                <input type="number" name="salary" class="form-control" value="<%=employee.getSalary()%>" required>
                            </div>

                          <div class="col-md-12 mb-3 position-relative">
    <label class="form-label">Password</label>
    <input type="password" name="password" id="password" class="form-control" value="<%=employee.getPassword()%>" required>
    <span class="position-absolute top-50 end-0 translate-middle-y me-3" onclick="togglePassword()" style="cursor: pointer;">
        <i class="bi bi-eye-slash" id="togglePasswordIcon"></i>
    </span>
</div>

                            <div class="col-12 mt-3">
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary">Update Employee</button>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />
    <script>
    function togglePassword() {
        const passwordField = document.getElementById("password");
        const icon = document.getElementById("togglePasswordIcon");

        if (passwordField.type === "password") {
            passwordField.type = "text";
            icon.classList.remove("bi-eye-slash");
            icon.classList.add("bi-eye");
        } else {
            passwordField.type = "password";
            icon.classList.remove("bi-eye");
            icon.classList.add("bi-eye-slash");
        }
    }
</script>
    
    
</body>
</html>
