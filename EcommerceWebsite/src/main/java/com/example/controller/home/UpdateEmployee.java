package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.example.dao.EmployeeDAO;
import com.example.model.Employee;

/**
 * Servlet implementation class UpdateEmployee
 */
@WebServlet("/Admin/UpdateEmployee")
public class UpdateEmployee extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateEmployee() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		response.setContentType("text/html");
		
		int employeeId = Integer.parseInt(request.getParameter("employeeId"));
		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String gender = request.getParameter("gender");
		String designation = request.getParameter("designation");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		int salary = Integer.parseInt(request.getParameter("salary"));
		String password = request.getParameter("password");
		
		Employee employee = new Employee();
		employee.setEmployeeId(employeeId);
		employee.setFirstName(firstName);
		employee.setLastName(lastName);
		employee.setDesignation(designation);
		employee.setMobile(mobile);
		employee.setGender(gender);
		employee.setPassword(password);
		employee.setSalary(salary);
		employee.setEmail(email);
		
		EmployeeDAO dao = new EmployeeDAO();
		boolean flag = dao.updateEmployeeByEmployeeId(employeeId, employee);
		

		if(flag == true) {
			response.sendRedirect("/EcommerceWebsite/view/admin/ViewEmployees.jsp?res=3");
		}else {
			response.sendRedirect("/EcommerceWebsite/view/admin/ViewEmployees.jsp?res=2");
		}
		
		
		
	}

}
