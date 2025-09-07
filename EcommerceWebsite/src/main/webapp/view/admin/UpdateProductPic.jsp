<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <jsp:include page="headers.jsp"/>
  <jsp:include page="Styles.jsp"/>
</head>
<body>
<%
	String productCode = request.getParameter("productCode");
   int imageNo = Integer.parseInt(request.getParameter("imageNo"));
%>
<jsp:include page="admenu.jsp"/>
<div class="container mt-5 card">
	<form action="/EcommerceWebsite/Admin/UpdateProductPic?imageNo=<%=imageNo%>" method="POST" enctype="multipart/form-data">
	    <input type="hidden" name="productCode" value="<%=productCode%>">
	      <div class="mb-3">
	        <label for="emppic" class="form-label">Upload ProductPic to Update</label>
	        <input type="file" class="form-control" id="productpic" name="productImage" accept="image/*" required>
	      </div>
	
	      <button type="submit" class="btn btn-primary">Submit</button>
	     
	   </form>
</div>
<jsp:include page="footer.jsp"/>
</body>
</html>