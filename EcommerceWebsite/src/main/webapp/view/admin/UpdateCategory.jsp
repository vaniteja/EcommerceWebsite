<%@page import="com.example.model.Category"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="headers.jsp"/>
    <jsp:include page="Styles.jsp"/>
    <style>
        .form-container {
            max-width: 600px;
            margin: 50px auto;
            padding: 30px;
            background: #ffffff;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border-radius: 10px;
        }
        .form-title {
            color: #2c3e50;
            font-weight: 600;
            margin-bottom: 25px;
            text-align: center;
            position: relative;
        }
        .form-title:after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: linear-gradient(to right, #3498db, #2c3e50);
        }
        .current-image {
            max-width: 100%;
            height: 200px;
            object-fit: contain;
            margin: 15px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <jsp:include page="admenu.jsp"/>

    <%
    Category category = (Category) request.getAttribute("category");
    if (category == null) {
        response.sendRedirect("/EcommerceWebsite/view/admin/ViewCategory.jsp");
        return;
    }
    %>

    <div class="container">
        <div class="form-container">
            <h4 class="form-title">Edit Category Details</h4>
            
            <form action="/EcommerceWebsite/Admin/UpdateCategory" method="post">
                <div class="mb-4">
                    <label for="categoryId" class="form-label">Category ID</label>
                    <input type="number" class="form-control" id="categoryId" 
                           name="categoryId" value="<%=category.getCategoryid()%>" required readonly>
                </div>
                
                <div class="mb-4">
                    <label for="categoryName" class="form-label">Category Name</label>
                    <input type="text" class="form-control" id="categoryName" 
                           name="categoryName" value="<%=category.getCategoryName()%>" required>
                </div>
                
                <div class="mb-4">
                    <label class="form-label">Current Image</label>
                    <img src="/EcommerceWebsite/uploads/<%=category.getCategorypic()%>" 
                         class="current-image" 
                         alt="Current Category Image">
                    <p class="text-muted mt-2">
                        To change the image, please use the <a href="/EcommerceWebsite/Admin/EditCategoryPic?categoryId=<%=category.getCategoryid()%>">image update page</a>.
                    </p>
                </div>
                
                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-primary">Update Category</button>
                    <a href="/EcommerceWebsite/view/admin/ViewCategory.jsp" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>

    <jsp:include page="footer.jsp"/>
</body>
</html>