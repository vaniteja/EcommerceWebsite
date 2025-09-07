<%@page import="com.example.model.Employee"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.EmployeeDAO"%>
<%@page import="com.example.dbutil.DBConnection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="headers.jsp" />
<jsp:include page="Styles.jsp" />
<style>
body {
	background: linear-gradient(to right, #f7f8fa, #dfe9f3);
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}
.card-custom {
	background-color: #ffffff;
	border-radius: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	padding: 30px;
}
.table-responsive {
	border-radius: 10px;
	overflow: hidden;
}
.table th {
	background-color: #0d6efd;
	color: white;
}
.alert {
	border-radius: 10px;
	font-size: 0.95rem;
}
.btn-info, .btn-danger {
	font-size: 0.85rem;
	padding: 6px 12px;
}
img.rounded-circle {
	cursor: pointer;
	border: 2px solid #dee2e6;
	transition: 0.3s ease;
}
img.rounded-circle:hover {
	transform: scale(1.05);
}
</style>
</head>
<body>

<jsp:include page="admenu.jsp" />
<div class="container mt-5">
	<%
	if (request.getParameter("res") != null) {
		int res = Integer.parseInt(request.getParameter("res"));
	%>
		<%
		if (res == 1) {
		%>
		<div class="alert alert-success"> <strong>Success!</strong> Employee Deleted. </div>
		<%
		} else if (res == 0) {
		%>
		<div class="alert alert-danger"> <strong>Failed!</strong> Employee Not Deleted. </div>
		<%
		} else if (res == 2) {
		%>
		<div class="alert alert-danger"> <strong>Failed!</strong> Employee Not Updated. </div>
		<%
		} else if (res == 3) {
		%>
		<div class="alert alert-success"> <strong>Success!</strong> Employee Updated. </div>
		<%
		} else if (res == 4) {
		%>
		<div class="alert alert-success"> <strong>Success!</strong> Profile Photo Updated. </div>
		<%
		}
	}
	%>

	<%
	EmployeeDAO dao = new EmployeeDAO();
	ArrayList<Employee> empList = dao.getAllEmployees();
	%>

	<div class="card card-custom">
		<h3 class="text-center mb-4">Employee Details</h3>
		<div class="table-responsive">
			<table class="table table-striped table-hover align-middle text-center">
				<thead>
					<tr>
						<th>Employee ID</th>
						<th>First Name</th>
						<th>Last Name</th>
						<th>Gender</th>
						<th>Mobile</th>
						<th>Email</th>
						<th>Designation</th>
						<th>Salary</th>
						<th>Password</th>
						<th>Photo</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<%
					for (Employee emp : empList) {
					%>
					<tr>
						<td><%=emp.getEmployeeId()%></td>
						<td><%=emp.getFirstName()%></td>
						<td><%=emp.getLastName()%></td>
						<td><%=emp.getGender()%></td>
						<td><%=emp.getMobile()%></td>
						<td><%=emp.getEmail()%></td>
						<td><%=emp.getDesignation()%></td>
						<td>₹<%=emp.getSalary()%></td>
						<td><%=emp.getPassword()%></td>
						<td>
							<a href="/EcommerceWebsite/view/admin/UpdateEmployeePic.jsp?employeeId=<%=emp.getEmployeeId()%>">
								<img src="/uploads/<%=emp.getEmployeepic()%>" width="60" height="60" class="rounded-circle"
								onclick="return confirm('Are you sure you want to update this profile photo?');">
							</a>
						</td>
						<td>
							<a href="/EcommerceWebsite/Admin/EditEmployee?employeeId=<%=emp.getEmployeeId()%>" class="btn btn-sm btn-info">
								<i class="bi bi-pencil-square"></i> Edit
							</a>
							<a href="/EcommerceWebsite/Admin/DeleteEmployee?employeeId=<%=emp.getEmployeeId()%>" class="btn btn-sm btn-danger"
								onclick="return confirm('Are you sure you want to delete this employee?');">
								<i class="bi bi-trash"></i> Delete
							</a>
						</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>
	</div>
</div>

<jsp:include page="footer.jsp" />

<script>
// Auto dismiss alerts after 3 seconds
setTimeout(function() {
	const alerts = document.querySelectorAll('.alert');
	alerts.forEach(alert => alert.remove());
}, 3000);
</script>

</body>
</html>
