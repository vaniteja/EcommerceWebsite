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
/* Custom CSS */
body {
	background-color: #f8f9fa;
}

.sidebar {
	background-color: #fff;
	border-radius: 8px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	padding: 20px;
	margin-bottom: 20px;
}

.sidebar h3 {
	color: #343a40;
	font-size: 1.2rem;
	margin-bottom: 15px;
	padding-bottom: 10px;
	border-bottom: 1px solid #eee;
}

.sidebar .nav-link {
	color: #495057;
	padding: 8px 0;
	font-size: 0.95rem;
}

.sidebar .nav-link:hover {
	color: #0d6efd;
}

.sidebar .nav-link.active {
	color: #0d6efd;
	font-weight: 500;
}

.product-card {
	background-color: #fff;
	border-radius: 8px;
	box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
	padding: 20px;
	margin-bottom: 30px;
}

.product-title {
	font-size: 1.8rem;
	margin-bottom: 15px;
	color: #343a40;
}

.price {
	font-size: 1.5rem;
	font-weight: 600;
	color: #0d6efd;
}

.original-price {
	text-decoration: line-through;
	color: #6c757d;
	font-size: 1.2rem;
	margin-left: 10px;
}

.discount-badge {
	background-color: #dc3545;
	color: white;
	padding: 3px 8px;
	border-radius: 4px;
	font-size: 0.9rem;
	margin-left: 10px;
}

.product-description {
	color: #495057;
	line-height: 1.6;
	margin: 20px 0;
}

.carousel {
	border-radius: 8px;
	overflow: hidden;
	margin-bottom: 20px;
}

.carousel-item img {
	height: 400px;
	object-fit: contain;
	background-color: #f8f9fa;
}

.carousel-indicators button {
	width: 10px;
	height: 10px;
	border-radius: 50%;
	margin: 0 5px;
}

.rating {
	color: #ffc107;
	margin: 15px 0;
}

.btn-add-to-cart {
	background-color: #0d6efd;
	color: white;
	padding: 10px 25px;
	font-weight: 500;
	margin-top: 10px;
}

.btn-add-to-cart:hover {
	background-color: #0b5ed7;
	color: white;
}

.quantity-selector {
	width: 120px;
	margin-right: 15px;
}
</style>
</head>
<body>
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
			<!-- Sidebar with categories -->
			<div class="col-lg-3">
				<div class="sidebar mt-5">
					<h3>Categories</h3>
					<ul class="nav flex-column">
						<li class="nav-item"><a class="nav-link active" href="#">Electronics</a>
						</li>
						<li class="nav-item"><a class="nav-link" href="#">Books</a>
						</li>
						<li class="nav-item"><a class="nav-link" href="#">Cloths</a></li>
						<li class="nav-item"><a class="nav-link" href="#">Cosmetics</a></li>
						<li class="nav-item"><a class="nav-link" href="#">Groceries</a></li>
						<li class="nav-item"><a class="nav-link" href="#">Furniture</a>
						</li>
						<li class="nav-item"><a class="nav-link" href="#">Jewellery</a></li>
						<li class="nav-item"><a class="nav-link" href="#">Home Decor</a></li>
					    <li class="nav-item"><a class="nav-link" href="#">Baby Products</a></li>
					</ul>

					<h3 class="mt-4">Filters</h3>
					<div class="mb-3">
						<label for="priceRange" class="form-label">Price Range</label> <input
							type="range" class="form-range" id="priceRange">
					</div>
					<div class="form-check">
						<input class="form-check-input" type="checkbox" id="inStock">
						<label class="form-check-label" for="inStock"> In Stock
							Only </label>
					</div>
				</div>
			</div>

			<!-- Product Content -->
			<div class="col-lg-9">
				<%
				int carouselIndex = 0;
				for (Product product : pList) {
					if (categoryName.equalsIgnoreCase(product.getCategoryName())) {
						String carouselId = "productCarousel" + carouselIndex++;
				%>
				<div class="product-card mt-5">
					<h1 class="product-title"><%=product.getProductName()%></h1>

					<!-- Product Images Carousel -->
					<div id="productCarousel" class="carousel slide"
						data-bs-ride="carousel">
						<div class="carousel-indicators">
							<button type="button" data-bs-target="/uploads/<%=product.getProductImage1()%>"
								data-bs-slide-to="0" class="active"></button>
							<button type="button" data-bs-target="/uploads/<%=product.getProductImage2()%>"
								data-bs-slide-to="1"></button>
							<button type="button" data-bs-target="/uploads/<%=product.getProductImage3()%>"
								data-bs-slide-to="2"></button>

						</div>
						<div class="carousel-inner">
							<div class="carousel-item active">
								<img src="/uploads/<%=product.getProductImage1()%>"
									class="d-block w-100" alt="Headphones Front View">
							</div>
							<div class="carousel-item">
								<img src="/uploads/<%=product.getProductImage2()%>"
									class="d-block w-100" alt="Headphones Side View">
							</div>
							<div class="carousel-item">
								<img src="/uploads/<%=product.getProductImage3()%>"
									class="d-block w-100" alt="Headphones Back View">
							</div>

						</div>
						<button class="carousel-control-prev" type="button"
							data-bs-target="#productCarousel" data-bs-slide="prev">
							<span class="carousel-control-prev-icon"></span> <span
								class="visually-hidden">Previous</span>
						</button>
						<button class="carousel-control-next" type="button"
							data-bs-target="#productCarousel" data-bs-slide="next">
							<span class="carousel-control-next-icon"></span> <span
								class="visually-hidden">Next</span>
						</button>
					</div>

					<!-- Price and Discount -->
		<% 			
    int cost = product.getCost();
    int discount = product.getDiscount();
    int discountedPrice = cost - (cost * discount / 100);
%>
					<div class="d-flex align-items-center">
						<span class="price">₹ <%= discountedPrice %></span> <span
							class="original-price">₹<%=product.getCost() %></span> <span
							class="discount-badge"><%=product.getDiscount() + "% off"%> </span>
					</div>

					<!-- Rating -->
					<div class="rating">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star-half-alt"></i> <span class="text-muted ms-2">(4.5)
							128 Reviews</span>
					</div>

					<!-- Product Description -->
					<p class="product-description">Transform your living space with our Modern 7-Piece Sectional Sofa. Designed for both style and comfort, this modular sectional features high-quality upholstery, a spacious layout, and ample seating, making it perfect for family gatherings, movie nights, or just lounging after a long day.</p>

					<!-- Product Features -->
					<ul class="list-group list-group-flush mb-4">
						<li class="list-group-item"><i
							class="fas fa-check text-success me-2"></i> Premium Upholstery</li>
						<li class="list-group-item"><i
							class="fas fa-check text-success me-2"></i> Customizable Layout</li>
						<li class="list-group-item"><i
							class="fas fa-check text-success me-2"></i> Generous Comfort</li>
						<li class="list-group-item"><i
							class="fas fa-check text-success me-2"></i> Sturdy Construction</li>
						<li class="list-group-item"><i
							class="fas fa-check text-success me-2"></i> Sleek Modern Aesthetic</li>
					</ul>

					<!-- Add to Cart Form -->
					<form action="cart.jsp" method="post">
						<div class="d-flex align-items-center mb-4">
							<select class="form-select quantity-selector" name="quantity">
								<option value="1">1</option>
								<option value="2">2</option>
								<option value="3">3</option>
								<option value="4">4</option>
								<option value="5">5</option>
							</select>
							<button type="submit" class="btn btn-add-to-cart">
								<i class="fas fa-shopping-cart me-2"></i>Add to Cart
							</button>
						</div>

						<!-- Additional options -->
						<div class="form-check mb-2">
							<input class="form-check-input" type="checkbox" id="warranty"
								name="warranty"> <label class="form-check-label"
								for="warranty"> Add 2-Year Extended Warranty (+₹1999.99)
							</label>
						</div>
						<div class="form-check">
							<input class="form-check-input" type="checkbox" id="giftWrap"
								name="giftWrap"> <label class="form-check-label"
								for="giftWrap"> Wraping (+₹499.99) </label>
						</div>
					</form>
				</div>
				<%
				}

				}
				%>

				<!-- Product Reviews Section -->
				<div class="product-card">
					<h4>Customer Reviews</h4>
					<div class="review mb-4">
						<div class="rating">
							<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
								class="fas fa-star"></i> <i class="fas fa-star"></i> <i
								class="fas fa-star"></i> <span class="text-muted ms-2">by
								John D. on 15 Jan 2023</span>
						</div>
						<h5>Excellent sound quality</h5>
						<p>The noise cancellation is amazing! I can't hear anything
							around me when I'm listening to music. Battery life is as
							advertised.</p>
					</div>
					<div class="review">
						<div class="rating">
							<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
								class="fas fa-star"></i> <i class="fas fa-star"></i> <i
								class="far fa-star"></i> <span class="text-muted ms-2">by
								Sarah M. on 05 Dec 2022</span>
						</div>
						<h5>Very comfortable</h5>
						<p>I wear these for hours at work and they don't hurt my ears.
							Sound is great, though the bass could be a bit stronger.</p>
					</div>

					<!-- Add Review Button -->
					<button class="btn btn-outline-primary mt-3" data-bs-toggle="modal"
						data-bs-target="#reviewModal">
						<i class="fas fa-pen me-2"></i>Write a Review
					</button>
				</div>

			</div>
		</div>
	</div>

	<!-- Review Modal -->
	<div class="modal fade" id="reviewModal" tabindex="-1"
		aria-labelledby="reviewModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="reviewModalLabel">Write a Review</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"
						aria-label="Close"></button>
				</div>
				<div class="modal-body">
					<form>
						<div class="mb-3">
							<label class="form-label">Rating</label>
							<div class="rating">
								<i class="far fa-star" data-rating="1"></i> <i
									class="far fa-star" data-rating="2"></i> <i class="far fa-star"
									data-rating="3"></i> <i class="far fa-star" data-rating="4"></i>
								<i class="far fa-star" data-rating="5"></i> <input type="hidden"
									name="rating" id="ratingValue" value="0">
							</div>
						</div>
						<div class="mb-3">
							<label for="reviewTitle" class="form-label">Title</label> <input
								type="text" class="form-control" id="reviewTitle"
								placeholder="Summarize your review">
						</div>
						<div class="mb-3">
							<label for="reviewText" class="form-label">Review</label>
							<textarea class="form-control" id="reviewText" rows="4"
								placeholder="Share your experience with this product"></textarea>
						</div>
					</form>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-bs-dismiss="modal">Cancel</button>
					<button type="button" class="btn btn-primary">Submit
						Review</button>
				</div>

			</div>

		</div>
	</div>

	<script>
        // Rating stars interaction
        document.querySelectorAll('.rating i').forEach(star => {
            star.addEventListener('click', function() {
                const rating = this.getAttribute('data-rating');
                document.getElementById('ratingValue').value = rating;
                
                // Update stars appearance
                const stars = this.parentElement.querySelectorAll('i');
                stars.forEach((s, index) => {
                    if (index < rating) {
                        s.classList.remove('far');
                        s.classList.add('fas');
                    } else {
                        s.classList.remove('fas');
                        s.classList.add('far');
                    }
                });
            });
        });
    </script>
	<jsp:include page="footer.jsp" />
</body>
</html>