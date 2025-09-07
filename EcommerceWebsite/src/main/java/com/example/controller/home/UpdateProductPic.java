package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;

import com.example.dao.ProductDAO;

/**
 * Servlet implementation class UpdateProductPic
 */
@WebServlet("/Admin/UpdateProductPic")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
		maxFileSize = 1024 * 1024 * 10, // 10 MB
		maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class UpdateProductPic extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UpdateProductPic() {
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
		

		int productCode = Integer.parseInt(request.getParameter("productCode"));
		int imageNo = Integer.parseInt(request.getParameter("imageNo"));

		Part filePart = request.getPart("productImage");

		// Generate a unique file name or use the original file name
		String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();

		for (Part part : request.getParts()) {
			part.write("C:\\uploads\\" + fileName);
		}

		ProductDAO dao = new ProductDAO();
		dao.updateProductPicByproductCode(productCode, fileName, imageNo);
		response.sendRedirect("/EcommerceWebsite/view/admin/ViewProducts.jsp?res=4");

	}

}
