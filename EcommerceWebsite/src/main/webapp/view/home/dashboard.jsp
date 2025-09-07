<%@page import="com.example.model.Customer"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.CustomerDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="headers.jsp"/>
  
  <!-- Add this new style for the navbar -->
  <style>
    .navbar-custom {
      background: linear-gradient(135deg, #6e8efb, #a777e3);
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
      padding: 0.8rem 1rem;
    }
    
    .navbar-brand-custom {
      color: white;
      font-weight: 700;
      font-size: 1.5rem;
      letter-spacing: 1px;
      text-shadow: 1px 1px 2px rgba(0,0,0,0.1);
    }
    
    .navbar-brand-custom:hover {
      color: #f8f9fa;
      text-decoration: none;
    }
    
    .nav-link-custom {
      color: rgba(255,255,255,0.9);
      padding: 0.5rem 1rem;
      margin: 0 0.2rem;
      border-radius: 4px;
      transition: all 0.3s ease;
    }
    
    .nav-link-custom:hover {
      color: white;
      background-color: rgba(255,255,255,0.15);
      text-decoration: none;
    }
    
    .navbar-toggler-custom {
      border-color: rgba(255,255,255,0.5);
    }
    
    .navbar-toggler-icon-custom {
      background-image: url("data:image/svg+xml,%3csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3e%3cpath stroke='rgba(255, 255, 255, 0.8)' stroke-width='2' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
    }
  </style>
</head>
<body>
  <!-- Add this navbar at the top of your body -->
  <nav class="navbar navbar-expand-lg navbar-custom sticky-top">
    <div class="container-fluid">
      <a class="navbar-brand navbar-brand-custom" href="/EcommerceWebsite">
        <i class="fas fa-shopping-bag me-2"></i>EcommerceWebsite
      </a>
      <button class="navbar-toggler navbar-toggler-custom" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
        <span class="navbar-toggler-icon navbar-toggler-icon-custom"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
          <li class="nav-item">
            <a class="nav-link nav-link-custom active" href="/EcommerceWebsite">
              <i class="fas fa-home me-1"></i> Home
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link nav-link-custom" href="/EcommerceWebsite/products">
              <i class="fas fa-box-open me-1"></i> Products
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link nav-link-custom" href="/EcommerceWebsite/categories">
              <i class="fas fa-list me-1"></i> Categories
            </a>
          </li>
        </ul>
        <div class="d-flex">
          <a href="/EcommerceWebsite/cart" class="btn btn-outline-light me-2">
            <i class="fas fa-shopping-cart"></i>
            <span class="badge bg-danger ms-1">3</span>
          </a>
        </div>
      </div>
    </div>
  </nav>

  <!-- Rest of your existing code -->
  <%
    //JDBC code to show employee records
    CustomerDAO dao = new CustomerDAO();
    ArrayList<Customer> cuList = dao.getAllCustomers();
  %>
  <% for (Customer cust : cuList) { %>
    <div class="sidebar">
      <!-- Rest of your existing sidebar code -->
    </div>
  <% } %>
  
  <!-- Rest of your existing main content -->