package com.example.controller.home;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/view/admin/*")  // Filter all admin pages
public class AdminAuthenticationFilter extends HttpFilter implements Filter {

    private static final long serialVersionUID = 1L;

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        // Get the current URI
        String uri = req.getRequestURI();

        // Allow access to login page and login validation servlet
        if (uri.endsWith("AdminLogin.jsp") || uri.endsWith("AdminLoginValidate")) {
            chain.doFilter(request, response);
            return;
        }

        // Check if admin is logged in
        HttpSession session = req.getSession(false);
        Object adminObj = (session != null) ? session.getAttribute("admin") : null;

        if (adminObj == null) {
            // Not logged in, redirect to login page
            res.sendRedirect(req.getContextPath() + "/view/admin/AdminLogin.jsp");
        } else {
            // Logged in, allow request
            chain.doFilter(request, response);
        }
    }

    @Override
    public void init(FilterConfig fConfig) throws ServletException {
        // No init config needed
    }

    @Override
    public void destroy() {
        // No resources to clean up
    }
}
