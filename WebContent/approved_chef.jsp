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
    String cid = request.getParameter("cid");
      Users.setCid(cid);
    if (cid != null && !cid.isEmpty()) {
        try {
            Connection connect = ConnectData.db();
            PreparedStatement ps = connect.prepareStatement("UPDATE CHEF SET STATUS='APPROVED' where cid=?");
            ps.setString(1, cid);
            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<script>alert('CHEF APPROVED SUCCESSFULLY');</script>");
                response.sendRedirect("welcome.html");
            } else {
                out.println("<script>alert('Failed to APPROVE CHEF.');</script>");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            out.println("<script>alert('An error occurred. Please try again later.');</script>");
        }
    }

%>
</body>
</html>