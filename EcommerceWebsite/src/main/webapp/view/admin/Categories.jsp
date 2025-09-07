<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="headers.jsp"/>
    <jsp:include page="Styles.jsp"/>
    <style>
      
        .card-category {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .card-category:hover {
            transform: scale(1.03);
            box-shadow: 0 0.75rem 1.5rem rgba(0, 0, 0, 0.15);
        }
        .card-img-top {
            height: 200px;
            object-fit: cover;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Shop<span>Ease</span></a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
            <li class="nav-item">
                    <a class="nav-link" href="AdminDashboard.jsp">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="addProduct.jsp">Add Products</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="viewProducts.jsp">View Products</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Categories Section -->
<div class="container py-5">
    <h2 class="mb-4 text-center">Explore Categories</h2>
    <div class="row g-4">

        <!-- Category 1: Electronics -->
        <div class="col-md-4">
            <div class="card card-category shadow-sm">
                <img src="/uploads/camera.avif" class="card-img-top" alt="Electronics">
                <div class="card-body">
                    <h5 class="card-title">Electronics</h5>
                    <p class="card-text">Explore a wide range of latest gadgets, smartphones, and smart devices.</p>
                    <a href="#" class="btn btn-primary">Shop Now</a>
                </div>
            </div>
        </div>

        <!-- Category 2: Fashion -->
        <div class="col-md-4">
            <div class="card card-category shadow-sm">
                <img src="/uploads/fashion.webp" class="card-img-top" alt="Fashion">
                <div class="card-body">
                    <h5 class="card-title">Fashion</h5>
                    <p class="card-text">Trendy outfits, shoes, and accessories for men, women, and kids.</p>
                    <a href="#" class="btn btn-primary">Shop Now</a>
                </div>
            </div>
        </div>

        <!-- Category 3: Home Appliances -->
        <div class="col-md-4">
            <div class="card card-category shadow-sm">
                <img src="/uploads/cook.avif" class="card-img-top" alt="Home Appliances">
                <div class="card-body">
                    <h5 class="card-title">Home Appliances</h5>
                    <p class="card-text">Upgrade your home with the latest appliances and smart kitchen tools.</p>
                    <a href="#" class="btn btn-primary">Shop Now</a>
                </div>
            </div>
        </div>

    </div>
</div>

<jsp:include page="footer.jsp"></jsp:include>
</body>
</html>
