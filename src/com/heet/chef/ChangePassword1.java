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
 * Servlet implementation class ChangePassword1
 */
public class ChangePassword1 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChangePassword1() {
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
		doGet(request, response);
		try{
			String password=request.getParameter("password");
			Connection connect= ConnectData.db();
			String uemail=Users.getUemail();

		PreparedStatement ps= connect.prepareStatement("UPDATE user SET upassword = ? WHERE uemail = ?");

		
	 	   ps.setString(1, password);
	 	   ps.setString(2, uemail);
	 	   int i  = ps.executeUpdate();
	 	   if(i>0)
	 	   {
	 		   response.sendRedirect("welcome3.html");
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
