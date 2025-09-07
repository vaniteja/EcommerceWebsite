<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <jsp:include page="headers.jsp" />
    <jsp:include page="Styles.jsp" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

    <style>
        :root {
            --primary: #4361ee;
            --secondary: #3f37c9;
            --accent: #4cc9f0;
            --light: #f8f9fa;
            --dark: #212529;
            --success: #4bb543;
            --error: #ff3333;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
            font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
            min-height: 100vh;
        }

        .container {
            max-width: 900px;
            margin-top: 50px;
            margin-bottom: 50px;
        }

        .card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.1);
            background: white;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }

        .card-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
            padding: 1.8rem;
            border-bottom: none;
        }

        .card-title {
            font-weight: 600;
            letter-spacing: 0.5px;
            margin-bottom: 0;
            text-align: center;
            font-size: 1.8rem;
        }

        .card-body {
            padding: 2.5rem;
        }

        .form-label {
            font-weight: 500;
            color: #495057;
            margin-bottom: 0.6rem;
            display: flex;
            align-items: center;
        }

        .form-label i {
            margin-right: 10px;
            color: var(--primary);
            font-size: 1.1rem;
        }

        .form-control, 
        .form-select {
            border: 1px solid #e0e0e0;
            border-radius: 12px;
            padding: 14px 18px;
            font-size: 1rem;
            transition: all 0.3s ease;
            box-shadow: none;
            height: auto;
        }

        .form-control:focus, 
        .form-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(67, 97, 238, 0.15);
        }

        .form-control:hover {
            background-color: rgba(67, 97, 238, 0.03);
        }

        .form-check-input {
            width: 1.2em;
            height: 1.2em;
            margin-top: 0.1em;
        }

        .form-check-label {
            margin-left: 0.5em;
            font-weight: 500;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            border: none;
            border-radius: 12px;
            padding: 14px 28px;
            font-weight: 500;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(67, 97, 238, 0.3);
            font-size: 1rem;
            width: 100%;
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(67, 97, 238, 0.4);
            background: linear-gradient(135deg, var(--secondary) 0%, var(--primary) 100%);
        }

        .file-upload-container {
            position: relative;
            margin-bottom: 1.5rem;
        }

        .file-upload-label {
            display: block;
            padding: 1.5rem;
            border: 2px dashed #e0e0e0;
            border-radius: 12px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            background-color: #f8f9fa;
        }

        .file-upload-label:hover {
            border-color: var(--primary);
            background-color: rgba(67, 97, 238, 0.05);
        }

        .file-upload-label i {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 0.8rem;
        }

        .file-upload-label span {
            display: block;
            font-size: 0.95rem;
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

        .image-preview {
            width: 100px;
            height: 100px;
            border-radius: 10px;
            object-fit: cover;
            border: 1px solid #e0e0e0;
            display: none;
            margin-top: 15px;
        }

        .alert {
            border-radius: 12px;
            padding: 1.2rem 1.8rem;
            font-weight: 500;
            border: none;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            max-width: 800px;
            margin: 20px auto;
        }

        .alert-success {
            background-color: rgba(75, 181, 67, 0.15);
            color: var(--success);
        }

        .alert-danger {
            background-color: rgba(255, 51, 51, 0.15);
            color: var(--error);
        }

        .alert i {
            margin-right: 10px;
            font-size: 1.2rem;
        }

        @media (max-width: 768px) {
            .container {
                padding-left: 15px;
                padding-right: 15px;
            }
            
            .card-body {
                padding: 1.8rem;
            }
            
            .card-title {
                font-size: 1.5rem;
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
<div class="alert alert-success animate__animated animate__fadeIn">
    <i class="bi bi-check-circle-fill"></i>
    <strong>Success!</strong> Employee has been added successfully.
</div>
<%
        } else if (res == 0) {
%>
<div class="alert alert-danger animate__animated animate__fadeIn">
    <i class="bi bi-exclamation-triangle-fill"></i>
    <strong>Error!</strong> Failed to add employee. Please try again.
</div>
<%
        }
    }
%>

<div class="container animate__animated animate__fadeIn">
    <div class="card">
        <div class="card-header">
            <h3 class="card-title"><i class="bi bi-person-plus"></i> Add New Employee</h3>
        </div>
        <div class="card-body">
            <form action="/EcommerceWebsite/AddEmployee" method="post" enctype="multipart/form-data" class="needs-validation" novalidate>
                <div class="row g-4">
                    <!-- First Name -->
                    <div class="col-md-6 form-group">
                        <label for="firstName" class="form-label">
                            <i class="bi bi-person"></i> First Name
                        </label>
                        <input type="text" class="form-control" id="firstName" name="firstName" required>
                        <div class="invalid-feedback">
                            Please provide a first name.
                        </div>
                    </div>

                    <!-- Last Name -->
                    <div class="col-md-6 form-group">
                        <label for="lastName" class="form-label">
                            <i class="bi bi-person"></i> Last Name
                        </label>
                        <input type="text" class="form-control" id="lastName" name="lastName" required>
                        <div class="invalid-feedback">
                            Please provide a last name.
                        </div>
                    </div>

                    <!-- Gender -->
                    <div class="col-12 form-group">
                        <label class="form-label">
                            <i class="bi bi-gender-ambiguous"></i> Gender
                        </label>
                        <div class="d-flex gap-4">
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="gender" id="male" value="Male" required>
                                <label class="form-check-label" for="male">Male</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="gender" id="female" value="Female">
                                <label class="form-check-label" for="female">Female</label>
                            </div>
                        </div>
                    </div>

                    <!-- Mobile -->
                    <div class="col-md-6 form-group">
                        <label for="mobile" class="form-label">
                            <i class="bi bi-phone"></i> Mobile Number
                        </label>
                        <input type="tel" class="form-control" id="mobile" name="mobile" required>
                        <div class="invalid-feedback">
                            Please provide a valid mobile number.
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="col-md-6 form-group">
                        <label for="email" class="form-label">
                            <i class="bi bi-envelope"></i> Email Address
                        </label>
                        <input type="email" class="form-control" id="email" name="email" required>
                        <div class="invalid-feedback">
                            Please provide a valid email address.
                        </div>
                    </div>

                    <!-- Designation -->
                    <div class="col-md-6 form-group">
                        <label for="designation" class="form-label">
                            <i class="bi bi-briefcase"></i> Designation
                        </label>
                        <select id="designation" name="designation" class="form-select" required>
                            <option value="" selected disabled>Choose designation</option>
                            <option>Manager</option>
                            <option>Developer</option>
                            <option>Tester</option>
                            <option>HR</option>
                            <option>Intern</option>
                        </select>
                        <div class="invalid-feedback">
                            Please select a designation.
                        </div>
                    </div>

                    <!-- Salary -->
                    <div class="col-md-6 form-group">
                        <label for="salary" class="form-label">
                            <i class="bi bi-cash"></i> Salary
                        </label>
                        <div class="input-group">
                            <span class="input-group-text">$</span>
                            <input type="number" class="form-control" id="salary" name="salary" min="0" step="0.01" required>
                        </div>
                        <div class="invalid-feedback">
                            Please provide a valid salary amount.
                        </div>
                    </div>

                    <!-- Password -->
                    <div class="col-md-6 form-group">
                        <label for="password" class="form-label">
                            <i class="bi bi-lock"></i> Password
                        </label>
                        <input type="password" class="form-control" id="password" name="password" required>
                        <div class="invalid-feedback">
                            Please provide a password.
                        </div>
                    </div>

                    <!-- Employee Picture -->
                    <div class="col-md-6 form-group">
                        <label for="employeepic" class="form-label">
                            <i class="bi bi-image"></i> Employee Picture
                        </label>
                        <div class="file-upload-container">
                            <label for="employeepic" class="file-upload-label">
                                <i class="bi bi-cloud-arrow-up"></i>
                                <span>Click to upload photo</span>
                                <span class="small text-muted">(Required)</span>
                            </label>
                            <input class="file-upload-input" type="file" id="employeepic" name="employeepic" accept="image/*" required>
                            <img id="preview" class="image-preview" alt="Preview">
                        </div>
                    </div>
                </div>

                <!-- Submit Button -->
                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-person-plus me-2"></i> Add Employee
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
    document.getElementById('employeepic').addEventListener('change', function() {
        const preview = document.getElementById('preview');
        if (this.files && this.files[0]) {
            const reader = new FileReader();
            
            reader.onload = function(e) {
                preview.src = e.target.result;
                preview.style.display = 'block';
            }
            
            reader.readAsDataURL(this.files[0]);
        }
    });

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