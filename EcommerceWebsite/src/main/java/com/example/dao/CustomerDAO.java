package com.example.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.example.dbutil.DBConnection;
import com.example.model.Admin;
import com.example.model.Customer;
import com.example.model.Employee;

public class CustomerDAO {

	public int addCustomer(Customer customer) {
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
			String insertQuery = "insert into customers(firstName,lastName,mobilenumber,emailId,password,profilepic) values(?,?,?,?,?,?)";
			PreparedStatement pst = conn.prepareStatement(insertQuery);

			pst.setString(1, customer.getFirstName());
			pst.setString(2, customer.getLastName());
			pst.setString(3, customer.getMobilenumber());
			pst.setString(4, customer.getEmailId());
			pst.setString(5, customer.getPassword());
			pst.setString(6, customer.getProfilepic());

			System.out.println("Insert Query:" + pst.toString());
			n = pst.executeUpdate();

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return n;
	}

	// gets all Customers data
	public ArrayList<Customer> getAllCustomers() {
		ArrayList<Customer> custList = new ArrayList<Customer>();
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return custList;
			}

			// Step3
			String selectQuery = "select * from customers";
			PreparedStatement pst = conn.prepareStatement(selectQuery);
			ResultSet rs = pst.executeQuery();

			while (rs.next()) {
				Customer customer = new Customer();
				customer.setCustomerId(rs.getInt("customerId"));
				customer.setFirstName(rs.getString("firstName"));
				customer.setLastName(rs.getString("lastName"));
				customer.setMobilenumber(rs.getString("mobileNumber"));
				customer.setEmailId(rs.getString("emailId"));
				customer.setPassword(rs.getString("password"));
				customer.setProfilepic(rs.getString("profilepic"));
				customer.setRegisterdate(rs.getTimestamp("registerdate"));
				// customer object added to custList
				custList.add(customer);

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return custList;
	}

	public Customer loginValidate(Customer customer) {

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return null;
			}

			// Step3
			String selectQuery = "select * from customers where emailId=? and password=? ";
			PreparedStatement pst = conn.prepareStatement(selectQuery);
			pst.setString(1, customer.getEmailId());
			pst.setString(2, customer.getPassword());

			ResultSet rs = pst.executeQuery();

			if (rs.next()) { // user found
			    customer = new Customer();
				customer.setCustomerId(rs.getInt("customerId"));
				customer.setFirstName(rs.getString("firstName"));
				customer.setLastName(rs.getString("lastName"));
				customer.setMobilenumber(rs.getString("mobileNumber"));
				customer.setEmailId(rs.getString("emailId"));
				customer.setPassword(rs.getString("password"));
				customer.setProfilepic(rs.getString("profilepic"));
				customer.setRegisterdate(rs.getTimestamp("registerdate"));
				

				return customer;

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return null;
	}

	public Customer getCustomerByCustomerId(int customerId) {
		Customer customer = null;

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return customer;
			}

			// Step3
			String selectQuery = "select * from customers where customerId=?";

			PreparedStatement pst = conn.prepareStatement(selectQuery);
			pst.setInt(1, customerId);
			ResultSet rs = pst.executeQuery();

			if (rs.next()) {
				customer = new Customer();
				customer.setCustomerId(rs.getInt("customerId"));
				customer.setFirstName(rs.getString("firstName"));
				customer.setLastName(rs.getString("lastName"));
				customer.setMobilenumber(rs.getString("mobileNumber"));
				customer.setPassword(rs.getString("password"));
				customer.setRegisterdate(rs.getTimestamp("registerdate"));
				customer.setEmailId(rs.getString("emailId"));
				customer.setProfilepic(rs.getString("profilepic"));

				System.out.println(customer);

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return customer;

	}
	public boolean updateCustomerByCustomerId(int customerId, Customer customer) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return flag;
			}

			// Step3
			String updateQuery = "update customers set firstName=?, lastName=?,mobileNumber=?,emailId=?,password=? where customerId=?";
			PreparedStatement pst = conn.prepareStatement(updateQuery);
			
			pst.setString(1, customer.getFirstName());
			pst.setString(2, customer.getLastName());
			pst.setString(3, customer.getMobilenumber());
			pst.setString(4, customer.getEmailId());
			pst.setString(5, customer.getPassword());
			pst.setInt(6, customer.getCustomerId());
			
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
