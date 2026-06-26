<%@page import="java.sql.*"%>
<%@page import="com.heet.db.*" %>
<%@page import="com.heet.chef.*" %>
<%@page import="java.time.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE HTML>
<html>
<head>
<title>BOOK MY CHEF</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="keywords" content="Novus Admin Panel Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
SmartPhone Compatible web template, free WebDesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(){ window.scrollTo(0,1); } </script>
<!-- Bootstrap Core CSS -->
<link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
<!-- Custom CSS -->
<link href="css/style.css" rel="stylesheet" type="text/css" />
<!-- font CSS -->
<!-- font-awesome icons -->
<link href="css/font-awesome.css" rel="stylesheet"> 
<!-- //font-awesome icons -->
<!-- js-->
<script src="js/jquery-1.11.1.min.js"></script>
<script src="js/modernizr.custom.js"></script>
<!--webfonts-->
<link href='//fonts.googleapis.com/css?family=Roboto+Condensed:400,300,300italic,400italic,700,700italic' rel='stylesheet' type='text/css'>
<!--//webfonts--> 
<!--animate-->
<link href="css/animate.css" rel="stylesheet" type="text/css" media="all">
<script src="js/wow.min.js"></script>
<script>
    new WOW().init();
</script>
<!--//end-animate-->
<!-- Metis Menu -->
<script src="js/metisMenu.min.js"></script>
<script src="js/custom.js"></script>
<link href="css/custom.css" rel="stylesheet">
<!--//Metis Menu -->
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Roboto Condensed', sans-serif;
    }

    .main-content {
        background-image: url('images/restaurant.jpg'); /* Adjust the path and file extension according to your image */
        background-size: cover; /* Ensures the image covers the entire div */
        background-position: center center; /* Centers the image */
        background-repeat: no-repeat; /* Prevents the image from repeating */
        min-height: 100vh; /* Ensures the div covers the full viewport height */
        position: relative;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
    }
    
    .login-page {
        padding: 50px;
        background: rgba(255, 255, 255, 0.8); /* Semi-transparent white background for login form */
        max-width: 500px; /* Limit width of the login form */
        margin: 0 auto; /* Center align horizontally */
        border-radius: 10px; /* Rounded corners */
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1); /* Drop shadow */
    }

    .login-page form {
        margin-top: 20px;
    }

    .login-page img {
        max-width: 100%;
        height: auto;
        display: block;
        margin: 20px auto;
    }
   <style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Roboto Condensed', sans-serif;
    }

    .main-content {
        background-image: url('images/restaurant.jpg'); /* Adjust the path and file extension according to your image */
        background-size: cover; /* Ensures the image covers the entire div */
        background-position: center center; /* Centers the image */
        background-repeat: no-repeat; /* Prevents the image from repeating */
        min-height: 100vh; /* Ensures the div covers the full viewport height */
        position: relative;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
    }
    
    .login-page {
        padding: 50px;
        background: rgba(255, 255, 255, 0.8); /* Semi-transparent white background for login form */
        max-width: 500px; /* Limit width of the login form */
        margin: 0 auto; /* Center align horizontally */
        border-radius: 10px; /* Rounded corners */
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1); /* Drop shadow */
    }

    .login-page form {
        margin-top: 20px;
    }

    .login-page img {
        max-width: 100%;
        height: auto;
        display: block;
        margin: 20px auto;
    }
    
    .footer {
    position: fixed;
    bottom: 0;
    width: 100%;
    background-color: #7df9ff;
    text-align: center;
    padding: 10px 0;
    left:0; /* Initially set to left */
    transition: left 0.3s ease; /* Smooth transition for left property */
}

</style>

</head> 
<body class="cbp-spmenu-push">
<div class="main-page">
    <!--left-fixed -navigation-->
    <div class="sidebar" role="navigation">
        <div class="navbar-collapse">
            <nav class="cbp-spmenu cbp-spmenu-vertical cbp-spmenu-left" id="cbp-spmenu-s1">
                <ul class="nav" id="side-menu">
                    <li>
                        <a href="viewPendingBookings.jsp"><i class="fa fa-check-square-o nav_icon"></i>View Pending Bookings</a>
                    </li>
                    <li>
                        <a href="viewtodayBookings.jsp"><i class="fa fa-table nav_icon"></i>View Today's Bookings</a>
                    </li>
                     <li>
                        <a href="viewBookingsDate.jsp"><i class="fa fa-table nav_icon"></i>Search Bookings by Date</a>
                    </li>
                     <li>
                        <a href="viewApprovedBookings.jsp"><i class="fa fa-table nav_icon"></i>View Approved Bookings</a>
                    </li>
                    <li>
                        <a href="viewDisapprovedBookings.jsp"><i class="fa fa-cogs nav_icon"></i>View Disapproved Bookings</a>
                    </li>
                    <li>
							<a href="changePassword.html"><i class="fa fa-home nav_icon"></i>Change Password</a>
						</li>
                </ul>
                <div class="clearfix"> </div>
            </nav>
        </div>
    </div>
    <!--left-fixed -navigation-->
    <!-- header-starts -->
    <div class="sticky-header header-section ">
        <div class="header-left">
            <!--toggle button start-->
            <button id="showLeftPush"><i class="fa fa-bars"></i></button>
            <!--toggle button end-->
            <!--logo -->
            <div class="logo">
                <a href="index.html">
                    <h1>BOOK MY CHEF </h1>
                    <span>EAT OF YOUR OWN CHOICE !!!</span>
                </a>
            </div>
            <!--//logo-->
            <div class="clearfix"> </div>
        </div>
        <div class="header-right">
            <div class="profile_details_left"><!--notifications of menu start -->
                <div class="clearfix"> </div>
            </div>
            <!--notification menu end -->
       <div class="profile_details">		
					<ul>
						<li class="dropdown profile_details_drop">
							<a href="#" class="dropdown-toggle" data-toggle="dropdown" aria-expanded="false">
								<div class="profile_img">	
									<span class="prfil-img"><img src="images/abc.jpg" alt=""> </span> 
									<div class="user-name">
										<p>CHEF AT YOUR DOORSTEP </p>
										<span><span>CHEF </span>
									</div>
									<i class="fa fa-angle-down lnr"></i>
									<i class="fa fa-angle-up lnr"></i>
									<div class="clearfix"></div>	
								</div>	
							</a>
							<ul class="dropdown-menu drp-mnu">
								<li> <a href="index.html"><i class="fa fa-sign-out"></i> Logout</a> </li>
							</ul>
						</li>
					</ul>
				</div>
				<div class="clearfix"> </div>	
			</div>
			<div class="clearfix"> </div>	
		  
    </div>

           
   
     </div>
     
  <!-- //header-ends -->
    <!-- main content start-->
    <div id="page-wrapper">
        <div class="main-content">
            <div class="tables">
                <h3 class="title1">BOOK MY SHEF</h3>
                <div class="bs-example widget-shadow" data-example-id="hoverable-table"> 
                    <h4> SHEF DETAILS</h4>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Sr. No.</th>
                                <th>Booking Id</th>
                                <th>User Id</th>
                                <th>Booking Date</th>
                                <th>Booking Time</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                            try {
                               String email=Users.getEmail();
                                Connection connect = ConnectData.db();
                                PreparedStatement ps = connect.prepareStatement("SELECT * FROM bookings WHERE bdate = ? AND email=?");
                                
                               
                                
                                LocalDate today = LocalDate.now();
                                Date sqlDate = Date.valueOf(today);

                                ps.setDate(1, sqlDate);
                                ps.setString(2, email);
                               
                                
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
            </div>
        </div>
    </div>
     <!--footer-->
    <div class="footer">
        <h4>&copy; 2024 BOOK MY CHEF. All Rights Reserved | Design By Heet Jain </h4>
    </div>
    <!--//footer-->

<!-- Classie -->
<script src="js/classie.js"></script>
<script>
    var menuLeft = document.getElementById('cbp-spmenu-s1'),
        showLeftPush = document.getElementById('showLeftPush'),
        body = document.body;
        
    showLeftPush.onclick = function() {
        classie.toggle(this, 'active');
        classie.toggle(body, 'cbp-spmenu-push-toright');
        classie.toggle(menuLeft, 'cbp-spmenu-open');
        disableOther('showLeftPush');
    };
    
    function disableOther(button) {
        if (button !== 'showLeftPush') {
            classie.toggle(showLeftPush, 'disabled');
        }
    }
</script>
<!--scrolling js-->
<script src="js/jquery.nicescroll.js"></script>
<script src="js/scripts.js"></script>
<!--//scrolling js-->
<!-- Bootstrap Core JavaScript -->
<script src="js/bootstrap.js"></script>
</body>
</html>
    