package com.heet.chef;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.heet.db.ConnectData;

/**
 * Servlet implementation class Admin
 */
public class Admin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Admin() {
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
			String email=request.getParameter("email");
			String password=request.getParameter("password");
			Connection connect= ConnectData.db();
		PreparedStatement ps= connect.prepareStatement("select * from admin where email=? and password=?");
		
	 	   ps.setString(1, email);
	 	   ps.setString(2, password);
	 	   ResultSet rs  = ps.executeQuery();
	 	   if(rs.next())
	 	   {
	 		   response.sendRedirect("welcome.html");
	 	   }
	 	   else
	 	   {
	 		   response.sendRedirect("error.html");
	 	   }
			  
			  
		  }
		  catch(Exception e)
		  {
			  e.printStackTrace();
		  }
	}

}
