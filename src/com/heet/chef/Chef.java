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
 * Servlet implementation class Chef
 */
public class Chef extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Chef() {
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
		PreparedStatement ps= connect.prepareStatement("select * from chef where (email=? and password=?) and status=?");
		
	 	   ps.setString(1, email);
	 	   ps.setString(2, password);
	 	  ps.setString(3, "Approved");
	 	   ResultSet rs  = ps.executeQuery();
	 	   if(rs.next())
	 	   {
	 		   Users.setEmail(email);
	 		   response.sendRedirect("welcome2.html");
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
