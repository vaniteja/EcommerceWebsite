package com.example.controller.employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.example.dao.CustomerDAO;
import com.example.dao.EmployeeDAO;
import com.example.model.Customer;
import com.example.model.Employee;

/**
 * Servlet implementation class EmployeeLoginValidate
 */
@WebServlet("/EmployeeLoginValidate")
public class EmployeeLoginValidate extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EmployeeLoginValidate() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String email = request.getParameter("email");
		String Designation = request.getParameter("designation");
		String password = request.getParameter("password");
		
		
		Employee employee = new Employee();
		employee.setPassword(password);
		employee.setEmail(email);
		employee.setDesignation(Designation);
		
		
		
		
	EmployeeDAO dao = new EmployeeDAO();
	
		Employee employee_new = dao.loginValidate(employee);
		if(employee_new == null) {  //user not found
			response.sendRedirect("/EcommerceWebsite/view/employee/EmployeeLogin.jsp?res=0");
		}else { //found
			HttpSession session = request.getSession();
			session.setAttribute("employee1", employee_new);
			response.sendRedirect("/EcommerceWebsite/view/employee/EmployeeDashboard.jsp");
		}
	}

}
