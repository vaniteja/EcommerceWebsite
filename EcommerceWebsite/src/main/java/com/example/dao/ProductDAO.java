package com.example.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.example.dbutil.DBConnection;
import com.example.model.Product;

public class ProductDAO {

	// Add Product

	public int addProduct(Product product) {
		// DB Logic to add record into mysql
		int n = 0;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return n;
			}

			// Step3
			String insertQuery = "insert into products(categoryName,productName,description,discount,cost,productImage1,productImage2,productImage3) values(?,?,?,?,?,?,?,?)";
			PreparedStatement pst = conn.prepareStatement(insertQuery);

			pst.setString(1, product.getCategoryName());
			pst.setString(2, product.getProductName());
			pst.setString(3, product.getDescription());
			pst.setInt(4, product.getDiscount());
			pst.setInt(5, product.getCost());
			pst.setString(6, product.getProductImage1());
			pst.setString(7, product.getProductImage2());
			pst.setString(8, product.getProductImage3());

			System.out.println("Insert Query:" + pst.toString());
			n = pst.executeUpdate();

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return n;
	}

	// View Products

	public ArrayList<Product> getAllProducts() {

		ArrayList<Product> pList = new ArrayList<Product>();

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return pList;
			}

			// Step3
			String selectQuery = "select * from products";
			PreparedStatement pst = conn.prepareStatement(selectQuery);
			ResultSet rs = pst.executeQuery();

			while (rs.next()) {
				Product product = new Product();
				product.setProductCode(rs.getInt("productCode"));
				product.setCategoryName(rs.getString("categoryName"));
				product.setProductName(rs.getString("productName"));
				product.setDescription(rs.getString("description"));
				product.setCost(rs.getInt("cost"));
				product.setDiscount(rs.getInt("discount"));
				product.setProductImage1(rs.getString("productImage1"));
				product.setProductImage2(rs.getString("productImage2"));
				product.setProductImage3(rs.getString("productImage3"));

				pList.add(product);
			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return pList;

	}

	// Delete Product

	public boolean deleteProductByproductCode(int productCode) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return false;
			}

			// Step3
			String deleteQuery = "delete from products where productCode=?";
			PreparedStatement pst = conn.prepareStatement(deleteQuery);

			pst.setInt(1, productCode);

			System.out.println("Delete Query:" + pst.toString());
			int n = pst.executeUpdate();
			if (n == 0) {
				flag = false;
			} else {
				flag = true;
			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return flag;
	}

	// Update Product

	public boolean updateProductByProductCode(int productCode, Product product) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return flag;
			}

			// Step3
			String updateQuery = "update products set productCode=?,categoryName=?, productName=?,description=?,discount=?,cost=? where productCode=?";
			PreparedStatement pst = conn.prepareStatement(updateQuery);
			
			

			pst.setInt(1, product.getProductCode());
			pst.setString(2, product.getCategoryName());
			pst.setString(3, product.getProductName());
			pst.setString(4, product.getDescription());
			pst.setInt(5, product.getDiscount());
			pst.setInt(6, product.getCost());
			
			pst.setInt(7, productCode);

			System.out.println("Update Query:" + pst.toString());
			int n = pst.executeUpdate();
			if (n == 0) {
				flag = false;
			} else {
				flag = true;
			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return flag;
	}

	// get productbyproductcode

	public Product getProductByProductCode(int productCode) {
		Product product = null;

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return product;
			}

			// Step3
			String selectQuery = "select * from products where productCode=?";

			PreparedStatement pst = conn.prepareStatement(selectQuery);
			pst.setInt(1, productCode);
			ResultSet rs = pst.executeQuery();

			if (rs.next()) {
				product = new Product();
				product.setProductCode(rs.getInt("productCode"));
				product.setCategoryName(rs.getString("categoryName"));
				product.setProductName(rs.getString("productName"));
				product.setDescription(rs.getString("description"));
				product.setCost(rs.getInt("cost"));
				product.setDiscount(rs.getInt("discount"));
				product.setProductImage1(rs.getString("productImage1"));
				product.setProductImage2(rs.getString("productImage2"));
				product.setProductImage3(rs.getString("productImage3"));

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return product;

	}

	// Update Product image by productCode

	public boolean updateProductPicByproductCode(int productCode, String productImage, int imageNo) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return flag;
			}

			// Step3
			String updateQuery;
			if (imageNo == 1) {
				updateQuery = "update products set productImage1=? where productCode=?";
			} else if (imageNo == 2) {
				updateQuery = "update products set productImage2=? where productCode=?";
			} else if (imageNo == 3) {
				updateQuery = "update products set productImage3=? where productCode=?";
			}else {
				updateQuery = "update products set productImage1=? where productCode=?";
			}

		PreparedStatement pst = conn.prepareStatement(updateQuery);

			pst.setString(1, productImage);
			pst.setInt(2, productCode);

			System.out.println("Update Query:" + pst.toString());
			int n = pst.executeUpdate();
			if (n == 0) {
				flag = false;
			} else {
				flag = true;
			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return flag;
	}

}
