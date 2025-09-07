package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.PrintWriter;

import com.example.dao.EmployeeDAO;
import com.example.model.Employee;

/**
 * Servlet implementation class AddEmployee
 */
@WebServlet("/AddEmployee")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
		maxFileSize = 1024 * 1024 * 10, // 10 MB
		maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class AddEmployee extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public AddEmployee() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub

		response.setContentType("text/html");
		PrintWriter pw = response.getWriter();

		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String gender = request.getParameter("gender");
		String designation = request.getParameter("designation");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		int salary = Integer.parseInt(request.getParameter("salary"));
		String password = request.getParameter("password");

		Part filePart = request.getPart("employeepic");

		// Generate a unique file name or use the original file name
		String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();

		for (Part part : request.getParts()) {
			part.write("C:\\uploads\\" + fileName);
		}

		Employee employee = new Employee();
		employee.setFirstName(firstName);
		employee.setLastName(lastName);
		employee.setDesignation(designation);
		employee.setMobile(mobile);
		employee.setGender(gender);
		employee.setPassword(password);
		employee.setSalary(salary);
		employee.setEmail(email);
		employee.setEmployeepic(fileName);

		EmployeeDAO dao = new EmployeeDAO();
		int n = dao.adEmployee(employee);
		response.sendRedirect("/EcommerceWebsite/view/admin/AddEmployee.jsp?res=" + n);

	}

}
