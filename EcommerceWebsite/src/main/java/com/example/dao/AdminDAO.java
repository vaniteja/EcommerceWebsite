package com.example.dao;

import java.sql.Connection;


import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.example.dbutil.DBConnection;
import com.example.model.Admin;

import com.example.model.Product;

public class AdminDAO {
	public Admin loginValidate(Admin admin) {

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return null;
			}

			// Step3
			String selectQuery = "select * from admin where username=? and password=? and role=?  ";
			PreparedStatement pst = conn.prepareStatement(selectQuery);
			pst.setString(1, admin.getUsername());
			pst.setString(2, admin.getPassword());
			pst.setString(3, admin.getRole());

			ResultSet rs = pst.executeQuery();

			if (rs.next()) { // user found

				return admin;

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return null;
	}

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
			String insertQuery = "insert into products(productName,categoryName,description,cost,discount,productImage1) values(?,?,?,?,?,?)";
			PreparedStatement pst = conn.prepareStatement(insertQuery);

			pst.setString(1, product.getProductName());
			pst.setString(2, product.getCategoryName());
			pst.setString(3, product.getDescription());
			pst.setInt(4, product.getCost());
			pst.setInt(5, product.getDiscount());
			pst.setString(6, product.getProductImage1());

			System.out.println("Insert Query:" + pst.toString());
			n = pst.executeUpdate();

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return n;
	}

}
