<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <jsp:include page="headers.jsp"/>
    <jsp:include page="Styles.jsp"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #dbeafe, #eff6ff, #f0f4ff);
            background-size: 400% 400%;
            animation: gradientMove 15s ease infinite;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        @keyframes gradientMove {
            0% {background-position: 0% 50%;}
            50% {background-position: 100% 50%;}
            100% {background-position: 0% 50%;}
        }

        .card {
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 18px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
            padding: 35px;
            transition: 0.4s ease-in-out;
            animation: fadeInUp 0.6s ease-in-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-label {
            font-weight: 600;
            color: #333;
        }

        .form-control {
            border-radius: 10px;
            padding: 10px 14px;
            border: 1px solid #cfd8dc;
            transition: 0.3s;
        }

        .form-control:focus {
            border-color: royalblue;
            box-shadow: 0 0 5px rgba(65, 105, 225, 0.3);
        }

        .btn-primary {
            background-color: royalblue;
            border-color: royalblue;
            border-radius: 10px;
            padding: 10px 20px;
            font-weight: 600;
            transition: 0.3s ease;
        }

        .btn-primary:hover {
            background-color: #2f5ce0;
            transform: scale(1.03);
        }

        .picture-upload-label {
            width: 120px;
            height: 120px;
            background: #edf2fa;
            border: 2px dashed royalblue;
            border-radius: 50%;
            position: relative;
            display: block;
            margin: auto;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .picture-upload-label:hover {
            background-color: #dce8fb;
        }

        .picture-upload-icon {
            font-size: 2.5rem;
            color: #6c757d;
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
        }

        .picture-upload-preview {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: none;
        }

        .picture-upload-input {
            display: none;
        }
    </style>
</head>
<body>

<%
    if (request.getParameter("res") != null) {
        int res = Integer.parseInt(request.getParameter("res"));
        if (res == 1) {
%>
    <div class="alert alert-success text-center w-50 mx-auto mt-3">
        <strong>Success!</strong> Customer Added.
    </div>
<%
        } else if (res == 0) {
%>
    <div class="alert alert-danger text-center w-50 mx-auto mt-3">
        <strong>Failed!</strong> Customer Not Added.
    </div>
<%
        }
    }
%>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-10 col-lg-8">
            <div class="card">
                <h3 class="text-center mb-4 text-primary">Customer Registration</h3>
                <form action="/EcommerceWebsite/AddCustomer" method="post" enctype="multipart/form-data">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="firstname" class="form-label">First Name</label>
                            <input type="text" name="firstName" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label for="lastname" class="form-label">Last Name</label>
                            <input type="text" name="lastName" class="form-control" required>
                        </div>

                        <div class="col-md-6">
                            <label for="mobile" class="form-label">Mobile Number</label>
                            <input type="text" name="mobilenumber" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label for="email" class="form-label">Email Address</label>
                            <input type="email" name="emailid" class="form-control" required>
                        </div>

                        <div class="col-md-6">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" name="password" class="form-control" required>
                        </div>

                        <div class="col-md-6 text-center mt-4">
                            <span class="form-label d-block mb-2">Profile Picture</span>
                            <input type="file" id="picture" name="profilepic" class="picture-upload-input" accept="image/*">
                            <label for="picture" class="picture-upload-label">
                                <i class="bi bi-person-circle picture-upload-icon"></i>
                                <img id="picturePreview" class="picture-upload-preview" src="#" alt="Preview">
                            </label>
                        </div>

                        <div class="col-12 text-center mt-4">
                            <button type="submit" class="btn btn-primary px-5">Register</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    document.getElementById('picture').addEventListener('change', function(event) {
        const file = event.target.files[0];
        const preview = document.getElementById('picturePreview');
        const icon = document.querySelector('.picture-upload-icon');

        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                preview.src = e.target.result;
                preview.style.display = 'block';
                icon.style.display = 'none';
            }
            reader.readAsDataURL(file);
        } else {
            preview.style.display = 'none';
            icon.style.display = 'block';
        }
    });
</script>

</body>
</html>
