<%@page import="com.example.model.Category"%>
<%@page import="com.example.dao.CategoryDAO"%>

<%@page import="java.util.ArrayList"%>




<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="headers.jsp" />
<jsp:include page="Styles.jsp"/>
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
			<strong>Success!</strong>Category Deleted.
		</div>

		<%
		} else if (res == 0) {
		%>
		<div class="alert alert-danger">
			<strong>Failed!</strong> Category Not Deleted.
		</div>
		<%
		} else if (res == 2) {
		%>
		<div class="alert alert-danger">
			<strong>Failed!</strong> Category Not Updated.
		</div>
		<%
		} else if (res == 3) {
		%>
		<div class="alert alert-success">
			<strong>Success!</strong> Category Updated.
		</div>
		<%
		}
		}
		%>


		<%
	CategoryDAO dao = new CategoryDAO();
	ArrayList<Category> cList = dao.getAllCategories();
	%>

		
<jsp:include page="admenu.jsp" />
	<div class="container mt-5">
    <h4 class="mb-4 text-center fw-bold">Category Details</h4>

    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-4">
        <%
        for (Category category : cList) {
        %>
        <div class="col">
            <div class="card shadow-sm h-100">
                <img src="/uploads/<%=category.getCategorypic()%>" class="card-img-top" style="height: 200px; object-fit: cover;" 
                    onclick="return confirm('Are you sure you want to update this Category Photo?');"
                    alt="Category Image">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title text-center"><%=category.getCategoryName()%></h5>
                    
                    <div class="mt-auto d-flex justify-content-around">
                        <a href="/EcommerceWebsite/Admin/EditCategory?categoryId=<%=category.getCategoryid()%>" 
                           class="btn btn-outline-primary btn-sm w-45">
                            <i class="bi bi-pencil-square me-1"></i>Edit
                        </a>
                        <a href="/EcommerceWebsite/Admin/DeleteCategory?categoryId=<%=category.getCategoryid()%>" 
                           class="btn btn-outline-danger btn-sm w-45"
                           onclick="return confirm('Are you sure you want to delete this category?');">
                            <i class="bi bi-trash me-1"></i>Delete
                        </a>
                    </div>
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