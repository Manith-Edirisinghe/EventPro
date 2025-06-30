<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign In - Event Fun</title>
<link rel="icon" type="image/png" href="Images/logo.png">
<link rel="stylesheet" type="text/css" href="Css/loginpg.css" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
	

    
    <script>
        function showAlert(message, type) {
            if (message) {
                const alertType = type === 'success' ? 'Success' : 'Error';
                alert(` ${message}`);
            }
        }
</script>
</body>
</head>
<body>

<%
        String message = (String) request.getAttribute("message");
        String alertType = (String) request.getAttribute("alertType");
    %>
    
    <script>
        showAlert('<%= message %>', '<%= alertType %>');
    </script>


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
	
	<div class="container">
		<div class="image-container">
			<img src="Images/login.jpg" alt="Sign in image" />
		</div>

		<div class="signin-container">
			<h1>Welcome Back!</h1>
			<p class="subtitle">Please sign in to your account</p>

			<form class="signin-form" action="LoginServlet" method="post">
				<div class="input-group">
					<label for="uname"> User Name</label> <input type="text" id="uname"
						name="uname" placeholder="Enter your username" required />
				</div>

				<div class="input-group">
					<label for="passwd"> Password</label> <input type="password"
						id="passwd" name="passwd" placeholder="Enter your password"
						required />
				</div>

				<button type="submit" value="Log in" class="signin-btn">Sign
					In</button>

				<div class="divider">
					<span>OR</span>
				</div>

				<p class="signup-option">
					Don't have an account? <a href="register.jsp">Sign up here</a>
				</p>
			</form>
		</div>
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
	
	<script>
    const message = '<%= session.getAttribute("message") != null ? session.getAttribute("message") : "" %>';
    const alertType = '<%= session.getAttribute("alertType") != null ? session.getAttribute("alertType") : "" %>';

    if (message) {
        alert(message); 
        <%
            session.removeAttribute("message");
            session.removeAttribute("alertType");
        %>
    }
</script>
	
</html>
