<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <jsp:include page="headers.jsp"/>
    <jsp:include page="Styles.jsp"/>
    <style>
        :root {
            --primary-color: #ff6b6b;
            --secondary-color: #4ecdc4;
            --dark-color: #292f36;
            --light-color: #f7fff7;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
        }
        
        .category-header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            padding: 3rem 0;
            margin-bottom: 2rem;
            border-radius: 0 0 20px 20px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }
        
        card {
            width: 250px;
            border: 1px solid #ccc;
            border-radius: 8px;
            padding: 10px;
            box-shadow: 2px 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        .card img { width: 100%; height: auto; border-radius: 4px; }
        .card h3 { font-size: 16px; margin: 10px 0; }
        .card p { color: green; font-weight: bold; }
        .card a { display: inline-block; margin-top: 10px; color: white; background-color: #f08804; padding: 5px 10px; text-decoration: none; border-radius: 4px; }
        .brand-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
        }
        
        .brand-img {
            height: 200px;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .brand-card:hover .brand-img {
            transform: scale(1.05);
        }
        
        .brand-title {
            font-weight: 700;
            color: var(--dark-color);
        }
        
        .brand-description {
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        .discount-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background-color: var(--primary-color);
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            font-weight: bold;
            font-size: 0.8rem;
        }
        
        .view-btn {
            background-color: var(--dark-color);
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 50px;
            transition: all 0.3s;
        }
        
        .view-btn:hover {
            background-color: var(--primary-color);
            transform: translateY(-2px);
        }
        
        .navbar-brand {
            font-weight: 800;
            color: var(--primary-color) !important;
        }
    </style>
</head>
<body>
    <jsp:include page="Menu.jsp"/>

    <header class="category-header text-center">
        <div class="container">
            <h1 class="display-4 fw-bold">Clothing Collection</h1>
            <p class="lead">Discover the latest trends from top fashion brands</p>
        </div>
    </header>

    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <div class="brand-card card">
                    <span class="discount-badge">30% OFF</span>
                    <img src="/uploads/menfashion.avif" class="brand-img card-img-top" alt="Brand 1">
                    <div class="card-body">
                        <h5 class="brand-title card-title">Urban Threads</h5>
                        <p class="brand-description card-text">Casual and comfortable streetwear for everyday style.</p>
                        <a href="#" class="btn view-btn">View Collection</a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="brand-card card">
                    <img src="/uploads/traditional.webp" class="brand-img card-img-top" alt="Brand 2">
                    <div class="card-body">
                        <h5 class="brand-title card-title">Elegance Couture</h5>
                        <p class="brand-description card-text">Premium formal wear for special occasions.</p>
                        <a href="#" class="btn view-btn">View Collection</a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="brand-card card">
                    <span class="discount-badge">15% OFF</span>
                    <img src="https://source.unsplash.com/random/300x200?fashion,kids" class="brand-img card-img-top" alt="Brand 3">
                    <div class="card-body">
                        <h5 class="brand-title card-title">Active Lifestyle</h5>
                        <p class="brand-description card-text">Performance sportswear for your active life.</p>
                        <a href="#" class="btn view-btn">View Collection</a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="brand-card card">
                    <img src="https://source.unsplash.com/random/300x200?fashion,summer" class="brand-img card-img-top" alt="Brand 4">
                    <div class="card-body">
                        <h5 class="brand-title card-title">Beach Vibes</h5>
                        <p class="brand-description card-text">Summer essentials for your beach getaway.</p>
                        <a href="#" class="btn view-btn">View Collection</a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="brand-card card">
                    <span class="discount-badge">25% OFF</span>
                    <img src="https://source.unsplash.com/random/300x200?fashion,winter" class="brand-img card-img-top" alt="Brand 5">
                    <div class="card-body">
                        <h5 class="brand-title card-title">Winter Comfort</h5>
                        <p class="brand-description card-text">Cozy winter wear to keep you warm in style.</p>
                        <a href="#" class="btn view-btn">View Collection</a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="brand-card card">
                    <img src="https://source.unsplash.com/random/300x200?fashion,denim" class="brand-img card-img-top" alt="Brand 6">
                    <div class="card-body">
                        <h5 class="brand-title card-title">Denim Culture</h5>
                        <p class="brand-description card-text">Classic and modern denim for every occasion.</p>
                        <a href="#" class="btn view-btn">View Collection</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp"/>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>