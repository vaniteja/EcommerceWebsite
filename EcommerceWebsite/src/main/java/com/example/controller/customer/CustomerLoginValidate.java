package com.example.controller.customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.example.dao.CustomerDAO;
import com.example.model.Customer;

@WebServlet("/CustomerLoginValidate")
public class CustomerLoginValidate extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String emailid = request.getParameter("emailid");
		String password = request.getParameter("password");

		CustomerDAO dao = new CustomerDAO();
		Customer customer = new Customer();
		customer.setEmailId(emailid);
		customer.setPassword(password);

		Customer customer_new = dao.loginValidate(customer);

		if (customer_new == null) {
			// Login failed
			response.sendRedirect(request.getContextPath() + "/view/customer/CustomerLogin.jsp?res=0");
		} else {
			// Login success
			HttpSession session = request.getSession();
			session.setAttribute("customer", customer_new);


			System.out.println("Login Success: Session set with customer " + customer_new.getEmailId());

			// Redirect to dashboard
			response.sendRedirect("/EcommerceWebsite/view/home/index.jsp");
		}
	}
}
