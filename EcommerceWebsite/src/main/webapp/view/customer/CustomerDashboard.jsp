<%@page import="com.example.model.Customer"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.CustomerDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<jsp:include page="headers.jsp" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />

<style>
:root {
	--primary-color: #4169e1; /* Royal Blue */
	--primary-dark: #1e3b8a;
	--primary-light: #e6f0ff;
	--secondary-color: #3a3a3a; /* Dark Gray */
	--secondary-light: #f8f9fa;
	--accent-color: #ff6b6b;
	--text-dark: #2d3748;
	--text-light: #f8f9fa;
	--shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.12);
	--shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);
	--shadow-lg: 0 10px 25px rgba(0, 0, 0, 0.1);
	--transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
}

body {
	background-color: #f5f7fa;
	font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
	color: var(--text-dark);
}

.sidebar {
	background: white;
	min-height: 100vh;
	box-shadow: var(--shadow-md);
	position: fixed;
	width: 250px;
	transition: var(--transition);
	z-index: 1000;
}

.main-content {
	margin-left: 250px;
	padding: 2rem;
	transition: var(--transition);
}

.dashboard-header {
	background: white;
	padding: 1.5rem;
	border-radius: 12px;
	margin-bottom: 2rem;
	box-shadow: var(--shadow-sm);
	transition: var(--transition);
}

.dashboard-header:hover {
	box-shadow: var(--shadow-md);
}

.dashboard-card {
	background: white;
	border-radius: 12px;
	padding: 1.5rem;
	margin-bottom: 2rem;
	box-shadow: var(--shadow-sm);
	transition: var(--transition);
	height: 100%;
	border-left: 4px solid transparent;
}

.dashboard-card:hover {
	transform: translateY(-5px);
	box-shadow: var(--shadow-lg);
}

.card-primary {
	border-left-color: var(--primary-color);
}

.card-success {
	border-left-color: #4ade80;
}

.card-warning {
	border-left-color: #f59e0b;
}

.card-danger {
	border-left-color: var(--accent-color);
}

.stat-number {
	font-size: 2rem;
	font-weight: 700;
	margin-bottom: 0.5rem;
	color: var(--primary-dark);
}

.progress {
	height: 8px;
	border-radius: 4px;
}

.order-item {
	border-bottom: 1px solid #eee;
	padding: 1rem 0;
	transition: var(--transition);
}

.order-item:hover {
	background-color: var(--primary-light);
}

.order-status {
	padding: 0.25rem 0.75rem;
	border-radius: 20px;
	font-size: 0.75rem;
	font-weight: 600;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

.status-processing {
	background-color: #fff3cd;
	color: #856404;
}

.status-shipped {
	background-color: #cce5ff;
	color: #004085;
}

.status-delivered {
	background-color: #d4edda;
	color: #155724;
}

.status-cancelled {
	background-color: #f8d7da;
	color: #721c24;
}

.review-item {
	background-color: var(--secondary-light);
	border-radius: 10px;
	padding: 1.25rem;
	margin-bottom: 1rem;
	transition: var(--transition);
}

.review-item:hover {
	transform: translateX(5px);
}

.rating {
	color: #ffc107;
	margin-bottom: 0.5rem;
}

.user-avatar {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	object-fit: cover;
	transition: var(--transition);
	border: 2px solid white;
	box-shadow: var(--shadow-sm);
}

.user-avatar:hover {
	transform: scale(1.1);
}

.nav-link {
	color: var(--secondary-color);
	padding: 0.75rem 1.5rem;
	border-radius: 8px;
	margin-bottom: 0.25rem;
	transition: var(--transition);
	font-weight: 500;
}

.nav-link:hover, .nav-link.active {
	background-color: var(--primary-light);
	color: var(--primary-color);
	transform: translateX(5px);
}

.nav-link i {
	margin-right: 10px;
	width: 20px;
	text-align: center;
}

.profile-avatar {
	width: 80px;
	height: 80px;
	border-radius: 50%;
	object-fit: cover;
	border: 3px solid white;
	box-shadow: var(--shadow-md);
	transition: var(--transition);
}

.profile-avatar:hover {
	transform: scale(1.05);
	box-shadow: var(--shadow-lg);
}

@media ( max-width : 992px) {
	.sidebar {
		transform: translateX(-100%);
		position: fixed;
		top: 0;
		left: 0;
		height: 100vh;
		z-index: 1050;
	}
	.sidebar.active {
		transform: translateX(0);
	}
	.main-content {
		margin-left: 0;
	}
	.overlay {
		position: fixed;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		background: rgba(0, 0, 0, 0.5);
		z-index: 1040;
		display: none;
	}
	.overlay.active {
		display: block;
	}
}

/* Navbar Styles */
.navbar-custom {
	background: linear-gradient(135deg, var(--primary-color),
		var(--primary-dark));
	box-shadow: var(--shadow-md);
	padding: 0.5rem 1rem;
}

.navbar-brand-custom {
	color: white;
	font-weight: 700;
	font-size: 1.5rem;
	letter-spacing: 1px;
	transition: var(--transition);
}

.navbar-brand-custom:hover {
	color: var(--text-light);
	transform: translateY(-2px);
}

.nav-link-custom {
	color: rgba(255, 255, 255, 0.9);
	padding: 0.5rem 1rem;
	margin: 0 0.2rem;
	border-radius: 6px;
	transition: var(--transition);
	font-weight: 500;
}

.nav-link-custom:hover {
	color: white;
	background-color: rgba(255, 255, 255, 0.15);
	transform: translateY(-2px);
}

.navbar-toggler-custom {
	border-color: rgba(255, 255, 255, 0.5);
}

.navbar-toggler-icon-custom {
	background-image:
		url("data:image/svg+xml,%3csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3e%3cpath stroke='rgba(255, 255, 255, 0.8)' stroke-width='2' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
}

/* Profile Dropdown */
.dropdown-menu-custom {
	border: none;
	box-shadow: var(--shadow-lg);
	border-radius: 10px;
	padding: 0.5rem;
	margin-top: 0.75rem;
}

.dropdown-item-custom {
	padding: 0.5rem 1rem;
	border-radius: 6px;
	transition: var(--transition);
	font-weight: 500;
}

.dropdown-item-custom:hover {
	background-color: var(--primary-light);
	color: var(--primary-color);
	transform: translateX(5px);
}

/* Animations */
@
keyframes fadeIn {from { opacity:0;
	transform: translateY(10px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
.animate-fadeIn {
	animation: fadeIn 0.5s ease-out forwards;
}

.delay-1 {
	animation-delay: 0.1s;
}

.delay-2 {
	animation-delay: 0.2s;
}

.delay-3 {
	animation-delay: 0.3s;
}

.delay-4 {
	animation-delay: 0.4s;
}

/* Pulse Animation for Notifications */
@
keyframes pulse { 0% {
	transform: scale(1);
}

50
%
{
transform
:
scale(
1.1
);
}
100
%
{
transform
:
scale(
1
);
}
}
.pulse {
	animation: pulse 1.5s infinite;
}

/* Floating Action Button */
.fab {
	position: fixed;
	bottom: 2rem;
	right: 2rem;
	width: 56px;
	height: 56px;
	border-radius: 50%;
	background: var(--primary-color);
	color: white;
	display: flex;
	align-items: center;
	justify-content: center;
	box-shadow: var(--shadow-lg);
	z-index: 100;
	transition: var(--transition);
}

.fab:hover {
	transform: translateY(-5px) scale(1.05);
	background: var(--primary-dark);
}

/* Custom Scrollbar */
::-webkit-scrollbar {
	width: 8px;
}

::-webkit-scrollbar-track {
	background: #f1f1f1;
	border-radius: 10px;
}

::-webkit-scrollbar-thumb {
	background: var(--primary-color);
	border-radius: 10px;
}

::-webkit-scrollbar-thumb:hover {
	background: var(--primary-dark);
}
</style>
</head>
<body>
	<% Customer customer = (Customer) session.getAttribute("customer"); %>

	<!-- Overlay for Mobile -->
	<div class="overlay"></div>

	<!-- Floating Action Button -->
	<div class="fab animate__animated animate__bounceInUp" id="fab">
		<i class="bi bi-question-lg"></i>
	</div>

	<nav class="navbar navbar-expand-lg navbar-custom sticky-top">
		<div class="container-fluid">
			<!-- Sidebar Toggle for Mobile -->
			<button class="navbar-toggler me-2 navbar-toggler-custom"
				type="button" id="sidebarToggle">
				<span class="navbar-toggler-icon navbar-toggler-icon-custom"></span>
			</button>

			<a class="navbar-brand navbar-brand-custom" href="/EcommerceWebsite">
				<i class="fas fa-shopping-bag me-2"></i>Customer Dashboard
			</a>

			<div class="d-flex align-items-center ms-auto">
				<!-- Notification -->
				<div class="dropdown me-3">
					<a class="nav-link nav-link-custom position-relative" href="#"
						role="button" id="notificationDropdown" data-bs-toggle="dropdown">
						<i class="bi bi-bell"></i> <span
						class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger pulse">
							3 </span>
					</a>
					<ul
						class="dropdown-menu dropdown-menu-custom dropdown-menu-end animate__animated animate__fadeIn"
						aria-labelledby="notificationDropdown">
						<li><h6 class="dropdown-header">Notifications</h6></li>
						<li><a class="dropdown-item dropdown-item-custom" href="#">New
								order received</a></li>
						<li><a class="dropdown-item dropdown-item-custom" href="#">Your
								item has shipped</a></li>
						<li><a class="dropdown-item dropdown-item-custom" href="#">Payment
								received</a></li>
					</ul>
				</div>

				<!-- User Profile Dropdown -->
				
				<div class="dropdown">
					<a
						class="d-flex align-items-center text-decoration-none dropdown-toggle"
					 id="userDropdown" role="button" data-bs-toggle="dropdown"
						aria-expanded="false"> <img
						src="/uploads/<%=customer.getProfilepic()%>" class="user-avatar me-2"
						style="width: 35px; height: 35px; border-radius: 50%;"> <span
						class="d-none d-md-inline text-white"><%=customer.getFirstName()%>
							<%=customer.getLastName()%></span>
					</a>
					<!-- Pencil icon (Edit Profile) -->
    <a href="/EcommerceWebsite/Customer/EditCustomer?customerId=<%=customer.getCustomerId()%>" class="position-absolute" style="top: 0; right: 0; transform: translate(25%, -25%);">
        <i class="bi bi-pencil-square text-light bg-primary rounded-circle p-1" title="Edit Profile"></i>
    </a>
					<ul
						class="dropdown-menu dropdown-menu-custom dropdown-menu-end animate__animated animate__fadeIn"
						aria-labelledby="userDropdown">
						<li><a class="dropdown-item dropdown-item-custom" href="#"><i
								class="bi bi-person me-2"></i> Profile</a></li>
						<li><a class="dropdown-item dropdown-item-custom" href="#"><i
								class="bi bi-gear me-2"></i> Settings</a></li>
						<li><a class="dropdown-item dropdown-item-custom" href="#"><i
								class="bi bi-wallet2 me-2"></i> Billing</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item dropdown-item-custom"
							onclick="return confirm('Are you sure you want to logout?')"
							href="/EcommerceWebsite/CustomerLogout"><i
								class="bi bi-box-arrow-right me-2"></i> Logout</a></li>
					</ul>
				</div>
				

			</div>
		</div>
	</nav>

	<div class="sidebar">
		<div class="p-4">
			<nav class="nav flex-column mt-3">
				<a class="nav-link active animate-fadeIn delay-1" href="#"> <i
					class="bi bi-speedometer2"></i> Dashboard
				</a> <a class="nav-link animate-fadeIn delay-2" href="/EcommerceWebsite/view/customer/ViewOrders.jsp?customerId=<%=customer.getCustomerId()%>"> <i
					class="bi bi-cart"></i> Orders
				</a> <a class="nav-link animate-fadeIn delay-3" href="#"> <i
					class="bi bi-heart"></i> Wishlist
				</a> <a class="nav-link animate-fadeIn delay-4" href="#"> <i
					class="bi bi-star"></i> Reviews
				</a> <a class="nav-link animate-fadeIn delay-1" href="#"> <i
					class="bi bi-credit-card"></i> Payments
				</a> <a class="nav-link animate-fadeIn delay-2" href="#"> <i
					class="bi bi-gear"></i> Settings
				</a> <a class="nav-link animate-fadeIn delay-3" href="#"> <i
					class="bi bi-question-circle"></i> Help Center
				</a>
				<a class="nav-link animate-fadeIn delay-1"
							onclick="return confirm('Are you sure you want to logout?')"
							href="/EcommerceWebsite/CustomerLogout"><i
								class="bi bi-box-arrow-right me-2"></i>Logout</a>
			</nav>
		</div>
	</div>

	<div class="main-content">
		<div class="dashboard-header animate__animated animate__fadeIn">
			<h2>
				Welcome back,
				
				<%=customer.getFirstName()%>!
				
			</h2>
			<p class="text-muted mb-0">Here's what's happening with your
				account today.</p>
		</div>

		<div class="row">
			<!-- Stats Cards -->
			<div class="col-md-6 col-lg-3">
				<div
					class="dashboard-card card-primary animate__animated animate__fadeIn delay-1">
					<div class="card-icon text-primary">
						<i class="bi bi-cart"></i>
					</div>
					<h5>Total Orders</h5>
					<div class="stat-number">24</div>
					<small class="text-muted">+2 from last month</small>
					<div class="progress mt-2">
						<div class="progress-bar bg-primary" role="progressbar"
							style="width: 75%" aria-valuenow="75" aria-valuemin="0"
							aria-valuemax="100"></div>
					</div>
				</div>
			</div>

			<div class="col-md-6 col-lg-3">
				<div
					class="dashboard-card card-success animate__animated animate__fadeIn delay-2">
					<div class="card-icon text-success">
						<i class="bi bi-check-circle"></i>
					</div>
					<h5>Completed</h5>
					<div class="stat-number">18</div>
					<small class="text-muted">75% success rate</small>
					<div class="progress mt-2">
						<div class="progress-bar bg-success" role="progressbar"
							style="width: 75%" aria-valuenow="75" aria-valuemin="0"
							aria-valuemax="100"></div>
					</div>
				</div>
			</div>

			<div class="col-md-6 col-lg-3">
				<div
					class="dashboard-card card-warning animate__animated animate__fadeIn delay-3">
					<div class="card-icon text-warning">
						<i class="bi bi-clock-history"></i>
					</div>
					<h5>In Progress</h5>
					<div class="stat-number">4</div>
					<small class="text-muted">2 awaiting shipment</small>
					<div class="progress mt-2">
						<div class="progress-bar bg-warning" role="progressbar"
							style="width: 25%" aria-valuenow="25" aria-valuemin="0"
							aria-valuemax="100"></div>
					</div>
				</div>
			</div>

			<div class="col-md-6 col-lg-3">
				<div
					class="dashboard-card card-danger animate__animated animate__fadeIn delay-4">
					<div class="card-icon text-danger">
						<i class="bi bi-coin"></i>
					</div>
					<h5>Cashback Points</h5>
					<div class="stat-number">1,250</div>
					<small class="text-muted">$12.50 value</small>
					<div class="progress mt-2">
						<div class="progress-bar bg-danger" role="progressbar"
							style="width: 60%" aria-valuenow="60" aria-valuemin="0"
							aria-valuemax="100"></div>
					</div>
				</div>
			</div>
		</div>

		<div class="row">
			<!-- Recent Orders -->
			<div class="col-lg-8">
				<div class="dashboard-card animate__animated animate__fadeIn">
					<div class="d-flex justify-content-between align-items-center mb-4">
						<h4>Recent Orders</h4>
						<a href="#" class="btn btn-sm btn-outline-primary">View All</a>
					</div>

					<div class="order-list">
						<div class="order-item animate__animated animate__fadeIn delay-1">
							<div class="row align-items-center">
								<div class="col-md-2">
									<span class="badge order-status status-delivered">Delivered</span>
								</div>
								<div class="col-md-4">
									<strong>#ORD-2023-1254</strong>
									<div class="text-muted">June 12, 2023</div>
								</div>
								<div class="col-md-3">3 items</div>
								<div class="col-md-3 text-end">
									<strong>$124.99</strong>
								</div>
							</div>
						</div>

						<div class="order-item animate__animated animate__fadeIn delay-2">
							<div class="row align-items-center">
								<div class="col-md-2">
									<span class="badge order-status status-shipped">Shipped</span>
								</div>
								<div class="col-md-4">
									<strong>#ORD-2023-1253</strong>
									<div class="text-muted">June 8, 2023</div>
								</div>
								<div class="col-md-3">1 item</div>
								<div class="col-md-3 text-end">
									<strong>$59.99</strong>
								</div>
							</div>
						</div>

						<div class="order-item animate__animated animate__fadeIn delay-3">
							<div class="row align-items-center">
								<div class="col-md-2">
									<span class="badge order-status status-processing">Processing</span>
								</div>
								<div class="col-md-4">
									<strong>#ORD-2023-1252</strong>
									<div class="text-muted">June 5, 2023</div>
								</div>
								<div class="col-md-3">2 items</div>
								<div class="col-md-3 text-end">
									<strong>$89.98</strong>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- Cashback Progress -->
			<div class="col-lg-4">
				<div class="dashboard-card animate__animated animate__fadeIn">
					<h4 class="mb-4">Rewards Progress</h4>
					<div class="text-center mb-3">
						<div class="position-relative d-inline-block">
							<div class="position-absolute top-50 start-50 translate-middle">
								<h3 class="mb-0">1,250</h3>
								<small class="text-muted">points</small>
							</div>
							<svg width="150" height="150" viewBox="0 0 36 36"
								class="circular-chart">
                            <path class="circle-bg"
									d="M18 2.0845
                                a 15.9155 15.9155 0 0 1 0 31.831
                                a 15.9155 15.9155 0 0 1 0 -31.831"
									fill="none" stroke="#eee" stroke-width="3" />
                            <path class="circle"
									stroke-dasharray="60, 100"
									d="M18 2.0845
                                a 15.9155 15.9155 0 0 1 0 31.831
                                a 15.9155 15.9155 0 0 1 0 -31.831"
									fill="none" stroke="var(--primary-color)" stroke-width="3"
									stroke-linecap="round" />
                        </svg>
						</div>
					</div>
					<div class="mb-3">
						<div class="d-flex justify-content-between mb-1">
							<span>Silver Tier (500 pts)</span> <span>Gold Tier (2,000
								pts)</span>
						</div>
						<div class="progress">
							<div class="progress-bar bg-primary" role="progressbar"
								style="width: 60%;" aria-valuenow="60" aria-valuemin="0"
								aria-valuemax="100"></div>
						</div>
					</div>
					<p class="text-muted">Earn 750 more points to reach Gold status
						and get 5% cashback on all purchases.</p>
					<button class="btn btn-primary w-100">View Rewards</button>
				</div>
			</div>
		</div>

		<div class="row">
			<!-- Recent Reviews -->
			<div class="col-lg-6">
				<div class="dashboard-card animate__animated animate__fadeIn">
					<div class="d-flex justify-content-between align-items-center mb-4">
						<h4>Your Reviews</h4>
						<a href="#" class="btn btn-sm btn-outline-primary">View All</a>
					</div>

					<div class="review-item animate__animated animate__fadeIn delay-1">
						<div class="d-flex align-items-center mb-2">
							<img
								src="https://m.media-amazon.com/images/I/71WkDp--uqL._AC_UL320_.jpg"
								class="me-3" width="60" alt="Product">
							<div>
								<h6 class="mb-0">Wireless Headphones</h6>
								<div class="rating">
									<i class="bi bi-star-fill"></i> <i class="bi bi-star-fill"></i>
									<i class="bi bi-star-fill"></i> <i class="bi bi-star-fill"></i>
									<i class="bi bi-star"></i>
								</div>
							</div>
						</div>
						<p class="mb-0">Great sound quality and battery life, but the
							ear cushions could be more comfortable for long sessions.</p>
					</div>

					<div class="review-item animate__animated animate__fadeIn delay-2">
						<div class="d-flex align-items-center mb-2">
							<img
								src="https://m.media-amazon.com/images/I/71rXSVqET9L._AC_UL320_.jpg"
								class="me-3" width="60" alt="Product">
							<div>
								<h6 class="mb-0">Smart Watch</h6>
								<div class="rating">
									<i class="bi bi-star-fill"></i> <i class="bi bi-star-fill"></i>
									<i class="bi bi-star-fill"></i> <i class="bi bi-star-fill"></i>
									<i class="bi bi-star-fill"></i>
								</div>
							</div>
						</div>
						<p class="mb-0">Absolutely love this watch! Tracks all my
							activities accurately and the battery lasts a week.</p>
					</div>
				</div>
			</div>

			<!-- Order Tracking -->
			<div class="col-lg-6">
				<div class="dashboard-card animate__animated animate__fadeIn">
					<h4 class="mb-4">Order Tracking</h4>

					<div class="tracking-container">
						<div
							class="tracking-item active animate__animated animate__fadeIn delay-1">
							<div class="tracking-icon">
								<i class="bi bi-cart"></i>
							</div>
							<div class="tracking-content">
								<h6>Order Placed</h6>
								<p class="text-muted mb-0">June 5, 2023 - 10:30 AM</p>
							</div>
						</div>

						<div
							class="tracking-item active animate__animated animate__fadeIn delay-2">
							<div class="tracking-icon">
								<i class="bi bi-check-circle"></i>
							</div>
							<div class="tracking-content">
								<h6>Order Confirmed</h6>
								<p class="text-muted mb-0">June 5, 2023 - 11:45 AM</p>
							</div>
						</div>

						<div
							class="tracking-item active animate__animated animate__fadeIn delay-3">
							<div class="tracking-icon">
								<i class="bi bi-box-seam"></i>
							</div>
							<div class="tracking-content">
								<h6>Order Processed</h6>
								<p class="text-muted mb-0">June 6, 2023 - 9:15 AM</p>
							</div>
						</div>

						<div
							class="tracking-item animate__animated animate__fadeIn delay-4">
							<div class="tracking-icon">
								<i class="bi bi-truck"></i>
							</div>
							<div class="tracking-content">
								<h6>Shipped</h6>
								<p class="text-muted mb-0">Estimated: June 8, 2023</p>
							</div>
						</div>

						<div
							class="tracking-item animate__animated animate__fadeIn delay-1">
							<div class="tracking-icon">
								<i class="bi bi-house-door"></i>
							</div>
							<div class="tracking-content">
								<h6>Delivered</h6>
								<p class="text-muted mb-0">Estimated: June 10-12, 2023</p>
							</div>
						</div>
					</div>

					<div
						class="alert alert-info mt-4 animate__animated animate__fadeIn">
						<i class="bi bi-info-circle me-2"></i> Your order is being
						processed and will be shipped soon.
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Bootstrap 5 JS Bundle with Popper -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

	<!-- Custom JS -->
	<script>
    // Sidebar Toggle for Mobile
    document.getElementById('sidebarToggle').addEventListener('click', function() {
        document.querySelector('.sidebar').classList.toggle('active');
        document.querySelector('.overlay').classList.toggle('active');
    });
    
    // Close sidebar when clicking on overlay
    document.querySelector('.overlay').addEventListener('click', function() {
        document.querySelector('.sidebar').classList.remove('active');
        this.classList.remove('active');
    });
    
    // Floating Action Button
    document.getElementById('fab').addEventListener('click', function() {
        alert('Need help? Contact our support team at support@ecommerce.com');
    });
    
    // Animate elements when they come into view
    const animateOnScroll = function() {
        const elements = document.querySelectorAll('.animate-fadeIn, .animate__animated');
        
        elements.forEach(element => {
            const elementPosition = element.getBoundingClientRect().top;
            const windowHeight = window.innerHeight;
            
            if (elementPosition < windowHeight - 100) {
                element.classList.add('animate__fadeIn');
            }
        });
    };
    
    window.addEventListener('scroll', animateOnScroll);
    window.addEventListener('load', animateOnScroll);
</script>

	<!-- Custom CSS for tracking -->
	<style>
.tracking-container {
	position: relative;
	padding-left: 30px;
}

.tracking-item {
	padding-bottom: 1.5rem;
	position: relative;
}

.tracking-item:last-child {
	padding-bottom: 0;
}

.tracking-item::before {
	content: '';
	position: absolute;
	left: -20px;
	top: 0;
	height: 100%;
	width: 2px;
	background-color: #e9ecef;
}

.tracking-item.active::before {
	background-color: var(--primary-color);
}

.tracking-item:last-child::before {
	display: none;
}

.tracking-icon {
	position: absolute;
	left: -30px;
	top: 0;
	width: 20px;
	height: 20px;
	border-radius: 50%;
	background-color: #e9ecef;
	display: flex;
	align-items: center;
	justify-content: center;
	color: white;
	font-size: 0.7rem;
}

.tracking-item.active .tracking-icon {
	background-color: var(--primary-color);
}

.tracking-content {
	padding-left: 1rem;
}

.circular-chart {
	display: block;
	margin: 0 auto;
}

.circle {
	stroke-dashoffset: 0;
	transition: stroke-dasharray 1s ease-in-out;
}
</style>
</body>
</html>