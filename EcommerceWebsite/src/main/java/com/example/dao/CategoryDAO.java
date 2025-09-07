package com.example.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.example.dbutil.DBConnection;
import com.example.model.Category;


public class CategoryDAO {

	public int addCategory(Category category) {
		int n = 0;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return n;
			}
			String insertQuery = "insert into category (categoryName,categorypic) values(?,?)";
			PreparedStatement pst = conn.prepareStatement(insertQuery);

			pst.setString(1, category.getCategoryName());
			pst.setString(2, category.getCategorypic());

			System.out.println("Insert Query:" + pst.toString());
			n = pst.executeUpdate();

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}
		return n;
	}

	public ArrayList<Category> getAllCategories() {

		ArrayList<Category> pList = new ArrayList<Category>();

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return pList;
			}

			// Step3
			String selectQuery = "select * from category";
			PreparedStatement pst = conn.prepareStatement(selectQuery);
			ResultSet rs = pst.executeQuery();

			while (rs.next()) {
				Category category = new Category();

				category.setCategoryName(rs.getString("categoryName"));
				category.setCategoryid(rs.getInt("categoryId"));
				category.setCategorypic(rs.getString("categorypic"));

				pList.add(category);
			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return pList;

	}
	// Delete Category

	public boolean deleteCategoryBycategoryId(int categoryId) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return false;
			}

			// Step3
			String deleteQuery = "delete from category where categoryId=?";
			PreparedStatement pst = conn.prepareStatement(deleteQuery);

			pst.setInt(1, categoryId);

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

	// Update Category

	public boolean updateCategoryBycategoryId(int categoryId, Category category) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return flag;
			}

			// Step3
			String updateQuery = "update category set categoryName=? where categoryId=?";
			PreparedStatement pst = conn.prepareStatement(updateQuery);

			pst.setString(1, category.getCategoryName());
			pst.setInt(2, categoryId);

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

	// get Category by CategoryId
	public Category CategoryByCategoryId(int categoryId) {
		Category category = null;

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return category;
			}

			// Step3
			String selectQuery = "select * from category where categoryId=?";

			PreparedStatement pst = conn.prepareStatement(selectQuery);
			pst.setInt(1, categoryId);
			ResultSet rs = pst.executeQuery();

			if (rs.next()) {
				category = new Category();
				category.setCategoryid(rs.getInt("categoryId"));
				category.setCategoryName(rs.getString("categoryName"));
				category.setCategorypic(rs.getString("categorypic"));
				

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return category;

	}
	//Update Product image by productCode
	
			public boolean updateCategorytPicBycategoryId(int categoryId, String categorypic ) {
				boolean flag = false;
				try {
					// step1
					Connection conn = DBConnection.getConnection();
						if(conn == null){
							System.out.println("DBError: ");
							return flag;
						}

					// Step3
					String updateQuery = "update category set categorypic=? where categoryId=?";
					PreparedStatement pst = conn.prepareStatement(updateQuery);
					
					
					pst.setString(1, categorypic);
					pst.setInt(2, categoryId);
					
					
					
					System.out.println("Update Query:" + pst.toString());
					int n = pst.executeUpdate();
					if(n==0) {
						flag = false;
					}else {
						flag = true;
					}
					
					pst.close();
					conn.close();
					
					
				}catch(Exception ee) {
					System.out.println("Error: " + ee);
				}
				
				return flag;
			}


}
