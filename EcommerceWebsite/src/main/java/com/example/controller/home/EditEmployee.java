package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.example.dao.EmployeeDAO;
import com.example.model.Employee;

/**
 * Servlet implementation class EditEmployee
 */
@WebServlet("/Admin/EditEmployee")
public class EditEmployee extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EditEmployee() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
		
		int employeeId =Integer.parseInt(request.getParameter("employeeId"));
		
		EmployeeDAO dao = new EmployeeDAO();
		Employee employee= dao.getEmployeeByEmployeeId(employeeId);
		
		if (employee == null) { // not found
			response.sendRedirect("/EcommerceWebsite/view/admin/ViewProduct.jsp?res=2");
		} else {
			// found
			HttpSession session = request.getSession();
			session.setAttribute("employee", employee);

			response.sendRedirect("/EcommerceWebsite/view/admin/EditEmployee.jsp");
		}	
		
	}

	
}
