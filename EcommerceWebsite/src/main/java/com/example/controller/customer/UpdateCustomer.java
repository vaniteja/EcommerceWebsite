package com.example.controller.customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.example.dao.CustomerDAO;
import com.example.dao.EmployeeDAO;
import com.example.model.Customer;

/**
 * Servlet implementation class UpdateCustomer
 */
@WebServlet("/UpdateCustomer")
public class UpdateCustomer extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateCustomer() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
response.setContentType("text/html");
		
		int CustomerId = Integer.parseInt(request.getParameter("customerId"));
		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String emailId = request.getParameter("emailId");
		String mobileNumber = request.getParameter("mobileNumber");
		String password = request.getParameter("password");
		

		Customer customer = new Customer();
		customer.setCustomerId(CustomerId);
		customer.setFirstName(firstName);
		customer.setLastName(lastName);
		customer.setMobilenumber(mobileNumber);
		customer.setPassword(password);
		customer.setEmailId(emailId);
		
		CustomerDAO dao = new CustomerDAO();
		boolean flag = dao.updateCustomerByCustomerId(CustomerId, customer);
		

		if(flag == true) {
			response.sendRedirect("/EcommerceWebsite/view/customer/CustomerDetails.jsp?res=3");
		}else {
			response.sendRedirect("/EcommerceWebsite/view/customer/CustomerDetails.jsp?res=2");
		}
		
		
		
	}

}
