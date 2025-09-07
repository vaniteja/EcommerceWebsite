<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <jsp:include page="headers.jsp"/>
    <jsp:include page="Styles.jsp"/>
    <style>
        :root {
            --primary: #6366f1;
            --primary-light: #818cf8;
            --secondary: #f59e0b;
            --success: #10b981;
            --danger: #ef4444;
            --dark: #1e293b;
            --light: #f8fafc;
            --gray: #94a3b8;
        }
        
        body {
            background-color: #f1f5f9;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
        }
        
        .dashboard-header {
            margin: 1.5rem 0;
            padding-bottom: 1rem;
            border-bottom: 1px solid #e2e8f0;
        }
        
        .stat-card {
            border-radius: 0.75rem;
            overflow: hidden;
            transition: all 0.3s ease;
            border: 1px solid #e2e8f0;
            position: relative;
            overflow: hidden;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }
        
        .stat-card .card-body {
            padding: 1.5rem;
            position: relative;
            z-index: 2;
        }
        
        .stat-card .stat-title {
            color: #64748b;
            font-size: 0.875rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
        
        .stat-card .stat-value {
            font-size: 1.875rem;
            font-weight: 700;
            color: #1e293b;
            margin: 0.5rem 0;
        }
        
        .stat-card .stat-change {
            display: flex;
            align-items: center;
            font-size: 0.875rem;
            gap: 0.25rem;
        }
        
        .stat-card .stat-change.positive {
            color: var(--success);
        }
        
        .stat-card .stat-change.negative {
            color: var(--danger);
        }
        
        .stat-card .stat-icon {
            width: 3rem;
            height: 3rem;
            border-radius: 0.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }
        
        .stat-card .wave-bg {
            position: absolute;
            bottom: 0;
            right: 0;
            width: 100px;
            height: 100px;
            opacity: 0.1;
            z-index: 1;
        }
        
        .primary-bg {
            background-color: rgba(99, 102, 241, 0.1);
            color: var(--primary);
        }
        
        .secondary-bg {
            background-color: rgba(245, 158, 11, 0.1);
            color: var(--secondary);
        }
        
        .success-bg {
            background-color: rgba(16, 185, 129, 0.1);
            color: var(--success);
        }
        
        .danger-bg {
            background-color: rgba(239, 68, 68, 0.1);
            color: var(--danger);
        }
        
        .chart-container {
            position: relative;
            height: 300px;
        }
        
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .quick-action-btn {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 1.5rem 1rem;
            border-radius: 0.75rem;
            background: white;
            border: 1px solid #e2e8f0;
            transition: all 0.3s ease;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .quick-action-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            border-color: var(--primary-light);
        }
        
        .quick-action-btn i {
            font-size: 1.75rem;
            margin-bottom: 0.75rem;
            color: var(--primary);
            position: relative;
            z-index: 2;
        }
        
        .quick-action-btn span {
            font-weight: 500;
            color: var(--dark);
            position: relative;
            z-index: 2;
        }
        
        .quick-action-btn::after {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, transparent, rgba(99, 102, 241, 0.1));
            transform: rotate(30deg);
            transition: all 0.3s ease;
            opacity: 0;
        }
        
        .quick-action-btn:hover::after {
            opacity: 1;
        }
        
        .card {
            border: 1px solid #e2e8f0;
            border-radius: 0.75rem;
            background: white;
            transition: all 0.3s ease;
        }
        
        .card:hover {
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }
        
        .card-header {
            background: transparent;
            border-bottom: 1px solid #e2e8f0;
            padding: 1.25rem 1.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .card-title {
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 0;
        }
        
        .table th {
            padding: 1rem 1.5rem;
            background: #f8fafc;
            color: #64748b;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 0.05em;
            border-bottom-width: 1px;
        }
        
        .table td {
            padding: 1rem 1.5rem;
            vertical-align: middle;
            border-bottom-width: 1px;
        }
        
        .product-img {
            width: 40px;
            height: 40px;
            border-radius: 0.5rem;
            object-fit: cover;
        }
        
        .customer-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 0.75rem;
        }
        
        .badge {
            padding: 0.35rem 0.75rem;
            font-weight: 500;
            font-size: 0.75rem;
            border-radius: 50px;
        }
        
        .badge-primary {
            background-color: rgba(99, 102, 241, 0.1);
            color: var(--primary);
        }
        
        .badge-success {
            background-color: rgba(16, 185, 129, 0.1);
            color: var(--success);
        }
        
        .badge-warning {
            background-color: rgba(245, 158, 11, 0.1);
            color: var(--secondary);
        }
        
        .badge-danger {
            background-color: rgba(239, 68, 68, 0.1);
            color: var(--danger);
        }
        
        .progress {
            height: 8px;
            border-radius: 4px;
            background-color: #e2e8f0;
        }
        
        .progress-bar {
            border-radius: 4px;
        }
        
        .activity-item {
            position: relative;
            padding-left: 2rem;
            padding-bottom: 1.5rem;
            border-left: 1px solid #e2e8f0;
        }
        
        .activity-item:last-child {
            padding-bottom: 0;
            border-left-color: transparent;
        }
        
        .activity-item::before {
            content: '';
            position: absolute;
            left: -6px;
            top: 0;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: var(--primary);
            border: 2px solid white;
        }
        
        .activity-time {
            font-size: 0.75rem;
            color: #64748b;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .fade-in {
            animation: fadeIn 0.5s ease-out forwards;
        }
        
        .top-product-item {
            display: flex;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px solid #f1f5f9;
        }
        
        .top-product-item:last-child {
            border-bottom: none;
        }
        
        .product-rank {
            width: 24px;
            height: 24px;
            border-radius: 4px;
            background: #f1f5f9;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.75rem;
            font-weight: 600;
            margin-right: 1rem;
            color: #64748b;
        }
        
        .product-rank.top {
            background: var(--primary);
            color: white;
        }
        
        .goal-card {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
            border-radius: 0.75rem;
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
        }
        
        .goal-card::after {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 100%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
        }
        
        .goal-card h3 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }
        
        .goal-card p {
            opacity: 0.9;
            margin-bottom: 1.5rem;
        }
        
        .goal-progress {
            height: 8px;
            background: rgba(255,255,255,0.2);
            border-radius: 4px;
            margin-bottom: 1rem;
        }
        
        .goal-progress-bar {
            height: 100%;
            border-radius: 4px;
            background: white;
            width: 65%;
            position: relative;
        }
        
        .goal-progress-bar::after {
            content: '65%';
            position: absolute;
            right: 0;
            top: -20px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        
        .goal-stats {
            display: flex;
            justify-content: space-between;
        }
        
        .goal-stat {
            text-align: center;
        }
        
        .goal-stat-value {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 0.25rem;
        }
        
        .goal-stat-label {
            font-size: 0.75rem;
            opacity: 0.8;
        }
        
        .notification-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--danger);
            color: white;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.65rem;
            font-weight: 600;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<jsp:include page="admenu.jsp"/>

<!-- Main Content -->
<div class="container-fluid py-4">
    <div class="dashboard-header">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <h2 class="h4 font-weight-bold mb-1">Store Performance Dashboard</h2>
                <p class="text-muted mb-0">Welcome back! Here's your store's performance at a glance.</p>
            </div>
            <div class="d-flex align-items-center">
                <div class="me-3 position-relative">
                    <button class="btn btn-light position-relative">
                        <i class="bi bi-bell"></i>
                        <span class="notification-badge">3</span>
                    </button>
                </div>
                <button class="btn btn-primary">
                    <i class="bi bi-download me-2"></i>Export Report
                </button>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="quick-actions">
        <button class="quick-action-btn fade-in" style="animation-delay: 0.1s">
            <i class="bi bi-plus-circle"></i>
            <span>Add New Product</span>
        </button>
        <button class="quick-action-btn fade-in" style="animation-delay: 0.2s">
            <i class="bi bi-truck"></i>
            <span>Process Orders</span>
        </button>
        <button class="quick-action-btn fade-in" style="animation-delay: 0.3s">
            <i class="bi bi-megaphone"></i>
            <span>Run Promotion</span>
        </button>
        <button class="quick-action-btn fade-in" style="animation-delay: 0.4s">
            <i class="bi bi-people"></i>
            <span>Customer Segments</span>
        </button>
        <button class="quick-action-btn fade-in" style="animation-delay: 0.5s">
            <i class="bi bi-graph-up"></i>
            <span>View Analytics</span>
        </button>
    </div>

    <!-- Goal Card -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="goal-card fade-in" style="animation-delay: 0.1s">
                <h3>Monthly Revenue Goal</h3>
                <p>You've reached 65% of your monthly target. Keep it up!</p>
                <div class="goal-progress">
                    <div class="goal-progress-bar"></div>
                </div>
                <div class="goal-stats">
                    <div class="goal-stat">
                        <div class="goal-stat-value">$48,562</div>
                        <div class="goal-stat-label">Current Revenue</div>
                    </div>
                    <div class="goal-stat">
                        <div class="goal-stat-value">$75,000</div>
                        <div class="goal-stat-label">Monthly Goal</div>
                    </div>
                    <div class="goal-stat">
                        <div class="goal-stat-value">15 Days</div>
                        <div class="goal-stat-label">Remaining</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Stat Cards -->
    <div class="row g-4 mb-4">
        <div class="col-xl-3 col-md-6">
            <div class="stat-card fade-in" style="animation-delay: 0.1s">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <p class="stat-title">Today's Revenue</p>
                            <h3 class="stat-value">$3,842</h3>
                            <div class="stat-change positive">
                                <i class="bi bi-arrow-up"></i> 24% from yesterday
                            </div>
                        </div>
                        <div class="stat-icon primary-bg">
                            <i class="bi bi-currency-dollar"></i>
                        </div>
                    </div>
                    <svg class="wave-bg" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
                        <path fill="var(--primary)" d="M45,-65.2C58.2,-58.6,68.6,-45.5,73.3,-30.5C78,-15.5,77,1.4,71.1,15.6C65.2,29.8,54.4,41.4,41.4,50.8C28.4,60.2,13.2,67.5,-2.5,70.8C-18.2,74.1,-36.4,73.4,-49.5,65.1C-62.6,56.8,-70.6,40.9,-73.8,24.3C-77,7.7,-75.4,-9.6,-67.3,-23.6C-59.2,-37.6,-44.6,-48.3,-30.8,-54.7C-17,-61.1,-4,-63.2,10.4,-76.5C24.8,-89.8,31.7,-71.8,45,-65.2Z" transform="translate(100 100)" />
                    </svg>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="stat-card fade-in" style="animation-delay: 0.2s">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <p class="stat-title">New Orders</p>
                            <h3 class="stat-value">42</h3>
                            <div class="stat-change positive">
                                <i class="bi bi-arrow-up"></i> 18% from yesterday
                            </div>
                        </div>
                        <div class="stat-icon secondary-bg">
                            <i class="bi bi-cart-check"></i>
                        </div>
                    </div>
                    <svg class="wave-bg" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
                        <path fill="var(--secondary)" d="M45,-65.2C58.2,-58.6,68.6,-45.5,73.3,-30.5C78,-15.5,77,1.4,71.1,15.6C65.2,29.8,54.4,41.4,41.4,50.8C28.4,60.2,13.2,67.5,-2.5,70.8C-18.2,74.1,-36.4,73.4,-49.5,65.1C-62.6,56.8,-70.6,40.9,-73.8,24.3C-77,7.7,-75.4,-9.6,-67.3,-23.6C-59.2,-37.6,-44.6,-48.3,-30.8,-54.7C-17,-61.1,-4,-63.2,10.4,-76.5C24.8,-89.8,31.7,-71.8,45,-65.2Z" transform="translate(100 100)" />
                    </svg>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="stat-card fade-in" style="animation-delay: 0.3s">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <p class="stat-title">Conversion Rate</p>
                            <h3 class="stat-value">3.8%</h3>
                            <div class="stat-change positive">
                                <i class="bi bi-arrow-up"></i> 0.6% from last week
                            </div>
                        </div>
                        <div class="stat-icon success-bg">
                            <i class="bi bi-percent"></i>
                        </div>
                    </div>
                    <svg class="wave-bg" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
                        <path fill="var(--success)" d="M45,-65.2C58.2,-58.6,68.6,-45.5,73.3,-30.5C78,-15.5,77,1.4,71.1,15.6C65.2,29.8,54.4,41.4,41.4,50.8C28.4,60.2,13.2,67.5,-2.5,70.8C-18.2,74.1,-36.4,73.4,-49.5,65.1C-62.6,56.8,-70.6,40.9,-73.8,24.3C-77,7.7,-75.4,-9.6,-67.3,-23.6C-59.2,-37.6,-44.6,-48.3,-30.8,-54.7C-17,-61.1,-4,-63.2,10.4,-76.5C24.8,-89.8,31.7,-71.8,45,-65.2Z" transform="translate(100 100)" />
                    </svg>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="stat-card fade-in" style="animation-delay: 0.4s">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <p class="stat-title">Avg. Order Value</p>
                            <h3 class="stat-value">$91.45</h3>
                            <div class="stat-change negative">
                                <i class="bi bi-arrow-down"></i> 2.1% from yesterday
                            </div>
                        </div>
                        <div class="stat-icon danger-bg">
                            <i class="bi bi-basket"></i>
                        </div>
                    </div>
                    <svg class="wave-bg" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
                        <path fill="var(--danger)" d="M45,-65.2C58.2,-58.6,68.6,-45.5,73.3,-30.5C78,-15.5,77,1.4,71.1,15.6C65.2,29.8,54.4,41.4,41.4,50.8C28.4,60.2,13.2,67.5,-2.5,70.8C-18.2,74.1,-36.4,73.4,-49.5,65.1C-62.6,56.8,-70.6,40.9,-73.8,24.3C-77,7.7,-75.4,-9.6,-67.3,-23.6C-59.2,-37.6,-44.6,-48.3,-30.8,-54.7C-17,-61.1,-4,-63.2,10.4,-76.5C24.8,-89.8,31.7,-71.8,45,-65.2Z" transform="translate(100 100)" />
                    </svg>
                </div>
            </div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="row mb-4">
        <div class="col-lg-8">
            <div class="card fade-in" style="animation-delay: 0.2s">
                <div class="card-header">
                    <h5 class="card-title mb-0">Sales Performance (Last 7 Days)</h5>
                </div>
                <div class="card-body">
                    <div class="chart-container">
                        <canvas id="salesChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="card fade-in" style="animation-delay: 0.3s">
                <div class="card-header">
                    <h5 class="card-title mb-0">Customer Acquisition</h5>
                </div>
                <div class="card-body">
                    <div class="chart-container">
                        <canvas id="customerChart"></canvas>
                    </div>
                    <div class="mt-4">
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-primary rounded" style="width: 12px; height: 12px;"></div>
                            <span class="ms-2 text-muted">New Customers</span>
                            <span class="ms-auto fw-bold">142</span>
                        </div>
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-success rounded" style="width: 12px; height: 12px;"></div>
                            <span class="ms-2 text-muted">Returning Customers</span>
                            <span class="ms-auto fw-bold">86</span>
                        </div>
                        <div class="d-flex align-items-center">
                            <div class="bg-warning rounded" style="width: 12px; height: 12px;"></div>
                            <span class="ms-2 text-muted">Guest Checkouts</span>
                            <span class="ms-auto fw-bold">24</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Second Row -->
    <div class="row mb-4">
        <!-- Recent Orders -->
        <div class="col-lg-7">
            <div class="card fade-in" style="animation-delay: 0.4s">
                <div class="card-header">
                    <h5 class="card-title mb-0">Recent Orders</h5>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th>Order ID</th>
                                    <th>Customer</th>
                                    <th>Date</th>
                                    <th>Status</th>
                                    <th>Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><a href="#" class="text-primary fw-bold">#ORD-6732</a></td>
                                    <td>
                                        <img src="https://randomuser.me/api/portraits/men/32.jpg" class="customer-avatar">
                                        Alex Johnson
                                    </td>
                                    <td>Today, 10:42 AM</td>
                                    <td><span class="badge badge-primary">Processing</span></td>
                                    <td class="fw-bold">$189.99</td>
                                </tr>
                                <tr>
                                    <td><a href="#" class="text-primary fw-bold">#ORD-6731</a></td>
                                    <td>
                                        <img src="https://randomuser.me/api/portraits/women/44.jpg" class="customer-avatar">
                                        Sarah Williams
                                    </td>
                                    <td>Today, 09:15 AM</td>
                                    <td><span class="badge badge-primary">Processing</span></td>
                                    <td class="fw-bold">$245.50</td>
                                </tr>
                                <tr>
                                    <td><a href="#" class="text-primary fw-bold">#ORD-6730</a></td>
                                    <td>
                                        <img src="https://randomuser.me/api/portraits/men/75.jpg" class="customer-avatar">
                                        Michael Brown
                                    </td>
                                    <td>Today, 08:30 AM</td>
                                    <td><span class="badge badge-warning">Shipped</span></td>
                                    <td class="fw-bold">$342.75</td>
                                </tr>
                                <tr>
                                    <td><a href="#" class="text-primary fw-bold">#ORD-6729</a></td>
                                    <td>
                                        <img src="https://randomuser.me/api/portraits/women/63.jpg" class="customer-avatar">
                                        Emily Davis
                                    </td>
                                    <td>Yesterday, 5:12 PM</td>
                                    <td><span class="badge badge-success">Delivered</span></td>
                                    <td class="fw-bold">$79.99</td>
                                </tr>
                                <tr>
                                    <td><a href="#" class="text-primary fw-bold">#ORD-6728</a></td>
                                    <td>
                                        <img src="https://randomuser.me/api/portraits/men/81.jpg" class="customer-avatar">
                                        David Wilson
                                    </td>
                                    <td>Yesterday, 3:45 PM</td>
                                    <td><span class="badge badge-success">Delivered</span></td>
                                    <td class="fw-bold">$156.20</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Top Products -->
        <div class="col-lg-5">
            <div class="card fade-in" style="animation-delay: 0.5s">
                <div class="card-header">
                    <h5 class="card-title mb-0">Top Selling Products</h5>
                </div>
                <div class="card-body">
                    <div class="top-product-item">
                        <div class="product-rank top">1</div>
                        <img src="../images/el2.avif" class="product-img me-3">
                        <div class="flex-grow-1">
                            <h6 class="mb-0">Smartphone </h6>
                            <small class="text-muted">Electronics - 124 sold</small>
                        </div>
                        <div class="text-end">
                            <div class="fw-bold">$24,798</div>
                            <small class="text-success">+12.5%</small>
                        </div>
                    </div>
                    <div class="top-product-item">
                        <div class="product-rank">2</div>
                        <img src="../images/prod4.jpg" class="product-img me-3">
                        <div class="flex-grow-1">
                            <h6 class="mb-0">Premium Shirts</h6>
                            <small class="text-muted">Clothes - 98 sold</small>
                        </div>
                        <div class="text-end">
                            <div class="fw-bold">$19,499</div>
                            <small class="text-success">+8.3%</small>
                        </div>
                    </div>
                    <div class="top-product-item">
                        <div class="product-rank">3</div>
                        <img src="../images/cos4.jpg" class="product-img me-3">
                        <div class="flex-grow-1">
                            <h6 class="mb-0">Luxury Skincare Set</h6>
                            <small class="text-muted">Cosmetics - 87 sold</small>
                        </div>
                        <div class="text-end">
                            <div class="fw-bold">$17,829</div>
                            <small class="text-danger">-2.1%</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Third Row -->
    <div class="row">
        <!-- Recent Activity -->
        <div class="col-lg-6">
            <div class="card fade-in" style="animation-delay: 0.6s">
                <div class="card-header">
                    <h5 class="card-title mb-0">Recent Activity</h5>
                </div>
                <div class="card-body">
                    <div class="activity-item">
                        <div class="d-flex justify-content-between">
                            <h6 class="mb-1">New high-value order</h6>
                            <small class="activity-time">15 min ago</small>
                        </div>
                        <p class="mb-0 text-muted">Order #ORD-6733 from Robert Taylor for $489.99</p>
                    </div>
                    <div class="activity-item">
                        <div class="d-flex justify-content-between">
                            <h6 class="mb-1">Inventory restocked</h6>
                            <small class="activity-time">1 hour ago</small>
                        </div>
                        <p class="mb-0 text-muted">"Smartphone X10" inventory updated (150 units)</p>
                    </div>
                    <div class="activity-item">
                        <div class="d-flex justify-content-between">
                            <h6 class="mb-1">New customer review</h6>
                            <small class="activity-time">2 hours ago</small>
                        </div>
                        <p class="mb-0 text-muted">Sarah Williams left a 5-star review for "Premium Denim Jacket"</p>
                    </div>
                    <div class="activity-item">
                        <div class="d-flex justify-content-between">
                            <h6 class="mb-1">Promotion launched</h6>
                            <small class="activity-time">4 hours ago</small>
                        </div>
                        <p class="mb-0 text-muted">"Summer Sale" promotion is now active</p>
                    </div>
                    <div class="activity-item">
                        <div class="d-flex justify-content-between">
                            <h6 class="mb-1">Abandoned cart</h6>
                            <small class="activity-time">6 hours ago</small>
                        </div>
                        <p class="mb-0 text-muted">Michael Brown abandoned cart worth $124.50</p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Marketing Performance -->
        <div class="col-lg-6">
            <div class="card fade-in" style="animation-delay: 0.7s">
                <div class="card-header">
                    <h5 class="card-title mb-0">Marketing Performance</h5>
                </div>
                <div class="card-body">
                    <div class="mb-4">
                        <div class="d-flex justify-content-between mb-2">
                            <span>Email Campaigns</span>
                            <span>12.5% CTR</span>
                        </div>
                        <div class="progress">
                            <div class="progress-bar bg-primary" style="width: 65%"></div>
                        </div>
                    </div>
                    <div class="mb-4">
                        <div class="d-flex justify-content-between mb-2">
                            <span>Social Media Ads</span>
                            <span>8.3% Conversion</span>
                        </div>
                        <div class="progress">
                            <div class="progress-bar bg-success" style="width: 45%"></div>
                        </div>
                    </div>
                    <div class="mb-4">
                        <div class="d-flex justify-content-between mb-2">
                            <span>Search Ads</span>
                            <span>5.7% Conversion</span>
                        </div>
                        <div class="progress">
                            <div class="progress-bar bg-warning" style="width: 35%"></div>
                        </div>
                    </div>
                    <div class="mb-4">
                        <div class="d-flex justify-content-between mb-2">
                            <span>Affiliate Marketing</span>
                            <span>3.2% Conversion</span>
                        </div>
                        <div class="progress">
                            <div class="progress-bar bg-info" style="width: 25%"></div>
                        </div>
                    </div>
                    <div>
                        <div class="d-flex justify-content-between mb-2">
                            <span>Direct Traffic</span>
                            <span>2.1% Conversion</span>
                        </div>
                        <div class="progress">
                            <div class="progress-bar bg-danger" style="width: 15%"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Charts Scripts -->
<script>
    // Sales Chart
    const salesCtx = document.getElementById('salesChart').getContext('2d');
    new Chart(salesCtx, {
        type: 'bar',
        data: {
            labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
            datasets: [{
                label: 'Sales',
                data: [4200, 5800, 4500, 6200, 7100, 8900, 7200],
                backgroundColor: 'rgba(99, 102, 241, 0.8)',
                borderColor: 'rgba(99, 102, 241, 1)',
                borderWidth: 0,
                borderRadius: 4,
            }]
        },
        options: {
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    backgroundColor: 'rgb(255,255,255)',
                    bodyColor: '#64748b',
                    titleMarginBottom: 10,
                    titleColor: '#1e293b',
                    titleFontSize: 14,
                    borderColor: '#e2e8f0',
                    borderWidth: 1,
                    padding: 12,
                    displayColors: false,
                    intersect: false,
                    mode: 'index',
                    caretPadding: 10,
                    callbacks: {
                        label: function(context) {
                            return '$' + context.parsed.y.toLocaleString();
                        }
                    }
                }
            },
            scales: {
                x: {
                    grid: {
                        display: false,
                        drawBorder: false
                    }
                },
                y: {
                    beginAtZero: true,
                    ticks: {
                        callback: function(value) {
                            return '$' + (value / 1000) + 'k';
                        }
                    },
                    grid: {
                        color: 'rgb(226, 232, 240)',
                        drawBorder: false,
                        borderDash: [2],
                        zeroLineColor: 'rgb(226, 232, 240)',
                        zeroLineBorderDash: [2]
                    }
                }
            }
        }
    });

    // Customer Chart
    const customerCtx = document.getElementById('customerChart').getContext('2d');
    new Chart(customerCtx, {
        type: 'doughnut',
        data: {
            labels: ['New Customers', 'Returning Customers', 'Guest Checkouts'],
            datasets: [{
                data: [142, 86, 24],
                backgroundColor: [
                    'rgba(99, 102, 241, 0.8)',
                    'rgba(16, 185, 129, 0.8)',
                    'rgba(245, 158, 11, 0.8)'
                ],
                borderWidth: 0,
                hoverOffset: 10
            }]
        },
        options: {
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    backgroundColor: 'rgb(255,255,255)',
                    bodyColor: '#64748b',
                    borderColor: '#e2e8f0',
                    borderWidth: 1,
                    padding: 12,
                    displayColors: true,
                    caretPadding: 10,
                    callbacks: {
                        label: function(context) {
                            return context.label + ': ' + context.raw;
                        }
                    }
                }
            },
            cutout: '70%'
        }
    });
</script>

<jsp:include page="footer.jsp"></jsp:include>

</body>
</html>