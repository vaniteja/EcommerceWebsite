<%@page import="com.example.model.Category"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.ProductDAO"%>
<%@page import="com.example.model.Product"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<jsp:include page="headers.jsp" />
<!-- Custom CSS -->
<jsp:include page="Styles.jsp" />
<style>
/* Hero Carousel - New Design */
.hero-carousel {
    margin-top: 20px;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    position: relative;
    background: linear-gradient(135deg, #f5f7fa 0%, #e4e8eb 100%);
}

.carousel-container {
    display: flex;
    height: 500px;
    position: relative;
}

.carousel-image {
    flex: 1;
    overflow: hidden;
    position: relative;
}

.carousel-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.8s cubic-bezier(0.25, 0.45, 0.45, 0.95);
}

.carousel-caption-side {
    flex: 0 0 40%;
    background: rgba(255, 255, 255, 0.9);
    padding: 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    position: relative;
    z-index: 2;
    box-shadow: -5px 0 15px rgba(0, 0, 0, 0.05);
}

.carousel-caption-side h5 {
    font-size: 2.5rem;
    font-weight: 700;
    margin-bottom: 20px;
    color: #2c3e50;
    line-height: 1.2;
    position: relative;
    animation: fadeInUp 0.8s ease;
}

.carousel-caption-side p {
    font-size: 1.2rem;
    margin-bottom: 30px;
    color: #7f8c8d;
    animation: fadeInUp 1s ease;
}

.carousel-caption-side .btn {
    align-self: flex-start;
    padding: 12px 30px;
    font-weight: 600;
    font-size: 1rem;
    border-radius: 50px;
    transition: all 0.4s ease;
    animation: fadeInUp 1.2s ease;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.carousel-indicators {
    position: absolute;
    bottom: 20px;
    left: 50%;
    transform: translateX(-50%);
    z-index: 10;
}

.carousel-indicators button {
    width: 12px;
    height: 12px;
    border-radius: 50%;
    margin: 0 5px;
    border: none;
    background-color: rgba(255, 255, 255, 0.5);
    transition: all 0.3s ease;
}

.carousel-indicators button.active {
    background-color: var(--primary-color);
    transform: scale(1.3);
}

.carousel-control-prev, .carousel-control-next {
    width: 60px;
    height: 60px;
    background-color: rgba(255, 255, 255, 0.8);
    border-radius: 50%;
    top: 50%;
    transform: translateY(-50%);
    opacity: 0;
    transition: all 0.3s ease;
    color: var(--dark-color);
    font-size: 1.5rem;
    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
}

.hero-carousel:hover .carousel-control-prev,
.hero-carousel:hover .carousel-control-next {
    opacity: 1;
}

.carousel-control-prev {
    left: 20px;
}

.carousel-control-next {
    right: 20px;
}

/* Flash Effects */
@keyframes flash {
    0%, 50%, 100% { opacity: 1; }
    25%, 75% { opacity: 0.5; }
}

.flash-effect {
    animation: flash 2s infinite;
}

@keyframes pulse {
    0% { transform: scale(1); }
    50% { transform: scale(1.05); }
    100% { transform: scale(1); }
}

.pulse-effect {
    animation: pulse 2s infinite;
}

@keyframes float {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-10px); }
}

.float-effect {
    animation: float 3s ease-in-out infinite;
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Glow Effect */
.glow-effect {
    position: relative;
}

.glow-effect::after {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: radial-gradient(circle at center, rgba(255,255,255,0.8) 0%, transparent 70%);
    opacity: 0;
    transition: opacity 0.5s ease;
}

.glow-effect:hover::after {
    opacity: 0.6;
}

/* Categories Section */
.section-title {
    position: relative;
    margin-bottom: 40px;
    text-align: center;
}

.section-title h2 {
    font-weight: 700;
    color: var(--dark-color);
    display: inline-block;
    padding-bottom: 10px;
}

.section-title h2::after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 50%;
    transform: translateX(-50%);
    width: 80px;
    height: 3px;
    background: var(--primary-color);
}

.category-card {
    border: none;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
    transition: all 0.3s ease;
    margin-bottom: 20px;
    position: relative;
}

.category-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
}

.category-img {
    height: 200px;
    overflow: hidden;
}

.category-img img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.5s ease;
}

.category-card:hover .category-img img {
    transform: scale(1.1);
}

.category-body {
    padding: 20px;
    text-align: center;
}

.category-body h5 {
    font-weight: 600;
    margin-bottom: 10px;
}

.category-body p {
    color: #777;
    font-size: 0.9rem;
}

/* Products Section */
.product-card {
    border: none;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
    transition: all 0.3s ease;
    margin-bottom: 30px;
}

.product-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
}

.product-img {
    height: 200px;
    overflow: hidden;
    position: relative;
}

.product-img img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.5s ease;
}

.product-card:hover .product-img img {
    transform: scale(1.1);
}

.product-badge {
    position: absolute;
    top: 10px;
    right: 10px;
    background-color: var(--accent-color);
    color: white;
    padding: 5px 10px;
    border-radius: 5px;
    font-size: 0.8rem;
    font-weight: 500;
}

.product-body {
    padding: 20px;
}

.product-title {
    font-weight: 600;
    margin-bottom: 10px;
    height: 50px;
    overflow: hidden;
}

.product-price {
    font-weight: 700;
    color: var(--primary-color);
    font-size: 1.2rem;
    margin-bottom: 15px;
}

.product-price del {
    color: #777;
    font-size: 0.9rem;
    margin-left: 5px;
}

.product-rating {
    color: #ffc107;
    margin-bottom: 15px;
}

.btn-add-to-cart {
    background-color: var(--primary-color);
    color: white;
    border: none;
    padding: 8px 15px;
    border-radius: 5px;
    font-weight: 500;
    width: 100%;
    transition: all 0.3s ease;
}

.btn-add-to-cart:hover {
    background-color: var(--dark-color);
    transform: translateY(-2px);
}

/* Responsive Adjustments */
@media (max-width: 1200px) {
    .carousel-caption-side {
        flex: 0 0 45%;
    }
}

@media (max-width: 992px) {
    .carousel-container {
        height: 400px;
    }
    .carousel-caption-side h5 {
        font-size: 2rem;
    }
    .carousel-caption-side p {
        font-size: 1rem;
    }
}

@media (max-width: 768px) {
    .carousel-container {
        flex-direction: column;
        height: auto;
    }
    .carousel-image {
        order: 1;
        height: 300px;
    }
    .carousel-caption-side {
        order: 2;
        flex: 1;
        padding: 25px;
    }
    .carousel-caption-side h5 {
        font-size: 1.8rem;
    }
    .carousel-control-prev, .carousel-control-next {
        width: 50px;
        height: 50px;
    }
}

@media (max-width: 576px) {
    .carousel-image {
        height: 250px;
    }
    .carousel-caption-side h5 {
        font-size: 1.5rem;
    }
    .carousel-caption-side .btn {
        padding: 10px 20px;
    }
}
@keyframes fadeSlide {
    0% {
        opacity: 0;
        transform: translateX(20px);   /* slide in from right */
    }
    10% {
        opacity: 1;
        transform: translateX(0);
    }
    90% {
        opacity: 1;
        transform: translateX(0);
    }
    100% {
        opacity: 0;
        transform: translateX(20px);   /* fade out to right */
    }
}


/* Remove fixed positioning from .alert */
.alert {
    animation: fadeSlide 3s ease forwards;
}

.custom-alert {
    position: fixed;
    top: 20px;
    right: 20px;   /* ✅ stays at right corner */
    z-index: 11000;
    width: auto;
    max-width: 350px;
    animation: fadeSlide 10s ease forwards;
}


</style>
</head>
<body>

<!-- Navbar -->
<jsp:include page="Menu.jsp" />

<%
//JDBC code to show employee records
ProductDAO dao = new ProductDAO();
ArrayList<Product> pList = dao.getAllProducts();
%>

<%
 String res = request.getParameter("res");
    if (res != null && res.equals("7")) {
%>
    <div class="alert alert-success alert-dismissible fade show custom-alert" role="alert">
    <strong>✅ Payment Successful! </strong> Thank you for shopping with us.
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
</div>
    
<% } %>



<!-- Hero Carousel -->
<div class="container mt-4">
    <div id="heroCarousel" class="carousel slide hero-carousel" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
        </div>
        
        <div class="carousel-inner">
            <!-- Slide 1 -->
            <div class="carousel-item active">
                <div class="carousel-container">
                    <div class="carousel-image glow-effect">
                        <img src="../images/index1.jpg" class="d-block w-100 float-effect" alt="Fashion Sale">
                    </div>
                    <div class="carousel-caption-side">
                        <h5 class="flash-effect">Latest Trends 2025</h5>
                        <p>Discover our new arrivals lineup with up to 50% off on selected items. Limited time offer!</p>
                        <a href="#" class="btn btn-warning pulse-effect">Shop Now</a>
                    </div>
                </div>
            </div>
            
            <!-- Slide 2 -->
            <div class="carousel-item">
                <div class="carousel-container">
                    <div class="carousel-image glow-effect">
                        <img src="../images/fur4.jpg" class="d-block w-100 float-effect" alt="Electronics">
                    </div>
                    <div class="carousel-caption-side">
                        <h5 class="flash-effect">Furniture</h5>
                        <p>Furniture adds comfort, style, and functionality to every living space.</p>
                        <a href="#" class="btn btn-primary pulse-effect">Explore Furniture</a>
                    </div>
                </div>
            </div>
            
            <!-- Slide 3 -->
            <div class="carousel-item">
                <div class="carousel-container">
                    <div class="carousel-image glow-effect">
                        <img src="../images/home5.jpg" class="d-block w-100 float-effect" alt="Home Decor">
                    </div>
                    <div class="carousel-caption-side">
                        <h5 class="flash-effect">Home Decor</h5>
                        <p>Transform your living space with our premium home decor collection. New arrivals every week!</p>
                        <a href="#" class="btn btn-success pulse-effect">View Collection</a>
                    </div>
                </div>
            </div>
        </div>
        
        <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>
</div>

<!-- Categories Section -->
<section class="py-5">
    <div class="container">
        <div class="section-title">
            <h2>Shop by Category</h2>
        </div>

        <!-- CATEGORY SECTION -->
        <div class="row">
            <%
            CategoryDAO cdao = new CategoryDAO();
            ArrayList<Category> categories = cdao.getAllCategories();
            for (Category cat : categories) {
            %>
            <div class="col-md-3">
                <div class="category-card">
                    <div class="category-img">
                        <img src="/uploads/<%=cat.getCategorypic()%>" alt="CategoryImage">
                    </div>
                    <div class="category-body">
                        <h5><%=cat.getCategoryName()%></h5>
                        <a href="/EcommerceWebsite/view/home/Products.jsp?categoryName=<%=cat.getCategoryName()%>" class="btn btn-sm btn-outline-primary">Explore</a>
                    </div>
                </div>
            </div>
            <%
            }
            %>
        </div>
    </div>
</section>

<!-- Featured Products -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="section-title">
            <h2>Featured Products</h2>
        </div>

        <div class="row">
            <div class="col-md-3">
                <div class="product-card">
                    <div class="product-img">
                        <img src="../images/baby5.webp" alt="Product"> 
                        <span class="product-badge">Sale</span>
                    </div>
                    <div class="product-body">
                        <h5 class="product-title"> Baby Products </h5>
                        <div class="product-rating">
                            <i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
                                class="fas fa-star"></i> <i class="fas fa-star"></i> <i
                                class="fas fa-star-half-alt"></i> <span class="ms-1">(24)</span>
                        </div>
                        <div class="product-price">
                            $24.99
                            <del>$34.99</del>
                        </div>
                        <button class="btn btn-add-to-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="product-card">
                    <div class="product-img">
                        <img src="../images/jew6.jpg" alt="Product"> 
                        <span class="product-badge">New</span>
                    </div>
                    <div class="product-body">
                        <h5 class="product-title">Jewellery</h5>
                        <div class="product-rating">
                            <i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
                                class="fas fa-star"></i> <i class="fas fa-star"></i> <i
                                class="far fa-star"></i> <span class="ms-1">(56)</span>
                        </div>
                        <div class="product-price">$899.99</div>
                        <button class="btn btn-add-to-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="product-card">
                    <div class="product-img">
                        <img src="../images/book5.jpg" alt="Product">
                    </div>
                    <div class="product-body">
                        <h5 class="product-title">Books</h5>
                        <div class="product-rating">
                            <i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
                                class="fas fa-star"></i> <i class="fas fa-star"></i> <i
                                class="fas fa-star"></i> <span class="ms-1">(112)</span>
                        </div>
                        <div class="product-price">
                            $129.99
                            <del>$149.99</del>
                        </div>
                        <button class="btn btn-add-to-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="product-card">
                    <div class="product-img">
                        <img src="../images/g5.jpg" alt="Product"> 
                        <span class="product-badge">Popular</span>
                    </div>
                    <div class="product-body">
                        <h5 class="product-title">DriFruits</h5>
                        <div class="product-rating">
                            <i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
                                class="fas fa-star"></i> <i class="fas fa-star"></i> <i
                                class="fas fa-star-half-alt"></i> <span class="ms-1">(43)</span>
                        </div>
                        <div class="product-price">$249.99</div>
                        <button class="btn btn-add-to-cart">Add to Cart</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center mt-4">
            <a href="#" class="btn btn-primary">View All Products</a>
        </div>
    </div>
</section>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

<!-- Custom JavaScript -->
<script>
    // Navbar scroll effect
    window.addEventListener('scroll', function() {
        const navbar = document.querySelector('.navbar');
        if (window.scrollY > 50) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
    });

    // Initialize tooltips
    var tooltipTriggerList = [].slice.call(document
            .querySelectorAll('[data-bs-toggle="tooltip"]'))
    var tooltipList = tooltipTriggerList.map(function(tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl)
    });

    // Add glow effect on carousel image hover
    document.querySelectorAll('.glow-effect').forEach(item => {
        item.addEventListener('mouseenter', function() {
            this.classList.add('glow-active');
        });
        item.addEventListener('mouseleave', function() {
            this.classList.remove('glow-active');
        });
    });
</script>
</body>
</html>