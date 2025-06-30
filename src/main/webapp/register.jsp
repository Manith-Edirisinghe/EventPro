<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Event Fun</title>
<link rel="icon" type="image/png" href="Images/logo.png">
<link rel="stylesheet" type="text/css" href="Css/register.css">
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<script src="Javascript/register.js" defer></script>
</head>
<body>
<%
    String message = (String) request.getAttribute("message");
    if (message != null) {
%>
    <script type="text/javascript">
        alert("<%= message %>");
    </script>
<%
    }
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
           <li><a href='#events'>Events</a></li>
            <li><a href="insert.jsp">Booking</a></li>
            <li><a href="Payment.jsp">Payment</a></li>
            <li><a href="FeedbackInsert.jsp">Feedbacks</a></li>
        </ul>
    </nav>
	</header>
	
	
	<form class="form-box" id="form" action="RegisterServlet" method="post">
		<div class="register-container" id="register">
			<div class="top">
				<span> Have an account? <a href="login.jsp">Login</a></span>
				<h1 class="header" style="color: black;">Sign Up</h1>

			</div>

			<div class="input-box">
				<input type="text" class="input-field" name="fname" id="fname"
					required placeholder="Firstname"> <i class="bx bx-user"></i>
			</div>

			<div class="input-box">
				<input type="text" class="input-field" name="lname" id="lname"
					required placeholder="Lastname"> <i class="bx bx-user"></i>
			</div>

			<div class="input-box">
				<input type="email" class="input-field" name="email" id="email"
					required placeholder="Email"> <i class="bx bx-envelope"></i>
			</div>

			<div class="input-box">
				<input type="text" class="input-field" name="uname" id="uname"
					required placeholder="Username"> <i class="bx bx-user"></i>
			</div>

			<div class="input-box">
				<input type="password" class="input-field" name="passwd" id="passwd"
					required placeholder="Password"> <i class="bx bx-lock-alt"></i>
			</div>

			<div class="input-box">
				<input type="password" class="input-field" id="repasswd" required
					placeholder="Confirm Password"> <i class="bx bx-lock-alt"></i>
			</div>

			<div class="bottom">
				<input type="checkbox" id="register-check" required> <label
					for="register-check">I agree to all the terms and
					conditions.</label>
			</div>

			<div class="input-box">
				<input type="submit" class="submit" value="Register">
			</div>
		</div>
	</form>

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

