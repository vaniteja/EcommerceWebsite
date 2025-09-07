
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<jsp:include page="headers.jsp" />
<jsp:include page="Styles.jsp" />
</head>
<style>
.form-container {
	max-width: 500px;
	margin: 80px auto;
	padding: 30px;
	background: linear-gradient(to right, #eef2f3, #8e9eab);
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
	border-radius: 10px;
}
</style>
</head>
<body>
	<jsp:include page="admenu.jsp" />
	<%
  if (request.getParameter("res") != null) {
    int res = Integer.parseInt(request.getParameter("res"));
    if (res == 1) {
%>
	<div class="alert alert-success">
		<strong>Success!</strong> Category Added.
	</div>
	<%
    } else if (res == 0) {
%>
	<div class="alert alert-danger">
		<strong>Failed!</strong> Category Not Added.
	</div>
	<%
    }
  }
%>

	<div class="container">
		<div class="form-container">
			<h4 class="mb-4 text-center">Add New Category</h4>
			<form action="/EcommerceWebsite/AddCategory" method="post"
				enctype="multipart/form-data">
				<div class="mb-3">
					<label for="categoryName" class="form-label">Category Name</label>
					<input type="text" class="form-control" id="categoryName"
						name="categoryName" required placeholder="Enter category name">
				</div>

				<!-- Product Image -->
				<div class="mb-3">
					<label for="productImage" class="form-label">Category Image</label>
					<input class="form-control" type="file" id="productImage"
						name="categorypic" accept="image/*" required>
				</div>

				<button type="submit" class="btn btn-primary w-100">Submit</button>
			</form>
		</div>
	</div>
	<jsp:include page="footer.jsp"></jsp:include>
	<script>
    // Auto dismiss alerts after 3 seconds
    setTimeout(function() {
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(alert => alert.remove());
    }, 3000);
</script>

</body>
</html>
