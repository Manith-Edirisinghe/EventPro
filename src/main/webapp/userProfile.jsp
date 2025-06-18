<%@page import="utility.UserDBUtil"%>
<%@page import="model.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>
<link rel="icon" type="image/png" href="Images/logo.png">
<link rel="stylesheet" type="text/css" href="Css/userProfile.css">
 <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>

	<% if (request.getAttribute("message") != null) { %>
	<script type="text/javascript">
        alert("<%= request.getAttribute("message") %>");    
    </script>
	<% } %>


	<%
    String uname = (String) session.getAttribute("uname");
    User user = UserDBUtil.getSingleUser(uname); 
    %>

	<!-- Header Section -->
	<header style="width: 97%;">
		<div class="logo">
			<img src="Images/ev2.png" alt="Events.lk Logo" />
			<h1>Events.lk</h1>
		</div>
		<nav>
			<ul>
				<li><a href="index.jsp">Home</a></li>
				<li><a href='index.jsp#events'>Events</a></li>
				<li><a href="insert.jsp">Booking</a></li>
				<li><a href="Payment.jsp">Payment</a></li>
				<li><a href="FeedbackInsert.jsp">Feedbacks</a></li>
			</ul>
		</nav>
		
		<!-- Profile Icon  -->
		<div class="header-right">
			<div class="profile">
				<i class="fas fa-user profile-icon"></i>
				<div class="dropdown-content">
					<a href="userProfile.jsp">My Profile</a> <a href="LogoutServlet">Logout</a>
				</div>
			</div>
		</div>
	</header>

			<h1 style="text-align: center;">
    <span style="color: white;">Hello</span> <span><%=user.getUname() %> !!</span>
</h1>

	<div class="center">
		<form class="form-box" id="form" action="UserUpdateServlet"
			method="post" onsubmit="return confirmUpdate();">

			<div class="register-container" id="register">
				<div class="top">
					<h1 class="header" style="color: ;">My Profile</h1>

				</div>

				<div class="input-box">
					<input type="text" class="input-field" name="fname" id="fname"
						value="<%=user.getFname() %>" required>
				</div>

				<div class="input-box">
					<input type="text" class="input-field" name="lname" id="lname"
						value="<%=user.getLname() %>" required>
				</div>

				<div class="input-box">
					<input type="email" class="input-field" name="email" id="email"
						value="<%=user.getEmail() %>" required disabled>
				</div>

				<div class="input-box">
					<input type="text" class="input-field" name="uname" id="uname"
						value="<%=user.getUname() %>" required disabled>
				</div>

				<input type="hidden" name="id" id="id" value="<%=user.getId() %>">

				<div class="input-box">
					<input type="submit" class="submit" value="Update">
				</div>
			</div>
		</form>
	</div>
	
	<footer style="width: 100%;">
		<div class="footer-content">
			<div class="footer-logo">
				<img src="Images/ev2.png" alt="EventPro Logo" />
				<h4>Events.lk</h4>
			</div>
			<h4>Your One-Stop Solution for Event Success</h4>
			<div class="social-icons">
				<a href="https://www.facebook.com" target="_blank"><i
					class="fab fa-facebook-f"></i></a> <a href="https://www.twitter.com"
					target="_blank"><i class="fab fa-twitter"></i></a> <a
					href="https://www.instagram.com" target="_blank"><i
					class="fab fa-instagram"></i></a> <a href="https://www.linkedin.com"
					target="_blank"><i class="fab fa-linkedin-in"></i></a>
			</div>
		</div>
	</footer>
	
</body>
</html>
