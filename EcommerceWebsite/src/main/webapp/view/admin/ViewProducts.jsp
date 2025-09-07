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
.card:hover {
    transform: translateY(-5px);
    transition: all 0.3s ease-in-out;
}
</style>
<body>



	<%
	if (request.getParameter("res") != null) {
		int res = Integer.parseInt(request.getParameter("res"));
		if (res == 1) {
	%>
	<div class="alert alert-success">
		<strong>Success!</strong>Product Deleted.
	</div>

	<%
	} else if (res == 0) {
	%>
	<div class="alert alert-danger">
		<strong>Failed!</strong> Product Not Deleted.
	</div>
	<%
	} else if (res == 2) {
	%>
	<div class="alert alert-danger">
		<strong>Failed!</strong> Product Not Updated.
	</div>
	<%
	} else if (res == 3) {
	%>
	<div class="alert alert-success">
		<strong>Success!</strong> Product Updated.
	</div>
	<%
	} else if (res == 4) {
	%>
	<div class="alert alert-success">
		<strong>Success!</strong> Product Photo Updated.
	</div>
	<%
	}
	}
	%>

	<jsp:include page="admenu.jsp" />
	<div class='container mt-5'>

		<%
		//JDBC code to show employee records
		ProductDAO dao = new ProductDAO();
		ArrayList<Product> pList = dao.getAllProducts();
		%>

    <h4 class="mb-4 text-center fw-bold mt-2">Product Details</h4>

    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
        <%
        for (Product product : pList) {
        %>
        <div class="col">
            <div class="card h-100 shadow-lg border-0 animate__animated animate__fadeInUp">
                
                <!-- Bootstrap Carousel -->
                <div id="carousel<%=product.getProductCode()%>" class="carousel slide" data-bs-ride="carousel" data-bs-interval="3000">
                    <div class="carousel-inner">
                        <div class="carousel-item active">
                            <img src="/uploads/<%=product.getProductImage1()%>" class="d-block w-100 card-img-top" style="height: 200px; object-fit: cover;" alt="Image 1">
                        </div>
                        <div class="carousel-item">
                            <img src="/uploads/<%=product.getProductImage2()%>" class="d-block w-100 card-img-top" style="height: 200px; object-fit: cover;" alt="Image 2">
                        </div>
                        <div class="carousel-item">
                            <img src="/uploads/<%=product.getProductImage3()%>" class="d-block w-100 card-img-top" style="height: 200px; object-fit: cover;" alt="Image 3">
                        </div>
                    </div>
                </div>

                <div class="card-body">
                    <h5 class="card-title text-center"><%=product.getProductName()%></h5>
                    <p class="card-text small"><strong>Category:</strong> <%=product.getCategoryName()%></p>
                    <p class="card-text small"><strong>Description:</strong> <%=product.getDescription()%></p>
                    <p class="card-text small"><strong>Cost:</strong> ₹<%=product.getCost()%> <strong class="ms-2">Discount:</strong> <%=product.getDiscount()%>%</p>
                </div>

                <div class="card-footer bg-white border-top-0 d-flex justify-content-around py-3">
                    <a href="/EcommerceWebsite/Admin/EditProduct?productCode=<%=product.getProductCode()%>" class="btn btn-outline-primary btn-sm w-45">
                        <i class="bi bi-pencil-square me-1"></i>Edit
                    </a>
                    <a href="/EcommerceWebsite/Admin/DeleteProduct?productCode=<%=product.getProductCode()%>" class="btn btn-outline-danger btn-sm w-45"
                        onclick="return confirm('Are you sure you want to delete this product?');">
                        <i class="bi bi-trash me-1"></i>Delete
                    </a>
                </div>
            </div>
        </div>
        <%
        }
        %>
    </div>
</div>

	<!-- Footer -->
	<jsp:include page="footer.jsp" />

	<script>
    // Auto dismiss alerts after 3 seconds
    setTimeout(function() {
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(alert => alert.remove());
    }, 3000);
</script>


</body>
</html>