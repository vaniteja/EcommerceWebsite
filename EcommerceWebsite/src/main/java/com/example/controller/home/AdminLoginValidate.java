package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.example.dao.AdminDAO;
import com.example.model.Admin;

/**
 * Servlet implementation class AdminLoginValidate
 */
@WebServlet("/AdminLoginValidate")
public class AdminLoginValidate extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AdminLoginValidate() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("userRole");

        Admin admin = new Admin();
        admin.setUsername(username);
        admin.setPassword(password);
        admin.setRole(role);

        AdminDAO dao = new AdminDAO();
        Admin adminFromDB = dao.loginValidate(admin);

        if (adminFromDB == null) {
            // Invalid login, redirect to login page with error
            response.sendRedirect(request.getContextPath() + "/view/admin/AdminLogin.jsp?res=1");
        } else {
            // Valid login, create session and redirect to dashboard
            HttpSession session = request.getSession();
            session.setAttribute("admin", adminFromDB);
            response.sendRedirect(request.getContextPath() + "/view/admin/AdminDashboard.jsp");
        }
    }

    // Optional: support GET for debugging
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }
}
