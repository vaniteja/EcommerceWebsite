package com.example.controller.customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Servlet implementation class AdminLogout
 */
@WebServlet("/CustomerLogout")
public class CustomerLogout extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public CustomerLogout() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Invalidate session if it exists
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // Redirect to login page with logout status
        response.sendRedirect(request.getContextPath() + "/view/customer/CustomerLogin.jsp?res=1");
    }
}
