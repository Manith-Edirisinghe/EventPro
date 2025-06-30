<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="java.util.List"%>
<%@ page import="model.Event"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" type="image/png" href="Images/logo.png">
<title>View Events</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f9f9f9;
	padding: 20px;
	margin: 0;
}

h2 {
	color: #333;
}

a {
	text-decoration: none;
	color: #007bff;
	padding: 10px 15px;
	background-color: #f8f9fa;
	border: 1px solid #007bff;
	border-radius: 5px;
}

table {
	width: 100%;
	border-collapse: collapse;
	text-align: left;
	margin-top: 20px;
}

th, td {
	padding: 10px;
	border: 1px solid #ccc;
}

th {
	background-color: #007bff;
	color: white;
}

tr:nth-child(even) {
	background-color: #f8f9fa;
}

.no-events {
	padding: 10px;
	text-align: center;
	color: #dc3545;
}

/* Header and Footer Styling */
header {
	background-color: #007bff;
	color: white;
	padding: 15px;
	display: flex;
	justify-content: space-between;
	align-items: center;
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

footer {
	margin-top: 30px;
	background-color: #007bff;
	color: #fff;
	padding: 20px 0;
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
</style>
</head>
<body>

	<!-- Header Section -->
	<header>
		<div class="logo">
			<img src="Images/ev2.png" alt="Events.lk Logo">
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
	</header>

	<h2>Events List</h2>
	<a href="index.jsp">Back</a>
	<br>
	<br>

	<table>
		<tr>
			<th>ID</th>
			<th>Title</th>
			<th>Description</th>
			<th>Location</th>
			<th>Category</th>
			<th>Organizer Name</th>
			<th>Organizer Email</th>
			<th>Organizer Contact</th>
			<th>Budget</th>
			<th>Audience</th>
			<th>Goals</th>
		</tr>
		<c:choose>
			<c:when test="${not empty events}">
				<c:forEach var="event" items="${events}">
					<tr>
						<td>${event.id}</td>
						<td>${event.title}</td>
						<td>${event.description}</td>
						<td>${event.location}</td>
						<td>${event.category}</td>
						<td>${event.ogName}</td>
						<td>${event.ogEmail}</td>
						<td>${event.ogContact}</td>
						<td>${event.budget}</td>
						<td>${event.audience}</td>
						<td>${event.goals}</td>
					</tr>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<tr>
					<td colspan="12" class="no-events">No events found.</td>
				</tr>
			</c:otherwise>
		</c:choose>
	</table>
	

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