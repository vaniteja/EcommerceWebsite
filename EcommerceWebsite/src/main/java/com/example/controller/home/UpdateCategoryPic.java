package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;

import com.example.dao.CategoryDAO;
import com.example.dao.EmployeeDAO;

/**
 * Servlet implementation class UpdateCategoryPic
 */
@WebServlet("/Admin/UpdateCategoryPic")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
maxFileSize = 1024 * 1024 * 10, // 10 MB
maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class UpdateCategoryPic extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UpdateCategoryPic() {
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
		

		int categoryId = Integer.parseInt(request.getParameter("categoryId"));

		// image upload
		/* Receive file uploaded to the Servlet from the HTML5 form */
		Part filePart = request.getPart("categorypic");

		// Generate a unique file name or use the original file name
		String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();

		for (Part part : request.getParts()) {
			part.write("C:\\uploads\\" + fileName);
		}
		CategoryDAO dao = new CategoryDAO();
		dao.updateCategorytPicBycategoryId(categoryId, fileName);
		response.sendRedirect("/EcommerceWebsite/view/admin/ViewCategory.jsp?res=4");
	}

}