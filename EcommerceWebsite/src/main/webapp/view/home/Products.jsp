<%@page import="com.example.model.Customer"%>
<%@page import="com.example.model.Product"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.ProductDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="headers.jsp" />
<jsp:include page="Styles.jsp" />
<style>
/* Modern CSS Variables */
:root {
    --primary-color: #667eea;
    --primary-dark: #4c63d2;
    --secondary-color: #764ba2;
    --accent-color: #f093fb;
    --success-color: #00d4aa;
    --warning-color: #ff9500;
    --danger-color: #ff4757;
    --dark-color: #2f3542;
    --light-color: #f1f2f6;
    --white: #ffffff;
    --gray-100: #f8f9fa;
    --gray-200: #e9ecef;
    --gray-300: #dee2e6;
    --gray-700: #495057;
    --gray-800: #343a40;
    --shadow-sm: 0 2px 4px rgba(0,0,0,0.05);
    --shadow-md: 0 4px 6px rgba(0,0,0,0.07);
    --shadow-lg: 0 10px 15px rgba(0,0,0,0.1);
    --shadow-xl: 0 20px 25px rgba(0,0,0,0.15);
    --border-radius: 12px;
    --border-radius-lg: 16px;
    --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

/* Global Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
    line-height: 1.6;
    color: var(--gray-800);
}

/* Container Enhancements */
.container {
    max-width: 1400px;
    margin: 0 auto;
    padding: 0 20px;
}

/* Enhanced Sidebar */
.sidebar {
    background: var(--white);
    border-radius: var(--border-radius-lg);
    box-shadow: var(--shadow-xl);
    padding: 30px;
    margin-bottom: 30px;
    position: sticky;
    top: 100px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.sidebar h3 {
    color: var(--dark-color);
    font-size: 1.4rem;
    font-weight: 700;
    margin-bottom: 20px;
    padding-bottom: 15px;
    border-bottom: 2px solid var(--primary-color);
    position: relative;
}

.sidebar h3::after {
    content: '';
    position: absolute;
    bottom: -2px;
    left: 0;
    width: 50px;
    height: 2px;
    background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
}

.sidebar .nav-link {
    color: var(--gray-700);
    padding: 12px 16px;
    font-size: 0.95rem;
    border-radius: var(--border-radius);
    transition: var(--transition);
    margin-bottom: 8px;
    display: flex;
    align-items: center;
    text-decoration: none;
    position: relative;
    overflow: hidden;
}

.sidebar .nav-link::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
    opacity: 0.1;
    transition: var(--transition);
    z-index: -1;
}

.sidebar .nav-link:hover::before {
    left: 0;
}

.sidebar .nav-link:hover {
    color: var(--primary-color);
    transform: translateX(8px);
    box-shadow: var(--shadow-md);
}

.sidebar .nav-link.active {
    color: var(--white);
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    font-weight: 600;
    box-shadow: var(--shadow-lg);
}

/* Filter Section */
.filter-section {
    margin-top: 30px;
    padding-top: 25px;
    border-top: 1px solid var(--gray-200);
}

.form-range {
    accent-color: var(--primary-color);
}

.form-check-input:checked {
    background-color: var(--primary-color);
    border-color: var(--primary-color);
}

/* Enhanced Product Cards */
.product-card {
    background: var(--white);
    border-radius: var(--border-radius-lg);
    box-shadow: var(--shadow-xl);
    padding: 40px;
    margin-bottom: 40px;
    position: relative;
    overflow: hidden;
    transition: var(--transition);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.product-card::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 4px;
    background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
}

.product-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 25px 50px rgba(0,0,0,0.2);
}

.product-title {
    font-size: 2.2rem;
    font-weight: 800;
    margin-bottom: 20px;
    color: var(--dark-color);
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

/* Enhanced Carousel */
.carousel {
    border-radius: var(--border-radius-lg);
    overflow: hidden;
    margin-bottom: 30px;
    box-shadow: var(--shadow-lg);
    position: relative;
}

.carousel-item img {
    height: 450px;
    object-fit: contain;
    background: linear-gradient(135deg, #f8f9fa, #e9ecef);
    transition: var(--transition);
}

.carousel-item:hover img {
    transform: scale(1.05);
}

.carousel-indicators {
    bottom: 20px;
}

.carousel-indicators button {
    width: 12px;
    height: 12px;
    border-radius: 50%;
    margin: 0 6px;
    background-color: var(--primary-color);
    opacity: 0.5;
    transition: var(--transition);
}

.carousel-indicators button.active {
    opacity: 1;
    transform: scale(1.2);
}

.carousel-control-prev,
.carousel-control-next {
    width: 50px;
    height: 50px;
    background: rgba(255, 255, 255, 0.9);
    border-radius: 50%;
    top: 50%;
    transform: translateY(-50%);
    backdrop-filter: blur(10px);
    transition: var(--transition);
}

.carousel-control-prev {
    left: 20px;
}

.carousel-control-next {
    right: 20px;
}

.carousel-control-prev:hover,
.carousel-control-next:hover {
    background: var(--primary-color);
    color: var(--white);
}

/* Price Section Enhancement */
.price-section {
    background: linear-gradient(135deg, rgba(102, 126, 234, 0.1), rgba(240, 147, 251, 0.1));
    padding: 25px;
    border-radius: var(--border-radius);
    margin: 25px 0;
    border: 1px solid rgba(102, 126, 234, 0.2);
}

.price {
    font-size: 2rem;
    font-weight: 800;
    color: var(--primary-color);
    text-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.original-price {
    text-decoration: line-through;
    color: var(--gray-700);
    font-size: 1.3rem;
    margin-left: 15px;
    opacity: 0.7;
}

.discount-badge {
    background: linear-gradient(135deg, var(--danger-color), #ff6b7a);
    color: var(--white);
    padding: 8px 16px;
    border-radius: 25px;
    font-size: 0.9rem;
    font-weight: 600;
    margin-left: 15px;
    box-shadow: var(--shadow-md);
    animation: pulse 2s infinite;
}

@keyframes pulse {
    0%, 100% { transform: scale(1); }
    50% { transform: scale(1.05); }
}

/* Rating Enhancement */
.rating {
    color: #ffc107;
    margin: 20px 0;
    font-size: 1.1rem;
}

.rating i {
    margin-right: 3px;
    filter: drop-shadow(0 2px 4px rgba(255, 193, 7, 0.3));
}

/* Product Description */
.product-description {
    color: var(--gray-700);
    line-height: 1.8;
    margin: 25px 0;
    font-size: 1.1rem;
    padding: 20px;
    background: rgba(102, 126, 234, 0.05);
    border-radius: var(--border-radius);
    border-left: 4px solid var(--primary-color);
}

/* Enhanced Feature List */
.list-group-flush .list-group-item {
    border: none;
    padding: 15px 0;
    background: transparent;
    transition: var(--transition);
}

.list-group-flush .list-group-item:hover {
    padding-left: 15px;
    color: var(--primary-color);
}

.list-group-flush .list-group-item i {
    width: 20px;
    text-align: center;
}

/* Enhanced Buttons */
.btn-add-to-cart {
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    color: var(--white);
    padding: 15px 35px;
    font-weight: 600;
    font-size: 1.1rem;
    border: none;
    border-radius: 50px;
    transition: var(--transition);
    box-shadow: var(--shadow-lg);
    position: relative;
    overflow: hidden;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    gap: 10px;
}

.btn-add-to-cart::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
    transition: var(--transition);
}

.btn-add-to-cart:hover::before {
    left: 100%;
}

.btn-add-to-cart:hover {
    transform: translateY(-3px);
    box-shadow: 0 15px 30px rgba(102, 126, 234, 0.4);
    color: var(--white);
}

.quantity-selector {
    width: 140px;
    margin-right: 20px;
    border: 2px solid var(--gray-300);
    border-radius: var(--border-radius);
    padding: 12px;
    transition: var(--transition);
}

.quantity-selector:focus {
    border-color: var(--primary-color);
    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

/* Enhanced Form Elements */
.form-check {
    margin-bottom: 15px;
    padding: 15px;
    background: rgba(102, 126, 234, 0.05);
    border-radius: var(--border-radius);
    transition: var(--transition);
}

.form-check:hover {
    background: rgba(102, 126, 234, 0.1);
}

.form-check-label {
    font-weight: 500;
    margin-left: 10px;
}

/* Alert Enhancement */
.alert {
    border: none;
    border-radius: var(--border-radius);
    padding: 20px;
    font-weight: 500;
    box-shadow: var(--shadow-lg);
    backdrop-filter: blur(10px);
}

.alert-success {
    background: linear-gradient(135deg, rgba(0, 212, 170, 0.1), rgba(0, 212, 170, 0.2));
    color: var(--success-color);
    border-left: 4px solid var(--success-color);
}

/* Reviews Section */
.review {
    padding: 25px;
    background: rgba(102, 126, 234, 0.05);
    border-radius: var(--border-radius);
    margin-bottom: 20px;
    transition: var(--transition);
    border-left: 4px solid transparent;
}

.review:hover {
    border-left-color: var(--primary-color);
    transform: translateX(5px);
}

.review h5 {
    color: var(--dark-color);
    font-weight: 600;
    margin: 10px 0;
}

/* Modal Enhancements */
.modal-content {
    border: none;
    border-radius: var(--border-radius-lg);
    box-shadow: var(--shadow-xl);
    backdrop-filter: blur(10px);
}

.modal-header {
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    color: var(--white);
    border-radius: var(--border-radius-lg) var(--border-radius-lg) 0 0;
}

.modal-body {
    padding: 30px;
}

.btn-outline-primary {
    border: 2px solid var(--primary-color);
    color: var(--primary-color);
    padding: 12px 25px;
    border-radius: 50px;
    font-weight: 600;
    transition: var(--transition);
}

.btn-outline-primary:hover {
    background: var(--primary-color);
    color: var(--white);
    transform: translateY(-2px);
    box-shadow: var(--shadow-lg);
}

/* Responsive Design */
@media (max-width: 768px) {
    .container {
        padding: 0 15px;
    }
    
    .product-card {
        padding: 25px;
        margin-bottom: 25px;
    }
    
    .product-title {
        font-size: 1.8rem;
    }
    
    .price {
        font-size: 1.6rem;
    }
    
    .carousel-item img {
        height: 300px;
    }
    
    .sidebar {
        position: static;
        margin-bottom: 20px;
    }
}

/* Loading Animation */
.loading {
    opacity: 0;
    animation: fadeInUp 0.6s ease forwards;
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Scrollbar Styling */
::-webkit-scrollbar {
    width: 8px;
}

::-webkit-scrollbar-track {
    background: var(--gray-100);
}

::-webkit-scrollbar-thumb {
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    border-radius: 4px;
}

::-webkit-scrollbar-thumb:hover {
    background: var(--primary-dark);
}
</style>
</head>
<body>

<%
    Customer customer = (Customer) session.getAttribute("customer");
if (customer == null) {
    response.sendRedirect("/EcommerceWebsite/view/customer/CustomerLogin.jsp");
    return;
}
%>

<%
    String res = request.getParameter("res");
    if ("1".equals(res)) {
%>
    <div class="alert alert-success alert-dismissible fade show mx-3 mt-4" role="alert">
        <strong>🎉 Success!</strong> Product added to cart successfully.
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<%
    }
%>

	<jsp:include page="Menu.jsp" />
	<%
	String categoryName = request.getParameter("categoryName");
	if (categoryName == null)
		categoryName = ""; // Avoid NullPointerException
	ProductDAO dao = new ProductDAO();
	ArrayList<Product> pList = dao.getAllProducts();
	%>
	<div class="container">
		<div class="row">
			<!-- Enhanced Sidebar with categories -->
			<div class="col-lg-3">
				<div class="sidebar mt-5 loading">
					<h3>📂 Categories</h3>
					<ul class="nav flex-column">
						<li class="nav-item"><a class="nav-link active" href="#">📱 Electronics</a></li>
						<li class="nav-item"><a class="nav-link" href="#">📚 Books</a></li>
						<li class="nav-item"><a class="nav-link" href="#">👕 Clothes</a></li>
						<li class="nav-item"><a class="nav-link" href="#">💄 Cosmetics</a></li>
						<li class="nav-item"><a class="nav-link" href="#">🛒 Groceries</a></li>
						<li class="nav-item"><a class="nav-link" href="#">🪑 Furniture</a></li>
						<li class="nav-item"><a class="nav-link" href="#">💎 Jewellery</a></li>
						<li class="nav-item"><a class="nav-link" href="#">🏠 Home Decor</a></li>
						<li class="nav-item"><a class="nav-link" href="#">👶 Baby Products</a></li>
					</ul>

					<div class="filter-section">
						<h3>🔍 Filters</h3>
						<div class="mb-3">
							<label for="priceRange" class="form-label">💰 Price Range</label>
							<input type="range" class="form-range" id="priceRange">
						</div>
						<div class="form-check">
							<input class="form-check-input" type="checkbox" id="inStock">
							<label class="form-check-label" for="inStock">
								✅ In Stock Only
							</label>
						</div>
					</div>
				</div>
			</div>

			<!-- Enhanced Product Content -->
			<div class="col-lg-9">
				<%
				int carouselIndex = 0;
				for (Product product : pList) {
					if (categoryName.equalsIgnoreCase(product.getCategoryName())) {
				%>
				<div class="product-card mt-5 loading">
					<h1 class="product-title"><%=product.getProductName()%></h1>

					<!-- Enhanced Product Images Carousel -->
					<div id="productCarousel<%=carouselIndex%>" class="carousel slide" data-bs-ride="carousel">
						<div class="carousel-indicators">
							<button type="button" data-bs-target="#productCarousel<%=carouselIndex%>" data-bs-slide-to="0" class="active"></button>
							<button type="button" data-bs-target="#productCarousel<%=carouselIndex%>" data-bs-slide-to="1"></button>
							<button type="button" data-bs-target="#productCarousel<%=carouselIndex%>" data-bs-slide-to="2"></button>
						</div>
						<div class="carousel-inner">
							<div class="carousel-item active">
								<img src="/uploads/<%=product.getProductImage1()%>" class="d-block w-100" alt="<%=product.getProductName()%> - View 1">
							</div>
							<div class="carousel-item">
								<img src="/uploads/<%=product.getProductImage2()%>" class="d-block w-100" alt="<%=product.getProductName()%> - View 2">
							</div>
							<div class="carousel-item">
								<img src="/uploads/<%=product.getProductImage3()%>" class="d-block w-100" alt="<%=product.getProductName()%> - View 3">
							</div>
						</div>
						<button class="carousel-control-prev" type="button" data-bs-target="#productCarousel<%=carouselIndex%>" data-bs-slide="prev">
							<span class="carousel-control-prev-icon"></span>
							<span class="visually-hidden">Previous</span>
						</button>
						<button class="carousel-control-next" type="button" data-bs-target="#productCarousel<%=carouselIndex%>" data-bs-slide="next">
							<span class="carousel-control-next-icon"></span>
							<span class="visually-hidden">Next</span>
						</button>
					</div>

					<!-- Enhanced Price and Discount Section -->
		<% 			
    int cost = product.getCost();
    int discount = product.getDiscount();
    int discountedPrice = cost - (cost * discount / 100);
%>
					<div class="price-section">
						<div class="d-flex align-items-center flex-wrap">
							<span class="price">₹ <%= discountedPrice %></span>
							<span class="original-price">₹<%=product.getCost() %></span>
							<span class="discount-badge">🔥 <%=product.getDiscount() + "% OFF"%></span>
						</div>
					</div>

					<!-- Enhanced Rating -->
					<div class="rating">
						<i class="fas fa-star"></i>
						<i class="fas fa-star"></i>
						<i class="fas fa-star"></i>
						<i class="fas fa-star"></i>
						<i class="fas fa-star-half-alt"></i>
						<span class="text-muted ms-2">(4.5) ⭐ 128 Reviews</span>
					</div>

					<!-- Enhanced Product Description -->
					<div class="product-description">
						<strong>📝 Description:</strong><br>
						<%=product.getDescription() %>
					</div>

					<!-- Enhanced Product Features -->
					<ul class="list-group list-group-flush mb-4">
						<li class="list-group-item">
							<i class="fas fa-check text-success me-2"></i>
							🎧 Active Noise Cancellation
						</li>
						<li class="list-group-item">
							<i class="fas fa-check text-success me-2"></i>
							🔋 30-Hour Battery Life
						</li>
						<li class="list-group-item">
							<i class="fas fa-check text-success me-2"></i>
							📶 Bluetooth 5.0
						</li>
						<li class="list-group-item">
							<i class="fas fa-check text-success me-2"></i>
							🎤 Built-in Microphone
						</li>
						<li class="list-group-item">
							<i class="fas fa-check text-success me-2"></i>
							📱 Foldable Design
						</li>
					</ul>

					<!-- Enhanced Add to Cart Section -->
					<div class="d-flex align-items-center mb-4 flex-wrap gap-3">
						<select class="form-select quantity-selector" name="quantity">
							<option value="1">Qty: 1</option>
							<option value="2">Qty: 2</option>
							<option value="3">Qty: 3</option>
							<option value="4">Qty: 4</option>
							<option value="5">Qty: 5</option>
						</select>
						<a class="btn btn-add-to-cart" href="/EcommerceWebsite/AddtoCart?productCode=<%=product.getProductCode()%>">
							<i class="fas fa-shopping-cart"></i>
							Add to Cart
						</a>
					</div>

					<!-- Enhanced Additional Options -->
					<div class="form-check mb-3">
						<input class="form-check-input" type="checkbox" id="warranty<%=carouselIndex%>" name="warranty">
						<label class="form-check-label" for="warranty<%=carouselIndex%>">
							🛡️ Add 2-Year Extended Warranty (+₹1,999.99)
						</label>
					</div>
					<div class="form-check">
						<input class="form-check-input" type="checkbox" id="giftWrap<%=carouselIndex%>" name="giftWrap">
						<label class="form-check-label" for="giftWrap<%=carouselIndex%>">
							🎁 Gift Wrap (+₹499.99)
						</label>
					</div>
				</div>
				<%
				carouselIndex++;
				}
				}
				%>

				<!-- Enhanced Product Reviews Section -->
				<div class="product-card loading">
					<h4>💬 Customer Reviews</h4>
					<div class="review mb-4">
						<div class="rating">
							<i class="fas fa-star"></i>
							<i class="fas fa-star"></i>
							<i class="fas fa-star"></i>
							<i class="fas fa-star"></i>
							<i class="fas fa-star"></i>
							<span class="text-muted ms-2">by John D. on 15 june 2024</span>
						</div>
						<h5>🎵 Excellent quality</h5>
						<p>This mobile offers excellent performance with a smooth user experience and fast processing speed. Its sleek design, long battery life, and quality camera make it a great value for the price 👍</p>
					</div>
					<div class="review">
						<div class="rating">
							<i class="fas fa-star"></i>
							<i class="fas fa-star"></i>
							<i class="fas fa-star"></i>
							<i class="fas fa-star"></i>
							<i class="far fa-star"></i>
							<span class="text-muted ms-2">by Sarah M. on 05 Sep 2024</span>
						</div>
						<h5>😊 High-resolution display</h5>
						<p>Blending power with elegance, this mobile redefines everyday performance with lightning speed and stunning visuals. Its seamless design and intelligent features make every tap feel futuristic. 😄</p>
					</div>

					<!-- Enhanced Add Review Button -->
					<button class="btn btn-outline-primary mt-3" data-bs-toggle="modal" data-bs-target="#reviewModal">
						<i class="fas fa-pen me-2"></i>
						Write a Review ✍️
					</button>
				</div>
			</div>
		</div>
	</div>

	<!-- Enhanced Review Modal -->
	<div class="modal fade" id="reviewModal" tabindex="-1" aria-labelledby="reviewModalLabel" aria-hidden="true">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="reviewModalLabel">✍️ Write a Review</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<div class="modal-body">
					<form>
						<div class="mb-3">
							<label class="form-label">⭐ Rating</label>
							<div class="rating">
								<i class="far fa-star" data-rating="1"></i>
								<i class="far fa-star" data-rating="2"></i>
								<i class="far fa-star" data-rating="3"></i>
								<i class="far fa-star" data-rating="4"></i>
								<i class="far fa-star" data-rating="5"></i>
								<input type="hidden" name="rating" id="ratingValue" value="0">
							</div>
						</div>
						<div class="mb-3">
							<label for="reviewTitle" class="form-label">📝 Title</label>
							<input type="text" class="form-control" id="reviewTitle" placeholder="Summarize your review">
						</div>
						<div class="mb-3">
							<label for="reviewText" class="form-label">💭 Review</label>
							<textarea class="form-control" id="reviewText" rows="4" placeholder="Share your experience with this product"></textarea>
						</div>
					</form>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
					<button type="button" class="btn btn-primary">Submit Review 🚀</button>
				</div>
			</div>
		</div>
	</div>

	<script>
    // Enhanced alert auto-hide with smooth animation
    setTimeout(() => {
        const alert = document.querySelector('.alert');
        if (alert) {
            alert.style.opacity = '0';
            alert.style.transform = 'translateY(-20px)';
            setTimeout(() => {
                alert.remove();
            }, 300);
        }
    }, 5000);

    // Loading animation for elements
    document.addEventListener('DOMContentLoaded', function() {
        const loadingElements = document.querySelectorAll('.loading');
        loadingElements.forEach((element, index) => {
            setTimeout(() => {
                element.style.animationDelay = `${index * 0.1}s`;
                element.classList.add('loaded');
            }, 100);
        });
    });

    // Enhanced rating stars interaction
    document.querySelectorAll('.rating i[data-rating]').forEach(star => {
        star.addEventListener('click', function() {
            const rating = this.getAttribute('data-rating');
            document.getElementById('ratingValue').value = rating;
            
            // Update stars appearance with animation
            const stars = this.parentElement.querySelectorAll('i[data-rating]');
            stars.forEach((s, index) => {
                setTimeout(() => {
                    if (index < rating) {
                        s.classList.remove('far');
                        s.classList.add('fas');
                        s.style.transform = 'scale(1.2)';
                        setTimeout(() => {
                            s.style.transform = 'scale(1)';
                        }, 150);
                    } else {
                        s.classList.remove('fas');
                        s.classList.add('far');
                    }
                }, index * 50);
            });
        });

        // Hover effect for rating stars
        star.addEventListener('mouseenter', function() {
            const rating = this.getAttribute('data-rating');
            const stars = this.parentElement.querySelectorAll('i[data-rating]');
            stars.forEach((s, index) => {
                if (index < rating) {
                    s.style.color = '#ffc107';
                    s.style.transform = 'scale(1.1)';
                } else {
                    s.style.color = '#dee2e6';
                    s.style.transform = 'scale(1)';
                }
            });
        });

        star.addEventListener('mouseleave', function() {
            const stars = this.parentElement.querySelectorAll('i[data-rating]');
            stars.forEach(s => {
                s.style.color = '';
                s.style.transform = 'scale(1)';
            });
        });
    });

    // Enhanced carousel auto-play with pause on hover
    document.querySelectorAll('.carousel').forEach(carousel => {
        const carouselInstance = new bootstrap.Carousel(carousel, {
            interval: 4000,
            pause: 'hover'
        });
        
        carousel.addEventListener('mouseenter', () => {
            carouselInstance.pause();
        });
        
        carousel.addEventListener('mouseleave', () => {
            carouselInstance.cycle();
        });
    });

    // Smooth scroll for category links
    document.querySelectorAll('.sidebar .nav-link').forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            
            // Remove active class from all links
            document.querySelectorAll('.sidebar .nav-link').forEach(l => {
                l.classList.remove('active');
            });
            
            // Add active class to clicked link
            this.classList.add('active');
            
            // Add ripple effect
            const ripple = document.createElement('span');
            ripple.style.position = 'absolute';
            ripple.style.borderRadius = '50%';
            ripple.style.background = 'rgba(255, 255, 255, 0.6)';
            ripple.style.transform = 'scale(0)';
            ripple.style.animation = 'ripple 0.6s linear';
            ripple.style.left = '50%';
            ripple.style.top = '50%';
            ripple.style.width = '20px';
            ripple.style.height = '20px';
            ripple.style.marginLeft = '-10px';
            ripple.style.marginTop = '-10px';
            
            this.appendChild(ripple);
            
            setTimeout(() => {
                ripple.remove();
            }, 600);
        });
    });

    // Enhanced quantity selector with animation
    document.querySelectorAll('.quantity-selector').forEach(selector => {
        selector.addEventListener('change', function() {
            this.style.transform = 'scale(1.05)';
            setTimeout(() => {
                this.style.transform = 'scale(1)';
            }, 150);
        });
    });

    // Enhanced checkbox animations
    document.querySelectorAll('.form-check-input').forEach(checkbox => {
        checkbox.addEventListener('change', function() {
            const label = this.nextElementSibling;
            if (this.checked) {
                label.style.color = 'var(--primary-color)';
                label.style.fontWeight = '600';
            } else {
                label.style.color = '';
                label.style.fontWeight = '';
            }
        });
    });

    // Parallax effect for product cards
    window.addEventListener('scroll', () => {
        const scrolled = window.pageYOffset;
        const parallaxElements = document.querySelectorAll('.product-card');
        
        parallaxElements.forEach((element, index) => {
            const speed = 0.5 + (index * 0.1);
            const yPos = -(scrolled * speed);
            element.style.transform = `translateY(${yPos}px)`;
        });
    });

    // Enhanced modal animations
    document.getElementById('reviewModal').addEventListener('show.bs.modal', function() {
        this.querySelector('.modal-dialog').style.transform = 'scale(0.8)';
        this.querySelector('.modal-dialog').style.opacity = '0';
        
        setTimeout(() => {
            this.querySelector('.modal-dialog').style.transform = 'scale(1)';
            this.querySelector('.modal-dialog').style.opacity = '1';
            this.querySelector('.modal-dialog').style.transition = 'all 0.3s ease';
        }, 10);
    });

    // Image lazy loading effect
    document.querySelectorAll('.carousel-item img').forEach(img => {
        img.addEventListener('load', function() {
            this.style.opacity = '0';
            this.style.transform = 'scale(1.1)';
            setTimeout(() => {
                this.style.opacity = '1';
                this.style.transform = 'scale(1)';
                this.style.transition = 'all 0.5s ease';
            }, 10);
        });
    });

    // Add to cart button enhanced interaction
    document.querySelectorAll('.btn-add-to-cart').forEach(button => {
        button.addEventListener('click', function(e) {
            // Create success animation
            const originalText = this.innerHTML;
            this.innerHTML = '<i class="fas fa-check me-2"></i>Added!';
            this.style.background = 'linear-gradient(135deg, var(--success-color), #00a085)';
            
            // Confetti effect
            createConfetti(this);
            
            setTimeout(() => {
                this.innerHTML = originalText;
                this.style.background = '';
            }, 2000);
        });
    });

    // Confetti animation function
    function createConfetti(element) {
        const rect = element.getBoundingClientRect();
        const centerX = rect.left + rect.width / 2;
        const centerY = rect.top + rect.height / 2;
        
        for (let i = 0; i < 20; i++) {
            const confetti = document.createElement('div');
            confetti.style.position = 'fixed';
            confetti.style.width = '6px';
            confetti.style.height = '6px';
            confetti.style.background = `hsl(${Math.random() * 360}, 70%, 60%)`;
            confetti.style.left = centerX + 'px';
            confetti.style.top = centerY + 'px';
            confetti.style.pointerEvents = 'none';
            confetti.style.zIndex = '9999';
            confetti.style.borderRadius = '50%';
            
            document.body.appendChild(confetti);
            
            const angle = (Math.random() * 360) * (Math.PI / 180);
            const velocity = Math.random() * 200 + 100;
            const gravity = 0.5;
            let vx = Math.cos(angle) * velocity;
            let vy = Math.sin(angle) * velocity;
            let x = centerX;
            let y = centerY;
            
            const animate = () => {
                x += vx * 0.016;
                y += vy * 0.016;
                vy += gravity;
                
                confetti.style.left = x + 'px';
                confetti.style.top = y + 'px';
                confetti.style.opacity = Math.max(0, 1 - (y - centerY) / 300);
                
                if (y < window.innerHeight + 100) {
                    requestAnimationFrame(animate);
                } else {
                    confetti.remove();
                }
            };
            
            requestAnimationFrame(animate);
        }
    }

    // Enhanced search functionality (if needed)
    function enhancedSearch() {
        // This can be expanded for product filtering
        console.log('Enhanced search functionality ready');
    }

    // Initialize enhanced features
    enhancedSearch();
    </script>
    
    <!-- Add ripple animation CSS -->
    <style>
    @keyframes ripple {
        to {
            transform: scale(4);
            opacity: 0;
        }
    }
    
    .loaded {
        opacity: 1 !important;
        transform: translateY(0) !important;
    }
    
    /* Enhanced hover effects */
    .product-card:hover .product-title {
        text-shadow: 0 4px 8px rgba(102, 126, 234, 0.3);
    }
    
    .carousel-item img {
        transition: all 0.5s cubic-bezier(0.4, 0, 0.2, 1);
    }
    
    /* Enhanced focus states */
    .form-control:focus,
    .form-select:focus {
        border-color: var(--primary-color);
        box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
    }
    
    /* Mobile enhancements */
    @media (max-width: 768px) {
        .btn-add-to-cart {
            width: 100%;
            margin-top: 15px;
        }
        
        .quantity-selector {
            width: 100%;
            margin-right: 0;
            margin-bottom: 15px;
        }
        
        .price-section {
            text-align: center;
        }
    }
    </style>

	<jsp:include page="footer.jsp" />
</body>
</html>