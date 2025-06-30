<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="icon" type="image/png" href="Images/logo.png">
<!-- link rel="stylesheet" type="text/css" href="Css/loginpg.css" /-->
<title>Add Event</title>
<style>
/* Reset some default browser styles */
* {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
}

body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #f0f2f5;
	display: flex;
	flex-direction: column;
	justify-content: flex-start;
	align-items: center;
	min-height: 100vh;
}

h2 {
	color: #333;
	text-align: center;
	width: 100%;
	font-size: 2em;
	letter-spacing: 1px;
	margin-bottom: 20px;
}

.form-container {
	background-color: #fff;
	padding: 30px 40px;
	border-radius: 10px;
	max-width: 500px;
	width: 100%;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.form-container:hover {
	transform: translateY(-5px);
	box-shadow: 0 6px 25px rgba(0, 0, 0, 0.15);
}

.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	margin-bottom: 8px;
	color: #555;
	font-weight: 600;
}

input[type="text"], input[type="email"], input[type="number"] {
	width: 100%;
	padding: 12px 15px;
	border: 1px solid #ccc;
	border-radius: 5px;
	font-size: 1em;
	transition: border-color 0.3s ease;
}

input[type="text"]:focus, input[type="email"]:focus, input[type="number"]:focus
	{
	border-color: #007bff;
	outline: none;
	box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
}

button {
	width: 100%;
	padding: 12px;
	background-color: #007bff;
	color: #fff;
	border: none;
	border-radius: 5px;
	font-size: 1.1em;
	cursor: pointer;
	transition: background-color 0.3s ease, transform 0.2s ease;
}

button:hover {
	background-color: #0056b3;
	transform: scale(1.02);
}

header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	width: 100%;
	background-color: #007bff;
	padding: 20px;
	color: #fff;
}

.logo {
	display: flex;
	align-items: center;
}

.logo img {
	height: 40px;
	margin-right: 10px;
}

.logo h1 {
	font-size: 1.5em;
}

nav ul {
	list-style: none;
	display: flex;
	gap: 20px;
}

nav a {
	color: #fff;
	text-decoration: none;
	font-weight: 600;
}

.header-right {
	display: flex;
	align-items: center;
}

.profile {
	position: relative;
	margin-left: 20px;
}

.profile-icon {
	font-size: 1.5em;
}

.dropdown-content {
	display: none;
	position: absolute;
	background-color: white;
	box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.1);
	z-index: 1;
	padding: 10px;
}

.profile:hover .dropdown-content {
	display: block;
}

footer {
	margin-top: 30px;
	background-color: #007bff;
	color: #fff;
	padding: 20px 0;
	width: 100%;
	display: flex;
	justify-content: space-around;
	align-items: center;
	flex-direction: column;
}

.footer-content {
	text-align: center;
}

.footer-logo img {
	height: 40px;
}

.social-icons a {
	color: white;
	font-size: 1.5em;
	margin: 0 10px;
}

/* Responsive Design */
@media ( max-width : 600px) {
	.form-container {
		padding: 20px;
	}
	h2 {
		font-size: 1.5em;
	}
	nav ul {
		flex-direction: column;
		gap: 10px;
	}
}
</style>
</head>
<body>

	<!-- Header Section -->
	<header>
		<div class="logo">
			<img src="Images/ev2.png" alt="Events.lk Logo" />
			<h1>Events.lk</h1>
		</div>
		<nav>
			<ul>
				<li><a href="index.jsp">Home</a></li>
				<li><a href="events.jsp">Events</a></li>
				<li><a href="insert.jsp">Booking</a></li>
				<li><a href="Payment.jsp">Payment</a></li>
				<li><a href="FeedbackInsert.jsp">Feedbacks</a></li>
			</ul>
		</nav>
		<div class="header-right">
			<div class="profile">
				<i class="fas fa-user profile-icon"></i>
				<div class="dropdown-content">
					<a href="userProfile.jsp">My Profile</a> <a href="login.jsp">Logout</a>
				</div>
			</div>
		</div>
	</header>

	<!-- Form Section -->
	<h2>Add New Event</h2>
	<form action="event" method="post" class="form-container">
		<input type="hidden" name="action" value="create">

		<div class="form-group">
			<label for="title">Title:</label> <input type="text" id="title"
				name="title" required>
		</div>

		<div class="form-group">
			<label for="description">Description:</label> <input type="text"
				id="description" name="description" required>
		</div>

		<div class="form-group">
			<label for="location">Location:</label> <input type="text"
				id="location" name="location" required>
		</div>

		<div class="form-group">
			<label for="category">Category:</label> <input type="text"
				id="category" name="category" required>
		</div>

		<div class="form-group">
			<label for="ogName">Organizer Name:</label> <input type="text"
				id="ogName" name="ogName" required>
		</div>

		<div class="form-group">
			<label for="ogEmail">Organizer Email:</label> <input type="email"
				id="ogEmail" name="ogEmail" required>
		</div>

		<div class="form-group">
			<label for="ogContact">Organizer Contact:</label> <input type="text"
				id="ogContact" name="ogContact"
				title="Please enter a 10-digit contact number" required
				pattern="\d{10}" placeholder="e.g., 1234567890">
		</div>

		<div class="form-group">
			<label for="budget">Budget:</label> <input type="number" id="budget"
				name="budget" min="1" required>
		</div>

		<div class="form-group">
			<label for="audience">Audience:</label> <input type="text"
				id="audience" name="audience" required>
		</div>

		<div class="form-group">
			<label for="goals">Goals:</label> <input type="text" id="goals"
				name="goals" required>
		</div>

		<button type="submit">Add Event</button>
	</form>

	<!-- Footer Section -->
	<footer>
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
					class="fab fa-instagram"></i></a>
			</div>
		</div>
	</footer>




</body>
</html>