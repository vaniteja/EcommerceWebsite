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


/**
 * Servlet implementation class EditEmployee
 */
@WebServlet("/Customer/EditCustomer")
public class EditCustomer extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EditCustomer() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
		
		int customerId =Integer.parseInt(request.getParameter("customerId"));
		
		CustomerDAO dao = new CustomerDAO();
		Customer customer= dao.getCustomerByCustomerId(customerId);
		
		if (customer == null) { // not found
			response.sendRedirect("/EcommerceWebsite/view/customer/CustomerDashboard.jsp?res=2");
		} else {
			// found
			HttpSession session = request.getSession();
			session.setAttribute("customer", customer);

			response.sendRedirect("/EcommerceWebsite/view/customer/CustomerDetails.jsp");
		}	
		
	}

	
}
