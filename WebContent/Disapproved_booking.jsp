
<%@page import="java.sql.*"%>
<%@page import="com.heet.db.*" %>
<%@page import="com.heet.chef.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
    String bid = request.getParameter("bid");
    if (bid != null && !bid.isEmpty()) {
        try {
            Connection connect = ConnectData.db();
            PreparedStatement ps = connect.prepareStatement("UPDATE bookings SET status ='DISAPPROVED' where bid=?");
            ps.setString(1, bid);
            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<script>alert('BOOKING DISAPPROVED SUCCESSFULLY');</script>");
                response.sendRedirect("welcome2.html");
            } else {
                out.println("<script>alert('Failed to DISAPPROVE BOOKING.');</script>");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            out.println("<script>alert('An error occurred. Please try again later.');</script>");
        }
    }

%>
</body>
</html>
