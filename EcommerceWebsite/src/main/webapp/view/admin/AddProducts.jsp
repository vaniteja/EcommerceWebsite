<%@page import="com.example.model.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="headers.jsp" />
<jsp:include page="Styles.jsp" />
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

<style>
    :root {
        --primary-color: #4361ee;
        --secondary-color: #3f37c9;
        --accent-color: #4cc9f0;
        --light-color: #f8f9fa;
        --dark-color: #212529;
        --success-color: #4bb543;
        --error-color: #ff3333;
    }
    
    body {
        background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
        font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
        min-height: 100vh;
    }

    .container {
        max-width: 950px;
        margin-top: 30px;
        margin-bottom: 50px;
    }

    .card {
        border: none;
        border-radius: 16px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
        overflow: hidden;
        transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.1), 
                    box-shadow 0.4s ease;
        background: white;
    }

    .card:hover {
        transform: translateY(-8px);
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.12);
    }

    .card-header {
        background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
        color: white;
        padding: 1.5rem;
        border-bottom: none;
    }

    .card-title {
        font-weight: 600;
        letter-spacing: 0.5px;
        margin-bottom: 0;
        text-align: center;
    }

    .card-body {
        padding: 2rem;
    }

    .form-label {
        font-weight: 500;
        color: #495057;
        margin-bottom: 0.5rem;
        display: flex;
        align-items: center;
    }

    .form-label i {
        margin-right: 8px;
        color: var(--primary-color);
    }

    .form-control, 
    .form-select {
        border: 1px solid #e0e0e0;
        border-radius: 10px;
        padding: 12px 15px;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        box-shadow: none;
    }

    .form-control:focus, 
    .form-select:focus {
        border-color: var(--primary-color);
        box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.15);
    }

    textarea.form-control {
        min-height: 120px;
        resize: vertical;
    }

    .btn-primary {
        background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
        border: none;
        border-radius: 12px;
        padding: 12px 28px;
        font-weight: 500;
        letter-spacing: 0.5px;
        text-transform: uppercase;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(67, 97, 238, 0.3);
    }

    .btn-primary:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(67, 97, 238, 0.4);
        background: linear-gradient(135deg, var(--secondary-color) 0%, var(--primary-color) 100%);
    }

    .file-upload-container {
        position: relative;
        margin-bottom: 1.5rem;
    }

    .file-upload-label {
        display: block;
        padding: 1.5rem;
        border: 2px dashed #e0e0e0;
        border-radius: 10px;
        text-align: center;
        cursor: pointer;
        transition: all 0.3s ease;
        background-color: #f8f9fa;
    }

    .file-upload-label:hover {
        border-color: var(--primary-color);
        background-color: rgba(67, 97, 238, 0.05);
    }

    .file-upload-label i {
        font-size: 2rem;
        color: var(--primary-color);
        margin-bottom: 0.5rem;
    }

    .file-upload-label span {
        display: block;
        font-size: 0.9rem;
        color: #6c757d;
    }

    .file-upload-input {
        position: absolute;
        width: 0.1px;
        height: 0.1px;
        opacity: 0;
        overflow: hidden;
        z-index: -1;
    }

    .preview-container {
        display: flex;
        gap: 15px;
        margin-top: 15px;
        flex-wrap: wrap;
    }

    .image-preview {
        width: 80px;
        height: 80px;
        border-radius: 8px;
        object-fit: cover;
        border: 1px solid #e0e0e0;
        display: none;
    }

    .alert {
        border-radius: 10px;
        padding: 1rem 1.5rem;
        font-weight: 500;
        border: none;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    }

    .alert-success {
        background-color: rgba(75, 181, 67, 0.15);
        color: var(--success-color);
    }

    .alert-danger {
        background-color: rgba(255, 51, 51, 0.15);
        color: var(--error-color);
    }

    @media (max-width: 768px) {
        .container {
            padding-left: 15px;
            padding-right: 15px;
        }
        
        .card-body {
            padding: 1.5rem;
        }
    }

    /* Animation for form elements */
    .form-group {
        animation: fadeInUp 0.5s ease-out forwards;
        opacity: 0;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* Create staggered animation delays */
    .form-group:nth-child(1) { animation-delay: 0.1s; }
    .form-group:nth-child(2) { animation-delay: 0.2s; }
    .form-group:nth-child(3) { animation-delay: 0.3s; }
    .form-group:nth-child(4) { animation-delay: 0.4s; }
    .form-group:nth-child(5) { animation-delay: 0.5s; }
    .form-group:nth-child(6) { animation-delay: 0.6s; }
    .form-group:nth-child(7) { animation-delay: 0.7s; }
    .form-group:nth-child(8) { animation-delay: 0.8s; }
</style>
</head>
<body>

<jsp:include page="admenu.jsp" />

<%
    if (request.getParameter("res") != null) {
        int res = Integer.parseInt(request.getParameter("res"));
        if (res == 1) {
%>
<div class="container mt-4">
    <div class="alert alert-success animate__animated animate__fadeIn">
        <i class="bi bi-check-circle-fill me-2"></i>
        <strong>Success!</strong> Product has been added successfully.
    </div>
</div>
<%
        } else if (res == 0) {
%>
<div class="container mt-4">
    <div class="alert alert-danger animate__animated animate__fadeIn">
        <i class="bi bi-exclamation-triangle-fill me-2"></i>
        <strong>Error!</strong> Failed to add product. Please try again.
    </div>
</div>
<%
        }
    }

    CategoryDAO dao = new CategoryDAO();
    ArrayList<Category> cList = dao.getAllCategories();
%>

<div class="container animate__animated animate__fadeIn">
    <div class="card">
        <div class="card-header">
            <h3 class="card-title"><i class="bi bi-plus-circle"></i> Add New Product</h3>
        </div>
        <div class="card-body">
            <form action="/EcommerceWebsite/AddProduct" method="post" enctype="multipart/form-data" class="needs-validation" novalidate>
                <div class="row g-4">
                    <!-- Product Name -->
                    <div class="col-md-6 form-group">
                        <label for="productName" class="form-label">
                            <i class="bi bi-tag"></i> Product Name
                        </label>
                        <input type="text" class="form-control" id="productName" name="productName" required>
                        <div class="invalid-feedback">
                            Please provide a product name.
                        </div>
                    </div>

                    <!-- Category -->
                    <div class="col-md-6 form-group">
                        <label for="categoryName" class="form-label">
                            <i class="bi bi-grid"></i> Category
                        </label>
                        <select class="form-select" id="categoryName" name="categoryName" required>
                            <option value="" disabled selected>Select a category</option>
                            <% for (Category category : cList) { %>
                                <option value="<%=category.getCategoryName()%>"><%=category.getCategoryName()%></option>
                            <% } %>
                        </select>
                        <div class="invalid-feedback">
                            Please select a category.
                        </div>
                    </div>

                    <!-- Description -->
                    <div class="col-12 form-group">
                        <label for="description" class="form-label">
                            <i class="bi bi-text-paragraph"></i> Description
                        </label>
                        <textarea class="form-control" id="description" name="description" rows="4" required></textarea>
                        <div class="invalid-feedback">
                            Please provide a product description.
                        </div>
                    </div>

                    <!-- Cost -->
                    <div class="col-md-6 form-group">
                        <label for="cost" class="form-label">
                            <i class="bi bi-currency-dollar"></i> Cost
                        </label>
                        <div class="input-group">
                            <span class="input-group-text">$</span>
                            <input type="number" class="form-control" id="cost" name="cost" step="0.01" min="0" required>
                        </div>
                        <div class="invalid-feedback">
                            Please provide a valid price.
                        </div>
                    </div>

                    <!-- Discount -->
                    <div class="col-md-6 form-group">
                        <label for="discount" class="form-label">
                            <i class="bi bi-percent"></i> Discount
                        </label>
                        <div class="input-group">
                            <input type="number" class="form-control" id="discount" name="discount" min="0" max="100" required>
                            <span class="input-group-text">%</span>
                        </div>
                        <div class="invalid-feedback">
                            Please provide a valid discount (0-100%).
                        </div>
                    </div>

                    <!-- Product Images -->
                    <div class="col-md-4 form-group">
                        <div class="file-upload-container">
                            <label for="productImage1" class="file-upload-label">
                                <i class="bi bi-image"></i>
                                <span>Product Image 1</span>
                                <span class="small text-muted">(Required)</span>
                            </label>
                            <input class="file-upload-input" type="file" id="productImage1" name="productImage1" accept="image/*" required>
                            <img id="preview1" class="image-preview" alt="Preview">
                        </div>
                    </div>

                    <div class="col-md-4 form-group">
                        <div class="file-upload-container">
                            <label for="productImage2" class="file-upload-label">
                                <i class="bi bi-image"></i>
                                <span>Product Image 2</span>
                                <span class="small text-muted">(Required)</span>
                            </label>
                            <input class="file-upload-input" type="file" id="productImage2" name="productImage2" accept="image/*" required>
                            <img id="preview2" class="image-preview" alt="Preview">
                        </div>
                    </div>

                    <div class="col-md-4 form-group">
                        <div class="file-upload-container">
                            <label for="productImage3" class="file-upload-label">
                                <i class="bi bi-image"></i>
                                <span>Product Image 3</span>
                                <span class="small text-muted">(Required)</span>
                            </label>
                            <input class="file-upload-input" type="file" id="productImage3" name="productImage3" accept="image/*" required>
                            <img id="preview3" class="image-preview" alt="Preview">
                        </div>
                    </div>
                </div>

                <!-- Submit Button -->
                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary btn-lg">
                        <i class="bi bi-plus-circle me-2"></i> Add Product
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />

<script>
    // Auto dismiss alerts after 5 seconds
    setTimeout(() => {
        document.querySelectorAll('.alert').forEach(alert => {
            alert.classList.add('animate__fadeOut');
            setTimeout(() => alert.remove(), 500);
        });
    }, 5000);

    // Image preview functionality
    function setupImagePreview(inputId, previewId) {
        const input = document.getElementById(inputId);
        const preview = document.getElementById(previewId);
        
        input.addEventListener('change', function() {
            if (this.files && this.files[0]) {
                const reader = new FileReader();
                
                reader.onload = function(e) {
                    preview.src = e.target.result;
                    preview.style.display = 'block';
                }
                
                reader.readAsDataURL(this.files[0]);
            }
        });
    }

    // Setup previews for all image inputs
    setupImagePreview('productImage1', 'preview1');
    setupImagePreview('productImage2', 'preview2');
    setupImagePreview('productImage3', 'preview3');

    // Form validation
    (function() {
        'use strict';
        
        // Fetch all the forms we want to apply custom Bootstrap validation styles to
        const forms = document.querySelectorAll('.needs-validation');
        
        // Loop over them and prevent submission
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                
                form.classList.add('was-validated');
            }, false);
        });
    })();
</script>

</body>
</html>