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
 * Servlet implementation class RegisterChef
 */
public class RegisterChef extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterChef() {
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
		int cid=0;
		String cname= request.getParameter("cname");
		String cspeciality=request.getParameter("cspeciality");
		String openTime=request.getParameter("openTime");
		String closeTime=request.getParameter("closeTime");
		String address=request.getParameter("address");
		String area=request.getParameter("area");
		String city=request.getParameter("city");
		String pincode=request.getParameter("pincode");
		String contact=request.getParameter("contact");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		
	Connection connect= ConnectData.db();
 PreparedStatement ps= connect.prepareStatement("insert into chef values(?,?,?,?,?,?,?,?,?,?,?,?,?)");
	   ps.setInt(1,cid);
	   ps.setString(2,cname);
	   ps.setString(3, cspeciality);
	   ps.setString(4, openTime);
	   ps.setString(5, closeTime);
	   ps.setString(6, address);
	   ps.setString(7, area);
	   ps.setString(8, city);
	   ps.setString(9, pincode);
	   ps.setString(10, contact);
	   ps.setString(11, email);
	   ps.setString(12, password);
	   ps.setString(13, "pending");
	   int i= ps.executeUpdate();
	   if(i >0)
	   {
		  response.sendRedirect("index.html");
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
