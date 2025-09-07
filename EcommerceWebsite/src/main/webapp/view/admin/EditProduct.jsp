<%@page import="com.example.model.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@page import="com.example.model.Product"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="headers.jsp" />
<jsp:include page="Styles.jsp" />

<!-- Animate.css for subtle entry effect -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

<style>
body {
	background: linear-gradient(to right, #eef2f3, #8e9eab);
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	font-size: 1.05rem;
}

.card {
	border-radius: 20px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
	padding: 30px;
	transition: 0.3s ease-in-out;
	background-color: #fff;
}

.card:hover {
	transform: scale(1.02);
}

.form-control, .form-select {
	border-radius: 10px;
	padding: 10px 15px;
	font-size: 1rem;
}

.form-label {
	font-weight: 500;
}

.btn-primary {
	border-radius: 10px;
	padding: 10px 20px;
	font-size: 1.1rem;
}

.container {
	margin-top: 60px;
}
</style>
</head>
<body>

<%
Product product = (Product) session.getAttribute("product");
CategoryDAO dao = new CategoryDAO();
ArrayList<Category> cList = dao.getAllCategories();
%>

<jsp:include page="admenu.jsp" />
<div class="container">
	<div class="row justify-content-center">
		<div class="col-md-10 col-lg-8">
			<div class="card animate__animated animate__fadeInUp">
				<h3 class="text-center mb-4">Edit Product</h3>
				<form action="/EcommerceWebsite/Admin/UpdateProduct" method="post">
					<div class="row g-3">
						<div class="col-md-6">
							<label for="productCode" class="form-label">Product Code</label>
							<input type="number" class="form-control" id="productCode"
								name="productCode" value="<%=product.getProductCode()%>" required>
						</div>

						<div class="col-md-6">
							<label for="productName" class="form-label">Product Name</label>
							<input type="text" class="form-control" id="productName"
								name="productName" value="<%=product.getProductName()%>" required>
						</div>

						<div class="col-md-6">
							<label for="categoryName" class="form-label">Category</label>
							<select class="form-select" id="categoryName" name="categoryName" required>
								<option value="<%=product.getCategoryName()%>"><%=product.getCategoryName()%></option>
								<%
								for (Category category : cList) {
								%>
								<option value="<%=category.getCategoryName()%>"><%=category.getCategoryName()%></option>
								<%
								}
								%>
							</select>
						</div>

						<div class="col-md-6">
							<label for="cost" class="form-label">Cost</label>
							<input type="number" class="form-control" id="cost"
								name="Cost" value="<%=product.getCost()%>" required>
						</div>

						<div class="col-md-6">
							<label for="discount" class="form-label">Discount (%)</label>
							<input type="number" class="form-control" id="discount"
								name="discount" value="<%=product.getDiscount()%>" required>
						</div>

						<div class="col-md-12">
							<label for="description" class="form-label">Description</label>
							<textarea class="form-control" id="description" name="description"
								rows="3" required><%= product.getDescription() %></textarea>
						</div>
					</div>

					<div class="d-grid mt-4">
						<button type="submit" class="btn btn-primary">Update Product</button>
					</div>
				</form>
			</div>
		</div>
	</div>
</div>

<jsp:include page="footer.jsp" />
</body>
</html>
