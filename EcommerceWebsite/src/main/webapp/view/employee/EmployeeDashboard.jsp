<%@page import="com.example.dao.EmployeeDAO"%>
<%@page import="com.example.model.Employee"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Dashboard</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Animate.css for smooth animations -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }

        .sidebar {
            height: 100vh;
            background: linear-gradient(to bottom right, #4e54c8, #8f94fb);
            color: white;
        }

        .sidebar a {
            color: #ffffff;
            padding: 15px;
            display: block;
            text-decoration: none;
            transition: background 0.3s;
        }

        .sidebar a:hover {
            background-color: rgba(255, 255, 255, 0.1);
            border-left: 4px solid #fff;
        }

        .dashboard-card {
            border-radius: 1rem;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
            background: #ffffff;
            transition: transform 0.3s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
        }

        .card-icon {
            font-size: 2.5rem;
            color: #4e54c8;
        }

        .content-area {
            padding: 30px;
        }

        .dashboard-title {
            font-weight: 600;
            margin-bottom: 25px;
        }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <div class="col-md-2 sidebar d-flex flex-column justify-content-start p-3">
            <h4 class="text-white text-center mb-4">Employee Panel</h4>
            <a href="#"><i class="bi bi-speedometer2 me-2"></i> Dashboard</a>
            <a href="#"><i class="bi bi-box-seam me-2"></i> Manage Products</a>
            <a href="/EcommerceWebsite/view/employee/EmployeeOrders.jsp"><i class="bi bi-bag-check me-2"></i> Orders</a>
            
            <a href="#"><i class="bi bi-person-lines-fill me-2"></i> Customers</a>
            <a href="#"><i class="bi bi-gear me-2"></i> Settings</a>
            <a href="#"><i class="bi bi-box-arrow-right me-2"></i> Logout</a>
        </div>

        <!-- Content -->
        <div class="col-md-10 content-area">
            <h2 class="dashboard-title animate__animated animate__fadeInDown">Welcome,</h2>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="p-4 dashboard-card text-center animate__animated animate__zoomIn">
                        <div class="card-icon mb-2"><i class="bi bi-box-seam"></i></div>
                        <h5>Total Products</h5>
                        <p class="text-muted">120</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="p-4 dashboard-card text-center animate__animated animate__zoomIn animate__delay-1s">
                        <div class="card-icon mb-2"><i class="bi bi-bag-check"></i></div>
                        <h5>New Orders</h5>
                        <p class="text-muted">34</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="p-4 dashboard-card text-center animate__animated animate__zoomIn animate__delay-2s">
                        <div class="card-icon mb-2"><i class="bi bi-person-lines-fill"></i></div>
                        <h5>Customers</h5>
                        <p class="text-muted">89</p>
                    </div>
                </div>
            </div>

            <div class="mt-5">
                <h4 class="mb-3">Quick Actions</h4>
                <button class="btn btn-primary me-2"><i class="bi bi-plus-lg me-1"></i>Add Product</button>
                <button class="btn btn-success me-2"><i class="bi bi-box-arrow-in-up-right me-1"></i>View Orders</button>
                <button class="btn btn-warning"><i class="bi bi-pencil-square me-1"></i>Edit Profile</button>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
