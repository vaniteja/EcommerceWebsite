<%@page import="com.example.model.Category"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.ProductDAO"%>
<%@page import="com.example.model.Product"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home</title>

    <!-- ✅ Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- ✅ Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

    <!-- ✅ Custom Styles -->
    <jsp:include page="Styles.jsp"/>

    <style>
        .hero-carousel {
            margin-top: 20px;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.1);
        }

        .carousel-item {
            height: 500px;
        }

        .carousel-item img {
            object-fit: cover;
            height: 100%;
            width: 100%;
        }

        .carousel-caption {
            background: rgba(0, 0, 0, 0.6);
            padding: 20px;
            border-radius: 10px;
            bottom: 80px !important;
            left: 10% !important;
            right: 10% !important;
            text-align: left;
        }

        .carousel-caption h5 {
            font-size: 2.5rem;
            font-weight: 700;
        }

        .carousel-caption p {
            font-size: 1.1rem;
        }

        .product-card {
            border: none;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
        }

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        .product-img {
            height: 200px;
            overflow: hidden;
        }

        .product-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .product-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background-color: #ff4081;
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 0.8rem;
        }

        .product-title {
            font-weight: 600;
            height: 50px;
            overflow: hidden;
        }

        .product-price {
            font-weight: 700;
            color: #007bff;
            font-size: 1.2rem;
        }

        .product-price del {
            color: #777;
            font-size: 0.9rem;
            margin-left: 5px;
        }

        .btn-add-to-cart {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            font-weight: 500;
            width: 100%;
        }

        .btn-add-to-cart:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<!-- ✅ Navbar -->
<jsp:include page="Menu.jsp"/>

<%
    ProductDAO dao = new ProductDAO();
    ArrayList<Product> pList = dao.getAllProducts();
%>

<!-- ✅ Hero Carousel -->
<div class="container">
    <div id="heroCarousel" class="carousel slide hero-carousel" data-bs-ride="carousel">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
        </div>
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="../images/baby1.png" class="d-block w-100" alt="Fashion Sale">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Latest Home Decors</h5>
                    <p>Grab your favorites with up to 30% off!</p>
                    <a href="#" class="btn btn-primary">Shop Now</a>
                </div>
            </div>
            <div class="carousel-item">
                <img src="/uploads/ele2.avif" class="d-block w-100" alt="Books">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Books</h5>
                    <p>A world of stories is just a click away!</p>
                    <a href="#" class="btn btn-primary">Explore</a>
                </div>
            </div>
            <div class="carousel-item">
                <img src="/uploads/home.avif" class="d-block w-100" alt="Furniture">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Furniture</h5>
                    <p>Upgrade your space with our stylish furniture collection.</p>
                    <a href="#" class="btn btn-primary">View Collection</a>
                </div>
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>
</div>

<!-- ✅ Categories Section -->
<section class="py-5">
    <div class="container">
        <div class="section-title text-center mb-4">
            <h2>Shop by Category</h2>
        </div>
        <div class="row">
            <%
                CategoryDAO cdao = new CategoryDAO();
                ArrayList<Category> categories = cdao.getAllCategories();
                for (Category cat : categories) {
            %>
            <div class="col-md-3 mb-4">
                <div class="card shadow-sm">
                    <img src="/uploads/<%=cat.getCategorypic()%>" class="card-img-top" alt="Category">
                    <div class="card-body text-center">
                        <h5 class="card-title"><%=cat.getCategoryName()%></h5>
                        <a href="/EcommerceWebsite/view/admin/Products.jsp?categoryName=<%=cat.getCategoryName()%>" class="btn btn-sm btn-outline-primary">Explore</a>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
    </div>
</section>

<!-- ✅ Featured Products Section -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="section-title text-center mb-4">
            <h2>Featured Products</h2>
        </div>
        <div class="row">
            <%
                int count = 0;
                for (Product p : pList) {
                    if (count == 4) break;
            %>
            <div class="col-md-3 mb-4">
                <div class="product-card">
                    <div class="product-img position-relative">
                        <img src="/uploads/<%=p.getProductImage1()%>" alt="Product">
                        <span class="product-badge">New</span>
                    </div>
                    <div class="p-3">
                        <h5 class="product-title"><%=p.getProductName()%></h5>
                        <div class="text-warning mb-2">
                            <i class="fas fa-star"></i> <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i> <i class="fas fa-star-half-alt"></i>
                            <i class="far fa-star"></i> <span class="ms-1">(12)</span>
                        </div>
                        <div class="product-price">
                            $<%=p.getCost()%>
                            <% if (p.getCost() > 0) { %>
                                <del>$<%=p.getCost()%></del>
                            <% } %>
                        </div>
                        <button class="btn btn-add-to-cart">Add to Cart</button>
                    </div>
                </div>
            </div>
            <%
                    count++;
                }
            %>
        </div>

        <div class="text-center mt-4">
            <a href="/EcommerceWebsite/view/admin/Products.jsp" class="btn btn-primary">View All Products</a>
        </div>
    </div>
</section>

<!-- ✅ Footer -->
<jsp:include page="footer.jsp"/>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
