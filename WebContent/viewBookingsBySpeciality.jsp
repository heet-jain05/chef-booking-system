<%@page import="java.sql.*"%>
<%@page import="com.heet.db.*" %>
<%@page import="com.heet.chef.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Bookings by Chef Speciality</title>
    <style>
        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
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
            max-width: 800px; /* Adjust width as needed */
            margin: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .back-button {
            margin-top: 20px;
            text-align: center;
        }
        .back-button a {
            display: inline-block;
            padding: 10px 20px;
            background-color: #337ab7;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
        }
        .back-button a:hover {
            background-color: #286090;
        }
        .footer {
            position: fixed;
            bottom: 0;
            width: 100%;
            background-color: #7df9ff;
            text-align: center;
            padding: 10px 0;
            left: 0;
            transition: left 0.3s ease;
        }
    </style>
</head>
<body>

<div class="container">
    <%
        String speciality = request.getParameter("speciality");

        // Check if speciality parameter is provided
        if (speciality != null && !speciality.isEmpty()) {
            Connection connect = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;

            try {
                // Establish database connection
                connect = ConnectData.db();

                // Prepare SQL statement
                String sql = "SELECT * FROM chef WHERE cspeciality LIKE ? AND status='APPROVED'";
                stmt = connect.prepareStatement(sql);
                stmt.setString(1, "%" + speciality + "%");

                // Execute query
                rs = stmt.executeQuery();

                // Display results in a table
                out.println("<h2>Bookings for Chef Speciality: " + speciality + "</h2>");
                out.println("<table>");
                out.println("<tr><th>Chef Id</th><th>Chef Name</th><th>Chef Speciality</th><th>Open Time</th><th>Close Time</th><th>City</th><th>Contact</th><th>Email</th><th>Action</th></tr>");
                while (rs.next()) {
                    out.println("<tr>");
                    out.println("<td>" + rs.getInt("cid") + "</td>");
                    out.println("<td>" + rs.getString("cname") + "</td>");
                    out.println("<td>" + rs.getString("cspeciality") + "</td>");
                    out.println("<td>" + rs.getString("openTime") + "</td>");
                    out.println("<td>" + rs.getString("closeTime") + "</td>");
                    out.println("<td>" + rs.getString("city") + "</td>");
                    out.println("<td>" + rs.getString("contact") + "</td>");
                    out.println("<td>" + rs.getString("email") + "</td>");
                    out.println("<td><a href=\"Booking_chef.jsp?cid=" + rs.getInt("cid") + "&email=" + rs.getString("email") + "\" class=\"btn btn-approve\">BOOK</a></td>");
                    out.println("</tr>");
                }
                out.println("</table>");

            } catch (SQLException e) {
                out.println("Error: " + e.getMessage());
            }
        } else {
            out.println("<h2>Please provide a Chef Speciality to search.</h2>");
        }
    %>

    <div class="back-button">
        <a href="viewSpeciality.jsp" class="btn btn-default">Back to Search</a>
    </div>
</div>

<div class="footer">
    <h4>&copy; 2024 BOOK MY CHEF. All Rights Reserved | Design By Heet Jain </h4>
</div>

</body>
</html>
