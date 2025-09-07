<%@page import="com.example.model.Customer"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Customer Details</title>

<!-- Bootstrap & FontAwesome -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<jsp:include page="Styles.jsp"/>
<style>
body {
	background-color: #f5f7fa;
	font-family: 'Poppins', sans-serif;
	
}
.navbar-custom {
	background: linear-gradient(135deg, var(--primary-color),
		var(--primary-dark));
	box-shadow: var(--shadow-md);
	padding: 0.5rem 1rem;
}


.customer-card {
	background-color: #ffffff;
	border-radius: 16px;
	padding: 30px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
	margin-top: 60px;
}

.customer-card h2 {
	font-size: 1.5rem;
	color: #333;
	font-weight: 600;
	text-align: center;
	margin-bottom: 20px;
}

.form-label {
	font-weight: 500;
	color: #555;
}

.form-control {
	border-radius: 8px;
	border: 1px solid #ccc;
	padding: 10px 14px;
	font-size: 14px;
	transition: 0.3s;
}

.form-control:focus {
	border-color: #5e60ce;
	box-shadow: 0 0 0 0.2rem rgba(94, 96, 206, 0.2);
}

.btn-primary {
	background-color: #5e60ce;
	border: none;
	border-radius: 8px;
	padding: 10px 25px;
	font-weight: 500;
	font-size: 15px;
	transition: background-color 0.3s;
}

.btn-primary:hover {
	background-color: #4b52b5;
}

.profile-pic {
	width: 120px;
	height: 120px;
	object-fit: cover;
	border-radius: 50%;
	border: 4px solid #eaeaea;
	box-shadow: 0 3px 8px rgba(0, 0, 0, 0.05);
}

.change-pic-btn {
	font-size: 13px;
	margin-top: 10px;
}

.password-toggle {
	position: relative;
}

.password-toggle i {
	position: absolute;
	right: 15px;
	top: 50%;
	transform: translateY(-50%);
	cursor: pointer;
	color: #6c757d;
}
</style>
</head>
<body>


<%
	Customer customer = (Customer) session.getAttribute("customer");
%>

<div class="customer-card mx-auto mt-5" style="max-width: 600px;" >
	<h2>Customer Profile</h2>
	<div class="text-center mb-4">
		<img src="/uploads/<%=customer.getProfilepic()%>" alt="Profile Picture" class="profile-pic mb-2" id="profilePreview">
		<div>
			<input type="file" class="form-control d-none" id="profilePicInput" accept="image/*" onchange="previewImage(event)">
			<button class="btn btn-outline-secondary btn-sm change-pic-btn" onclick="document.getElementById('profilePicInput').click();">
				<i class="fas fa-camera"></i> Change Picture
			</button>
		</div>
	</div>

	<form method="post" action="/EcommerceWebsite/UpdateCustomer?customerId=<%=customer.getCustomerId() %>">
		<div class="row g-3">
			<div class="col-md-6">
				<label for="firstName" class="form-label">First Name</label>
				<input type="text" class="form-control" id="firstName" name="firstName" value="<%=customer.getFirstName()%>" required>
			</div>

			<div class="col-md-6">
				<label for="lastName" class="form-label">Last Name</label>
				<input type="text" class="form-control" id="lastName" name="lastName" value="<%=customer.getLastName()%>" required>
			</div>

			<div class="col-md-6">
				<label for="email" class="form-label">Email</label>
				<input type="email" class="form-control" id="email" name="emailId" value="<%=customer.getEmailId()%>" required>
			</div>

			<div class="col-md-6">
				<label for="mobileNumber" class="form-label">Mobile Number</label>
				<input type="text" class="form-control" id="mobileNumber" name="mobileNumber" value="<%=customer.getMobilenumber()%>" required>
			</div>

			<div class="col-md-6">
				<label for="RegisterDate" class="form-label">Register Date</label>
				<input type="text" class="form-control" id="RegisterDate" name="registerdate" value="<%=customer.getRegisterdate()%>" readonly>
			</div>

			<div class="col-md-6">
				<label for="password" class="form-label">Password</label>
				<div class="input-group">
					<input type="password" class="form-control" id="password" name="password" value="<%=customer.getPassword()%>" required>
					<span class="input-group-text" style="cursor:pointer" onclick="togglePassword()"><i class="fas fa-eye" id="toggleIcon"></i></span>
				</div>
			</div>
		</div>

		<div class="text-end mt-4">
			<button type="submit" class="btn btn-primary">
				<i class="fas fa-save me-2"></i> Update
			</button>
		</div>
	</form>
</div>


<script>
function previewImage(event) {
	const reader = new FileReader();
	reader.onload = function () {
		const output = document.getElementById('profilePreview');
		output.src = reader.result;
	};
	reader.readAsDataURL(event.target.files[0]);
}

function togglePassword() {
	const input = document.getElementById('password');
	const icon = document.getElementById('toggleIcon');
	if (input.type === "password") {
		input.type = "text";
		icon.classList.remove("fa-eye");
		icon.classList.add("fa-eye-slash");
	} else {
		input.type = "password";
		icon.classList.remove("fa-eye-slash");
		icon.classList.add("fa-eye");
	}
}

</script>

</body>
</html>
