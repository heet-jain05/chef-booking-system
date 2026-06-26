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
 * Servlet implementation class Book
 */
public class Book extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Book() {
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
			int bid=0;
			String uemail=Users.getUemail();
			String email=request.getParameter("email");
			String bdetails= request.getParameter("bookingDetails");
			String uid=request.getParameter("UserId");
			String cid=request.getParameter("chefId");
			String bdate=request.getParameter("bookingDate");
			String btime=request.getParameter("bookingTime");
			
		Connection connect= ConnectData.db();
	 PreparedStatement ps= connect.prepareStatement("insert into bookings values(?,?,?,?,?,?,?,?,?)");
		   ps.setInt(1,bid);
		   ps.setString(2,uid);
		   ps.setString(3, uemail);
		   ps.setString(4, cid);
		   ps.setString(5, email);
		   ps.setString(6, bdetails);
		   ps.setString(7, bdate);
		   ps.setString(8, btime);
		   ps.setString(9, "pending");
		   int i= ps.executeUpdate();
		   if(i >0)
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

