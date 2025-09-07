<!DOCTYPE html>
<%@page import="com.example.model.Product"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.model.Customer"%>
<%@page import="com.example.dao.ProductDAO"%>
<%@page import="com.example.model.Cart"%>
<html lang="en">
<head>
    <!-- Include your header and styles -->
    <jsp:include page="headers.jsp"/>
    
    <style>
        body {
            background-color: #f1f3f5;
        }

        .cart-container {
            margin-top: 60px;
        }

        .cart-card {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            padding: 25px;
            margin-bottom: 30px;
            animation: fadeInUp 0.8s ease-in-out;
        }

        .product-img {
            width: 100%;
            max-width: 120px;
            height: auto;
            border-radius: 10px;
            object-fit: cover;
        }

        .product-title {
            font-size: 1.4rem;
            font-weight: 600;
            color: #212529;
        }

        .product-price {
            font-size: 1.3rem;
            color: #0d6efd;
            font-weight: 600;
        }

        .quantity-selector {
            width: 90px;
        }

        .btn-checkout {
            background-color: #198754;
            color: white;
            font-weight: 500;
            transition: all 0.3s ease-in-out;
        }

        .btn-checkout:hover {
            background-color: #157347;
        }

        @keyframes fadeInUp {
            from {
                transform: translateY(30px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .empty-cart {
            text-align: center;
            padding: 60px;
            font-size: 1.4rem;
            color: #6c757d;
        }
    </style>
</head>
<body>
<%
Cart cart = (Cart) session.getAttribute("cart");
Customer customer = (Customer) session.getAttribute("customer");


if (cart == null ) {
    response.sendRedirect("Login.jsp"); // Or appropriate fallback
    return;
}

ProductDAO dao = new ProductDAO();
ArrayList<Product> pList = dao.getAllProducts();
%>

<div class="container cart-container">
    <div class="row">
        <%
        if (pList == null || pList.isEmpty()) {
        %>
            <div class="empty-cart">🛒 Your cart is empty. Start shopping now!</div>
        <%
        } else {
            for (Product product : pList) {
                if (cart.getCustomerId() == customer.getCustomerId()) {
                    int cost = product.getCost();
                    int discount = product.getDiscount();
                    int discountedPrice = cost - (cost * discount / 100);
        %>
            <div class="col-lg-8 offset-lg-2">
                <div class="cart-card d-flex align-items-center justify-content-between">
                    <div class="d-flex align-items-center">
                        <img src="/uploads/<%=product.getProductImage1()%>" class="product-img me-4" alt="Product">
                        <div>
                            <div class="product-title mb-1"><%=product.getProductName()%></div>
                            <div class="text-muted small mb-2"><%=product.getCategoryName() %></div>
                            <div class="product-price mb-2">₹ <%= discountedPrice %></div>
                            <div class="d-flex align-items-center">
                                <label class="me-2">Qty:</label>
                                <select class="form-select quantity-selector me-3">
                                    <option selected>1</option>
                                    <option>2</option>
                                    <option>3</option>
                                </select>
                                <span class="text-muted text-decoration-line-through">₹<%=product.getCost()%></span>
                                <span class="badge bg-danger ms-2"><%=product.getDiscount()%>% off</span>
                            </div>
                        </div>
                    </div>
                    <form action="RemoveFromCart" method="post">
                        <input type="hidden" name="productName" value="<%=product.getProductName() %>">
                        <button class="btn btn-sm btn-outline-danger">
                            <i class="fas fa-trash-alt me-1"></i>Remove
                        </button>
                    </form>
                </div>

                <div class="text-end mt-4">
                    <button class="btn btn-lg btn-checkout">
                        <i class="fas fa-credit-card me-2"></i>Proceed to Checkout
                    </button>
                </div>
            </div>
        <%
                }
            }
        }
        %>
    </div>
</div>

</body>
</html>
