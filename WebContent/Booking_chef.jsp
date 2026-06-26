<%@page import="java.sql.*"%>
<%@page import="com.heet.db.*" %>
<%@page import="com.heet.chef.*" %>
<!DOCTYPE HTML>
<html>
<head>
    <title>BOOK MY CHEF</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <!-- Bootstrap Core CSS -->
    <link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
    <!-- Custom CSS -->
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <!-- font-awesome icons -->
    <link href="css/font-awesome.css" rel="stylesheet"> 
    <!-- animate.css -->
    <link href="css/animate.css" rel="stylesheet" type="text/css" media="all">
    <!-- Roboto Condensed Font -->
    <link href='//fonts.googleapis.com/css?family=Roboto+Condensed:400,300,300italic,400italic,700,700italic' rel='stylesheet' type='text/css'>
    <!-- jQuery -->
    <script src="js/jquery-1.11.1.min.js"></script>
    <!-- Bootstrap JavaScript -->
    <script src="js/bootstrap.js"></script>
    
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Roboto Condensed', sans-serif;
        }

        .main-content {
            background-image: url('images/restaurant.jpg');
            background-size: cover;
            background-position: center center;
            background-repeat: no-repeat;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 20px;
        }
        
        .login-page {
            padding: 50px;
            background: rgba(255, 255, 255, 0.8);
            max-width: 500px;
            width: 100%;
            margin: 0 auto;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .login-page form {
            margin-top: 20px;
        }

        .login-page label {
            font-weight: bold;
        }

        .login-page input[type="text"],
        .login-page input[type="date"],
        .login-page input[type="time"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .login-page button[type="submit"] {
            display: block;
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border: none;
            background-color: #337ab7;
            color: #fff;
            cursor: pointer;
            border-radius: 4px;
        }

        .login-page button[type="submit"]:hover {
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
    <div class="main-page">
        <!--left-fixed -navigation-->
        <div class="sidebar" role="navigation">
            <div class="navbar-collapse">
                <nav class="cbp-spmenu cbp-spmenu-vertical cbp-spmenu-left" id="cbp-spmenu-s1">
                    <ul class="nav" id="side-menu">
                        <li>
                            <a href="viewChef.jsp"><i class="fa fa-check-square-o nav_icon"></i>View All Chef's</a>
                        </li>
                        <li>
                            <a href="viewSpeciality.jsp"><i class="fa fa-table nav_icon"></i>Search Chef</a>
                        </li>
                        <li>
                            <a href="viewYourBookings.jsp"><i class="fa fa-table nav_icon"></i>View Bookings Status</a>
                        </li>
                        <li>
                            <a href="changePassword1.html"><i class="fa fa-home nav_icon"></i>Change Password</a>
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
                <div class="profile_details_left">
                    <!--notifications of menu start -->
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
                                        <span><span>USER </span>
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
        </div>
    </div>

    <div class="main-content">
        <h2 style="text-align: center;">Book Chef</h2>
        <div class="login-page">
            <form action="Book" method="post" id="bookingForm">
                <div class="form-group">
                    <label for="bookingDetails">Booking Details:</label>
                    <input type="text" class="form-control" id="bookingDetails" name="bookingDetails" required>
                </div>
                <div class="form-group">
                    <label for="User Id">User ID:</label>
                    <input type="text" class="form-control" id="bookingDetail" name="UserId" required>
                </div>
                <div class="form-group">
    <label for="Chef Id">Chef ID:</label>
    <input type="text" class="form-control" id="chefId" name="chefId" value="<%= request.getParameter("cid") %>" readonly>
</div>
<div class="form-group">
    <label for="Chef email">Chef email:</label>
    <input type="text" class="form-control" id="chefEmail" name="email" value="<%= request.getParameter("email") %>" readonly>
</div>
                <div class="form-group">
                    <label for="bookingDate">Booking Date:</label>
                    <input type="date" class="form-control" id="bookingDate" name="bookingDate" required>
                </div>
                <div class="form-group">
                    <label for="bookingTime">Booking Time:</label>
                    <input type="time" class="form-control" id="bookingTime" name="bookingTime" required>
                </div>
                <button type="submit" class="btn btn-primary">Book Chef</button>
            </form>
        </div>
        <div class="footer">
            <h4>&copy; 2024 BOOK MY CHEF. All Rights Reserved | Design By Heet Jain </h4>
        </div>
    </div>

    <!-- Classie -->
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
</body>
</html>
