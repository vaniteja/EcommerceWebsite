package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;

import com.example.dao.CategoryDAO;
import com.example.model.Category;

@WebServlet("/AddCategory")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
    maxFileSize = 1024 * 1024 * 10,       // 10 MB
    maxRequestSize = 1024 * 1024 * 100    // 100 MB
)
public class AddCategory extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddCategory() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        response.setContentType("text/html");

        String categoryName = request.getParameter("categoryName");

        Part filePart = request.getPart("categorypic");
        String fileName = filePart.getSubmittedFileName();
        String savedFileName = null;

        if (fileName != null && !fileName.isEmpty()) {
            // Generate unique file name
            savedFileName = System.currentTimeMillis() + "_" + fileName;
            String uploadPath = "C:\\uploads\\";
            filePart.write(uploadPath + savedFileName);
        }

        // Create category object
        Category category = new Category();
        category.setCategoryName(categoryName);
        category.setCategorypic(savedFileName); // can be null if no image uploaded

        // Save to DB
        CategoryDAO dao = new CategoryDAO();
        int result = dao.addCategory(category);

        // Redirect with result
        response.sendRedirect("/EcommerceWebsite/view/admin/AddCategory.jsp?res=" + result);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }
}
