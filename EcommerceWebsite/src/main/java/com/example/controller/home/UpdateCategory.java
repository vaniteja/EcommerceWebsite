package com.example.controller.home;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.example.dao.CategoryDAO;

import com.example.model.Category;


/**
 * Servlet implementation class UpdateCategory
 */
@WebServlet("/Admin/UpdateCategory")
public class UpdateCategory extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateCategory() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
response.setContentType("text/html");
		
		System.out.println("categoryId: " + request.getParameter("categoryId"));
		int categoryId = Integer.parseInt(request.getParameter("categoryId"));
		String categoryName = request.getParameter("categoryName");
		//String categorypic = request.getParameter("categorypic");
		
		
		Category category = new Category();
		category.setCategoryid(categoryId);
		category.setCategoryName(categoryName);
		//category.setCategorypic(categorypic);
		
		

		CategoryDAO dao = new CategoryDAO();
		boolean flag  = dao.updateCategoryBycategoryId(categoryId, category);
		if(flag == true) {
			response.sendRedirect("/EcommerceWebsite/view/admin/ViewCategory.jsp?res=3");
		}else {
			response.sendRedirect("/EcommerceWebsite/view/admin/ViewCategory.jsp?res=2");
		}

	}
		
	}


