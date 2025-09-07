package com.example.dao;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.example.dbutil.DBConnection;
import com.example.model.Admin;
import com.example.model.Employee;


public class EmployeeDAO {

	// Add Product

	public int adEmployee(Employee employee) {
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
			String insertQuery = "insert into employees(firstName,lastName,gender,mobile,email,designation,salary,password,employeepic) values(?,?,?,?,?,?,?,?,?)";
			PreparedStatement pst = conn.prepareStatement(insertQuery);

			pst.setString(1, employee.getFirstName());
			pst.setString(2, employee.getLastName());
			pst.setString(3, employee.getGender());
			pst.setString(4, employee.getMobile());
			pst.setString(5, employee.getEmail());
			pst.setString(6, employee.getDesignation());
			pst.setInt(7, employee.getSalary());
			pst.setString(8, employee.getPassword());
			pst.setString(9, employee.getEmployeepic());

			System.out.println("Insert Query:" + pst.toString());
			n = pst.executeUpdate();

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return n;
	}

	// gets all employees data
	public ArrayList<Employee> getAllEmployees() {
		ArrayList<Employee> empList = new ArrayList<Employee>();
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return empList;
			}

			// Step3
			String selectQuery = "select * from employees";
			PreparedStatement pst = conn.prepareStatement(selectQuery);
			ResultSet rs = pst.executeQuery();

			while (rs.next()) {
				Employee employee = new Employee();
				employee.setEmployeeId(rs.getInt("employeeId"));
				employee.setFirstName(rs.getString("firstName"));
				employee.setLastName(rs.getString("lastName"));
				employee.setGender(rs.getString("gender"));
				employee.setMobile(rs.getString("mobile"));
				employee.setEmail(rs.getString("email"));
				employee.setDesignation(rs.getString("designation"));
				employee.setSalary(rs.getInt("salary"));
				employee.setPassword(rs.getString("password"));
				employee.setEmployeepic(rs.getString("employeepic"));
				// employee object added to list
				empList.add(employee);

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return empList;
	}

	// get Employee by employeeId

	public Employee getEmployeeByEmployeeId(int employeeId) {
		Employee employee = null;

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return employee;
			}

			// Step3
			String selectQuery = "select * from employees where employeeId=?";
			

			PreparedStatement pst = conn.prepareStatement(selectQuery);
			pst.setInt(1, employeeId);
			ResultSet rs = pst.executeQuery();

			if (rs.next()) {
				employee = new Employee();
				employee.setEmployeeId(rs.getInt("employeeId"));
				employee.setFirstName(rs.getString("firstName"));
				employee.setLastName(rs.getString("lastName"));
				employee.setDesignation(rs.getString("designation"));
				employee.setMobile(rs.getString("mobile"));
				employee.setGender(rs.getString("gender"));
				employee.setPassword(rs.getString("password"));
				employee.setSalary(rs.getInt("salary"));
				employee.setEmail(rs.getString("email"));
				employee.setEmployeepic(rs.getString("employeepic"));
				
				System.out.println(employee);

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return employee;

	}

	//Update Employee
	
	public boolean updateEmployeeByEmployeeId(int employeeId, Employee employee) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return flag;
			}

			// Step3
			String updateQuery = "update employees set employeeId=?,firstName=?, lastName=?,gender=?,mobile=?,designation=?,email=?,salary=?,password=? where employeeId=?";
			PreparedStatement pst = conn.prepareStatement(updateQuery);

			pst.setInt(1, employee.getEmployeeId());
			pst.setString(2, employee.getFirstName());
			pst.setString(3, employee.getLastName());
			pst.setString(4, employee.getGender());
			pst.setString(5, employee.getMobile());
			pst.setString(6, employee.getDesignation());
			pst.setString(7, employee.getEmail());
			pst.setInt(8, employee.getSalary());
			pst.setString(9, employee.getPassword());
			pst.setInt(10, employee.getEmployeeId());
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
	
	//Delete Employee
	
	
	public boolean deleteEmployeeByEmployeeId(int employeeId) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
				if(conn == null){
					System.out.println("DBError: ");
					return false;
				}

			// Step3
			String deleteQuery = "delete from employees where employeeId=?";
			PreparedStatement pst = conn.prepareStatement(deleteQuery);
			
			pst.setInt(1, employeeId);
			
			
			System.out.println("Delete Query:" + pst.toString());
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
	
	public boolean updateEmployeePicByEmpno(int employeeId, String employeepic) {
		boolean flag = false;
		try {
			// step1
			Connection conn = DBConnection.getConnection();
				if(conn == null){
					System.out.println("DBError: ");
					return flag;
				}

			// Step3
			String updateQuery = "update employees set employeepic=? where employeeId=?";
			PreparedStatement pst = conn.prepareStatement(updateQuery);
			
			pst.setString(1, employeepic);
			pst.setInt(2, employeeId);
			
			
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
	
	public Employee loginValidate(Employee employee) {

		try {
			// step1
			Connection conn = DBConnection.getConnection();
			if (conn == null) {
				System.out.println("DBError: ");
				return null;
			}

			// Step3
			String selectQuery = "select * from employees where email=? and password=? and designation =? ";
			PreparedStatement pst = conn.prepareStatement(selectQuery);
			pst.setString(1, employee.getEmail());
			pst.setString(2, employee.getPassword());
			pst.setString(3, employee.getDesignation());
			
			ResultSet rs = pst.executeQuery();

			if (rs.next()) { // user found

				return employee;

			}

			pst.close();
			conn.close();

		} catch (Exception ee) {
			System.out.println("Error: " + ee);
		}

		return null;
	}

	
	

}
