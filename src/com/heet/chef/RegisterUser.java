package com.heet.chef;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.heet.db.ConnectData;

/**
 * Servlet implementation class RegisterUser
 */
public class RegisterUser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterUser() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	
		
		try{
			// Getting form data
	        String name = request.getParameter("name");
	        String uemail = request.getParameter("uemail");
	        String gender = request.getParameter("gender");
	        String phone = request.getParameter("phone");
	        String upassword = request.getParameter("upassword");

	        // Create database connection
	        Connection connect = ConnectData.db();
	        
	        // Check if the connection is null
	        if (connect == null) {
	            System.out.println("Database connection failed");
	            response.sendRedirect("register.html");
	            return;
	        }

	        // Query to insert user data (uid is auto-incremented)
	        String query = "INSERT INTO user (name, uemail, gender, phone, upassword) VALUES (?, ?, ?, ?, ?)";
	        PreparedStatement ps = connect.prepareStatement(query);

	        // Set values in prepared statement
	        ps.setString(1, name);
	        ps.setString(2, uemail);
	        ps.setString(3, gender);
	        ps.setString(4, phone);
	        ps.setString(5, upassword);

	        // Execute the query
	        int i = ps.executeUpdate();
	        if (i > 0) {
	            response.sendRedirect("users_login.html");  // Redirect to login page after successful registration
	        } else {
	            response.sendRedirect("register.html");  // Stay on the register page if something goes wrong
	        }

	        // Closing resources
	        
	       

	    } catch (Exception e) {
	        e.printStackTrace();
	        response.sendRedirect("register.html");  // Optional: Redirect to the register page in case of an error
	    }
	}
}

