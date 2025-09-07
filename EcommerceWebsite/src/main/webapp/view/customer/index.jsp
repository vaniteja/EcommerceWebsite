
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

/* Hero Carousel */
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
	margin-bottom: 15px;
}

.carousel-caption p {
	font-size: 1.1rem;
	margin-bottom: 20px;
}

.carousel-control-prev, .carousel-control-next {
	width: 50px;
	height: 50px;
	background-color: rgba(0, 0, 0, 0.3);
	border-radius: 50%;
	top: 50%;
	transform: translateY(-50%);
	opacity: 1;
	transition: all 0.3s ease;
}

.carousel-control-prev:hover, .carousel-control-next:hover {
	background-color: var(--primary-color);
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
@media ( max-width : 992px) {
	.carousel-item {
		height: 400px;
	}
	.carousel-caption h5 {
		font-size: 2rem;
	}
}

@media ( max-width : 768px) {
	.carousel-item {
		height: 350px;
	}
	.carousel-caption {
		bottom: 50px !important;
	}
	.carousel-caption h5 {
		font-size: 1.5rem;
	}
	.carousel-caption p {
		font-size: 0.9rem;
	}
	.search-box {
		margin-top: 15px;
		width: 100%;
	}
}

@media ( max-width : 576px) {
	.carousel-item {
		height: 250px;
	}
	.carousel-caption {
		bottom: 20px !important;
		left: 5% !important;
		right: 5% !important;
		padding: 10px;
	}
	.carousel-caption h5 {
		font-size: 1.2rem;
		margin-bottom: 5px;
	}
	.carousel-caption p {
		font-size: 0.8rem;
		margin-bottom: 10px;
	}
	.carousel-caption .btn {
		padding: 5px 10px;
		font-size: 0.8rem;
	}
}
</style>
</head>
<body>

	<!-- Navbar -->
	<jsp:include page="Menu.jsp" />

	<%
	ProductDAO dao = new ProductDAO();
	ArrayList<Product> pList = dao.getAllProducts();
	%>

	<!-- Hero Carousel -->
	<div class="container">
		<div id="heroCarousel" class="carousel slide hero-carousel"
			data-bs-ride="carousel" data-bs-interval="3000">
			<div class="carousel-indicators">
				<button type="button" data-bs-target="#heroCarousel"
					data-bs-slide-to="0" class="active"></button>
				<button type="button" data-bs-target="#heroCarousel"
					data-bs-slide-to="1"></button>
				<button type="button" data-bs-target="#heroCarousel"
					data-bs-slide-to="2"></button>
			</div>
			<div class="carousel-inner">
				<div class="carousel-item ">
					<img src="/uploads/cloth.avif" class="d-block w-100"
						alt="Fashion Sale">
					<div class="carousel-caption d-none d-md-block">
						<h5>Summer Collection 2023</h5>
						<p>Up to 50% off on selected items</p>
						<a href="#" class="btn btn-primary">Shop Now</a>
					</div>
				</div>
				<div class="carousel-item">
					<img src="/uploads/ele2.avif" class="d-block w-100"
						alt="Electronics">
					<div class="carousel-caption d-none d-md-block">
						<h5>New Tech Gadgets</h5>
						<p>Discover the latest in technology</p>
						<a href="#" class="btn btn-primary">Explore</a>
					</div>
				</div>
				<div class="carousel-item">
					<img src="/uploads/home.avif" class="d-block w-100"
						alt="Home Decor">
					<div class="carousel-caption d-none d-md-block">
						<h5>Home & Living</h5>
						<p>Refresh your space with our new collection</p>
						<a href="#" class="btn btn-primary">View Collection</a>
					</div>
				</div>
			</div>
			<button class="carousel-control-prev" type="button"
				data-bs-target="#heroCarousel" data-bs-slide="prev">
				<span class="carousel-control-prev-icon" aria-hidden="true"></span>
				<span class="visually-hidden">Previous</span>
			</button>
			<button class="carousel-control-next" type="button"
				data-bs-target="#heroCarousel" data-bs-slide="next">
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
							<a
								href="/EcommerceWebsite/view/admin/Products.jsp?categoryName=<%=cat.getCategoryName()%>"
								class="btn btn-sm btn-outline-primary">Explore</a>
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
				<!-- Product 1 -->
				<div class="col-md-3">
					<div class="product-card">
						<div class="product-img">
							<img src="/uploads/tshirt.avif" alt="Product"> <span
								class="product-badge">Sale</span>
						</div>
						<div class="product-body">
							<h5 class="product-title">Premium Cotton T-Shirt</h5>
							<div class="product-rating">
								<i class="fas fa-star"></i><i class="fas fa-star"></i><i
									class="fas fa-star"></i> <i class="fas fa-star"></i><i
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
				<!-- More Products (Mobile, Headphones, Watch) -->
				<!-- Copy/Paste your existing product cards here -->
			</div>
			<div class="text-center mt-4">
				<a href="#" class="btn btn-primary">View All Products</a>
			</div>
		</div>
	</section>

	<!-- Footer -->
	<jsp:include page="footer.jsp" />

	<!-- Bootstrap 5 JS bundle (if not already in headers.jsp) -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

	<!-- Custom JavaScript -->
	<script>
		window.addEventListener('scroll', function() {
			const navbar = document.querySelector('.navbar');
			navbar.classList.toggle('scrolled', window.scrollY > 50);
		});

		// Optional: Force carousel restart in case something stops it
		document.addEventListener('DOMContentLoaded', function() {
			var carousel = document.querySelector('#heroCarousel');
			if (carousel) {
				var bsCarousel = new bootstrap.Carousel(carousel, {
					interval : 3000,
					ride : 'carousel'
				});
			}
		});
	</script>
</body>
</html>


