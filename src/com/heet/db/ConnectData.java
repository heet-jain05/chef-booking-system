package com.heet.db;

import java.sql.*;

public class ConnectData {
	public static Connection connect=null;
    public static Connection db()
    {
   	 try
   	 {
   		 if(connect == null)
   		 {
   			 Class.forName("com.mysql.jdbc.Driver");
   			 connect=DriverManager.getConnection("jdbc:mysql://localhost:3306/chef", "root", "");
   			 System.out.println("Connection Established " + connect);
   		 }
   	 }
   	 catch(Exception e)
   	 {
   		 e.printStackTrace();
   	 }
   	 return connect;
    }
    
}
