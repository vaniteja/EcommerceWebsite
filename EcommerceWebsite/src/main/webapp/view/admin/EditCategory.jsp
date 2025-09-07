<%@page import="com.example.model.Category"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="headers.jsp"/>
    <jsp:include page="Styles.jsp"/>
    <style>
        .form-container {
            max-width: 500px;
            margin: 80px auto;
            padding: 30px;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            border-radius: 15px;
            border: 1px solid rgba(255,255,255,0.3);
        }
        
        .form-title {
            color: #2c3e50;
            font-weight: 600;
            margin-bottom: 25px;
            text-align: center;
            position: relative;
            padding-bottom: 10px;
        }
        
        .form-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: linear-gradient(to right, #3498db, #2c3e50);
            border-radius: 3px;
        }
        
        .form-label {
            font-weight: 500;
            color: #2c3e50;
            margin-bottom: 8px;
        }
        
        .form-control {
            border-radius: 8px;
            padding: 12px 15px;
            border: 1px solid #ddd;
            transition: all 0.3s;
        }
        
        .form-control:focus {
            border-color: #3498db;
            box-shadow: 0 0 0 0.25rem rgba(52, 152, 219, 0.25);
        }
        
        .btn-update {
            background: linear-gradient(135deg, #3498db, #2c3e50);
            border: none;
            padding: 12px;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.3s;
        }
        
        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .id-field {
            background-color: #f8f9fa;
            cursor: not-allowed;
        }
        
        .current-image {
            max-width: 100%;
            height: 150px;
            object-fit: cover;
            border-radius: 8px;
            margin-top: 10px;
            border: 1px solid #ddd;
        }
    </style>
</head>
<body>
    <jsp:include page="admenu.jsp"/>

    <%
    // Get category from session or request attribute
    Category category = (Category) session.getAttribute("category");
    if (category == null) {
        // Try getting from request attribute if not in session
        category = (Category) request.getAttribute("category");
    }
    
    // Redirect if category is still null
    if (category == null) {
        response.sendRedirect("/EcommerceWebsite/Admin/CategoryList.jsp");
        return;
    }
    %>

    <div class="container">
        <div class="form-container">
            <h4 class="form-title">Edit Category</h4>
            <form action="/EcommerceWebsite/Admin/UpdateCategory" method="post">
                <!-- CategoryId -->
                <div class="mb-4">
                    <label for="categoryId" class="form-label">Category ID</label>
                    <input type="number" class="form-control id-field" id="categoryId" 
                           value="<%=category.getCategoryid()%>" name="categoryId" readonly>
                </div>
                
                <!-- Category Name -->
                <div class="mb-4">
                    <label for="categoryName" class="form-label">Category Name</label>
                    <input type="text" class="form-control" id="categoryName" 
                           name="categoryName" value="<%=category.getCategoryName()%>" required>
                </div>
                
                <!-- Current Image Display
                <div class="mb-3">
                    <label class="form-label">Current Image</label>
                    <div>
                        <% if (category.getCategorypic() != null && !category.getCategorypic().isEmpty()) { %>
                            <img src="/EcommerceWebsite/uploads/<%=category.getCategorypic()%>" 
                                 alt="Current Category Image" class="current-image">
                        <% } else { %>
                            <p class="text-muted">No image uploaded</p>
                        <% } %>
                    </div>
                </div>  -->
                
                <!-- Image Upload 
                <div class="mb-4">
                    <label for="categoryImage" class="form-label">Update Image</label>
                    <input type="file" class="form-control" id="categoryImage" name="categoryImage" accept="image/*">
                    <small class="text-muted">Leave blank to keep current image</small>
                </div>-->
                
                <button type="submit" class="btn btn-primary btn-update w-100 mt-3">
                    <i class="bi bi-check-circle me-2"></i> Update Category
                </button>
            </form>
        </div>
    </div>

    <jsp:include page="footer.jsp"></jsp:include>
    
   
</body>
</html>