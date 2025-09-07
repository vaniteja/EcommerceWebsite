package com.example.controller.customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;

import com.example.dao.CustomerDAO;
import com.example.model.Customer;

/**
 * Servlet implementation class AddCustomer
 * 
 */
@WebServlet("/AddCustomer")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
		maxFileSize = 1024 * 1024 * 10, // 10 MB
		maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class AddCustomer extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public AddCustomer() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");

		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String emailid = request.getParameter("emailid");
		String mobilenumber = request.getParameter("mobilenumber");
		String password = request.getParameter("password");
		Part filePart = request.getPart("profilepic");

		// Generate a unique file name or use the original file name
		String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();

		for (Part part : request.getParts()) {
			part.write("C:\\uploads\\" + fileName);
		}

		Customer customer = new Customer();
		customer.setFirstName(firstName);
		customer.setLastName(lastName);
		customer.setMobilenumber(mobilenumber);
		customer.setPassword(password);
		customer.setEmailId(emailid);
		customer.setProfilepic(fileName);

		CustomerDAO dao = new CustomerDAO();
		int n = dao.addCustomer(customer);
		response.sendRedirect("/EcommerceWebsite/view/home/CustomerRegister.jsp?res=" + n);

	}

}
