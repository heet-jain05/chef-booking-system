<%@page import="java.sql.*"%>
<%@page import="com.heet.db.*" %>
<%@page import="com.heet.chef.*" %>
<%@page import="java.time.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Results</title>
<link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
<style>
    /* Add any additional styles specific to this page if needed */
    body {
        font-family: 'Roboto Condensed', sans-serif;
        background-image: url('images/restaurant.jpg'); /* Adjust the path and file extension according to your image */
        background-size: cover; /* Ensures the image covers the entire background */
        background-position: center center; /* Centers the image */
        background-repeat: no-repeat; /* Prevents the image from repeating */
        min-height: 100vh; /* Ensures the page covers the full viewport height */
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .container {
        background: rgba(255, 255, 255, 0.8); /* Semi-transparent white background for form */
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1); /* Drop shadow */
        max-width: 500px; /* Limit width of the form */
    }
    h2 {
        text-align: center;
        margin-bottom: 20px;
    }
    .footer {
        position: fixed;
        bottom: 0;
        width: 100%;
        background-color: #7df9ff;
        text-align: center;
        padding: 10px 0;
        left: 0; /* Initially set to left */
        transition: left 0.3s ease; /* Smooth transition for left property */
    }
</style>
</head>
<body>
    <div class="container">
        <h2>Bookings for Date: <%= request.getParameter("bookingDate") %></h2>
        <div class="bs-example widget-shadow" data-example-id="hoverable-table"> 
            <h4> Chef Details</h4>
            <table class="table">
                <thead>
                    <tr>
                        <th>Sr. No.</th>
                        <th>Booking Id</th>
                        <th>User Id</th>
                        <th>Booking Date</th>
                        <th>Booking Time</th>
                        <th>Status </th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    try {
                        String bookingDate = request.getParameter("bookingDate");
                        Connection connect = ConnectData.db();
                        PreparedStatement ps = connect.prepareStatement("SELECT * FROM bookings WHERE  bdate = ?");
                        
                        ps.setString(1, bookingDate);
                        
                        ResultSet rs = ps.executeQuery();
                        int srNo = 1;
                        while (rs.next()) {
                    %>
                    <tr>
                        <td><%= srNo++ %></td>
                        <td><%= rs.getString("bid") %></td>
                        <td><%= rs.getString("userid") %></td>
                        <td><%= rs.getString("bdate") %></td>
                        <td><%= rs.getString("btime") %></td>
                         <td><%= rs.getString("status") %></td>
                    </tr>
                    <% 
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                    %>
                </tbody>
            </table>
        </div>
        <a href="viewBookingsDate.jsp" class="btn btn-default">Back to Search</a>
    </div>
     <div class="footer">
        <h4>&copy; 2024 BOOK MY CHEF. All Rights Reserved | Design By Heet Jain </h4>
    </div>
</body>
</html>
