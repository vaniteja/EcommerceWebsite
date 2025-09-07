package com.example.controller.customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.example.dao.CartDAO;

/**
 * Servlet implementation class deleteCartItem
 */
@WebServlet("/deleteCartItem")
public class deleteCartItem extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public deleteCartItem() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	
		int cartId = Integer.parseInt(request.getParameter("cartId"));
		CartDAO dao = new CartDAO();
		boolean flag = dao.deleteCartBycartId(cartId);
		if(flag == true) {
			response.sendRedirect("/EcommerceWebsite/view/customer/showCart.jsp?res=1");
		}else {
			response.sendRedirect("/EcommerceWebsite/view/customer/showCart.jsp?res=0");
			
		}
		
	
	}

	

}
