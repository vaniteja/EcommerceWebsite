package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;

import com.example.dao.ProductDAO;
import com.example.model.Product;

@WebServlet("/AddProduct")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
    maxFileSize = 1024 * 1024 * 10,       // 10 MB
    maxRequestSize = 1024 * 1024 * 100    // 100 MB
)
public class AddProduct extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddProduct() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        response.setContentType("text/html");

        // Get form fields
        String productName = request.getParameter("productName");
        String categoryName = request.getParameter("categoryName");
        String description = request.getParameter("description");
        String costStr = request.getParameter("cost");
        String discountStr = request.getParameter("discount");

        int cost = 0;
        int discount = 0;

        try {
            if (costStr != null && !costStr.trim().isEmpty()) {
                cost = Integer.parseInt(costStr);
            }
            if (discountStr != null && !discountStr.trim().isEmpty()) {
                discount = Integer.parseInt(discountStr);
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("/EcommerceWebsite/view/admin/AddProducts.jsp?res=0");
            return;
        }

        // Handle file uploads
        Part filePart1 = request.getPart("productImage1");
        Part filePart2 = request.getPart("productImage2");
        Part filePart3 = request.getPart("productImage3");

        String uploadPath = "C:\\uploads\\"; // Ensure this path exists and is writable

        String filename1 = System.currentTimeMillis() + "_" + filePart1.getSubmittedFileName();
        String filename2 = System.currentTimeMillis() + "_" + filePart2.getSubmittedFileName();
        String filename3 = System.currentTimeMillis() + "_" + filePart3.getSubmittedFileName();

        try {
            filePart1.write(uploadPath + filename1);
            filePart2.write(uploadPath + filename2);
            filePart3.write(uploadPath + filename3);
        } catch (IOException e) {
            e.printStackTrace();
            response.sendRedirect("/EcommerceWebsite/view/admin/AddProducts.jsp?res=0");
            return;
        }

        // Create product object and set properties
        Product product = new Product();
        product.setProductName(productName);
        product.setCategoryName(categoryName);
        product.setDescription(description);
        product.setCost(cost);
        product.setDiscount(discount);
        product.setProductImage1(filename1);
        product.setProductImage2(filename2);
        product.setProductImage3(filename3);

        // Save to DB
        ProductDAO dao = new ProductDAO();
        int result = dao.addProduct(product);

        // Redirect with status
        response.sendRedirect("/EcommerceWebsite/view/admin/AddProducts.jsp?res=" + result);
    }
}
