<style>
/* Navbar Styles */
.navbar {
    background: linear-gradient(135deg, #2c3e50 0%, #1a1a2e 100%) !important;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
    padding: 0.8rem 1rem;
    transition: all 0.3s ease;
}

.navbar-brand {
    font-weight: 700;
    font-size: 1.5rem;
    letter-spacing: 0.5px;
    color: #fff !important;
    display: flex;
    align-items: center;
}

.navbar-brand span {
    color: #4ecca3;
    margin-left: 5px;
}

.navbar-toggler {
    border: none;
    padding: 0.5rem;
}

.navbar-toggler:focus {
    box-shadow: none;
}

.navbar-toggler-icon {
    background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255, 255, 255, 0.8%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
}

.nav-link {
    color: rgba(255, 255, 255, 0.85) !important;
    font-weight: 500;
    padding: 0.5rem 1rem !important;
    margin: 0 0.2rem;
    border-radius: 6px;
    transition: all 0.3s ease;
    position: relative;
}

.nav-link:hover, .nav-link:focus {
    color: #fff !important;
    background: rgba(255, 255, 255, 0.1);
}

.nav-link.active {
    color: #fff !important;
    background: rgba(255, 255, 255, 0.15);
}

.dropdown-menu {
    background-color: #2c3e50;
    border: none;
    border-radius: 8px;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
    padding: 0.5rem 0;
    margin-top: 0.5rem;
}

.dropdown-item {
    color: rgba(255, 255, 255, 0.8);
    padding: 0.5rem 1.5rem;
    transition: all 0.2s ease;
}

.dropdown-item:hover, .dropdown-item:focus {
    background-color: rgba(255, 255, 255, 0.1);
    color: #4ecca3;
}

.dropdown-divider {
    border-color: rgba(255, 255, 255, 0.1);
}

/* Logout Button */
.btn-logout {
    background: rgba(255, 255, 255, 0.1);
    color: rgba(255, 255, 255, 0.9) !important;
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 6px;
    padding: 0.5rem 1rem;
    font-weight: 500;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 8px;
}

.btn-logout:hover {
    background: rgba(255, 255, 255, 0.2);
    color: #fff !important;
    transform: translateY(-1px);
}

/* Dropdown Arrows */
.navbar .dropdown-toggle::after {
    display: inline-block;
    margin-left: 0.5em;
    vertical-align: 0.15em;
    content: "";
    border-top: 0.4em solid;
    border-right: 0.4em solid transparent;
    border-bottom: 0;
    border-left: 0.4em solid transparent;
    transition: transform 0.3s ease;
}

.navbar .dropdown-toggle.show::after {
    transform: rotate(-180deg);
}

/* Hover Effects */
.nav-item.dropdown:hover .dropdown-menu {
    display: block;
}

/* Responsive Adjustments */
@media (max-width: 991.98px) {
    .navbar-collapse {
        background: linear-gradient(135deg, #2c3e50 0%, #1a1a2e 100%);
        padding: 1rem;
        border-radius: 0 0 10px 10px;
        margin-top: 0.5rem;
    }
    
    .nav-link {
        margin: 0.2rem 0;
    }
    
    .dropdown-menu {
        box-shadow: none;
        background-color: rgba(0, 0, 0, 0.2);
        margin-left: 1rem;
    }
}

/* Animation */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-10px); }
    to { opacity: 1; transform: translateY(0); }
}

.dropdown-menu {
    animation: fadeIn 0.3s ease-out;
}
</style>

<!-- Navbar HTML (same as original, just with updated classes for logout button) -->
<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="AdminDashboard.jsp">Admin<span>Dashboard</span></a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarContent" aria-controls="navbarContent"
                aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <!-- Categories Combo Box -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" id="categoriesDropdown" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fas fa-tags me-1"></i>Categories
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="AddCategory.jsp"><i class="fas fa-plus-circle me-2"></i>Add Category</a></li>
                        <li><a class="dropdown-item" href="ViewCategory.jsp"><i class="fas fa-list me-2"></i>View Categories</a></li>
                    </ul>
                </li>

                <!-- Products Combo Box -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" id="productsDropdown" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fas fa-box-open me-1"></i>Products
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="AddProducts.jsp"><i class="fas fa-plus-circle me-2"></i>Add Product</a></li>
                        <li><a class="dropdown-item" href="ViewProducts.jsp"><i class="fas fa-list me-2"></i>View Products</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" id="employeesDropdown" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fas fa-users me-1"></i>Employees
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="AddEmployee.jsp"><i class="fas fa-user-plus me-2"></i>Add Employee</a></li>
                        <li><a class="dropdown-item" href="ViewEmployees.jsp"><i class="fas fa-users-cog me-2"></i>View Employees</a></li>
                    </ul>
                </li>
            </ul>
            
            <!-- Logout Button - Far right -->
            <div class="d-flex">
                <a href="/EcommerceWebsite/AdminLogout" class="btn btn-logout"
                   onclick="return confirm('Are you sure you want to logout?')">
                   <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </div>
</nav>