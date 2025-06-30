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
/* Inline CSS for header and footer */
.header, .footer {
	background-color: #007bff;
	color: white;
	text-align: center;
	padding: 15px;
}

.header a, .footer a {
	color: white;
	text-decoration: none;
	font-weight: bold;
	margin: 0 10px;
}
</style>
</head>
<body
	style="font-family: Arial, sans-serif; background-color: #f9f9f9; padding: 20px;">

	<!-- Header -->
	<div class="header">
		<h1>Event Management System</h1>
		<a href="adminProfile.jsp">Admin Profile</a> <a href="logout.jsp">Logout</a>
	</div>

	<h2 style="color: #333;">Events List</h2>
	<a href="adminProfile.jsp"
		style="text-decoration: none; color: #007bff; padding: 10px 15px; background-color: #f8f9fa; border: 1px solid #007bff; border-radius: 5px;">Back</a>
	<br>
	<br>
	<table border="1"
		style="width: 100%; border-collapse: collapse; text-align: left;">
		<tr style="background-color: #007bff; color: white;">
			<th style="padding: 10px;">ID</th>
			<th style="padding: 10px;">Title</th>
			<th style="padding: 10px;">Description</th>
			<th style="padding: 10px;">Location</th>
			<th style="padding: 10px;">Category</th>
			<th style="padding: 10px;">Organizer Name</th>
			<th style="padding: 10px;">Organizer Email</th>
			<th style="padding: 10px;">Organizer Contact</th>
			<th style="padding: 10px;">Budget</th>
			<th style="padding: 10px;">Audience</th>
			<th style="padding: 10px;">Goals</th>
			<th style="padding: 10px;">Actions</th>
		</tr>
		<c:choose>
			<c:when test="${not empty events}">
				<c:forEach var="event" items="${events}">
					<tr style="background-color: #f8f9fa;">
						<td style="padding: 10px;">${event.id}</td>
						<td style="padding: 10px;">${event.title}</td>
						<td style="padding: 10px;">${event.description}</td>
						<td style="padding: 10px;">${event.location}</td>
						<td style="padding: 10px;">${event.category}</td>
						<td style="padding: 10px;">${event.ogName}</td>
						<td style="padding: 10px;">${event.ogEmail}</td>
						<td style="padding: 10px;">${event.ogContact}</td>
						<td style="padding: 10px;">${event.budget}</td>
						<td style="padding: 10px;">${event.audience}</td>
						<td style="padding: 10px;">${event.goals}</td>
						<td style="padding: 10px;"><a
							href="event?action=edit&id=${event.id}"
							style="text-decoration: none; color: #28a745; margin-right: 10px;">Edit</a>
							<a href="event?action=delete&id=${event.id}"
							style="text-decoration: none; color: #dc3545;">Delete</a></td>
					</tr>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<tr>
					<td colspan="12"
						style="padding: 10px; text-align: center; color: #dc3545;">No
						events found.</td>
				</tr>
			</c:otherwise>
		</c:choose>
	</table>
	
	<br/><br/>
	<br/><br/>
	
	<!-- Footer -->
	<div class="footer">
		<p>
			&copy; 2024 Event Management System | <a href="contact.jsp">Contact
				Us</a>
		</p>
	</div>

</body>
</html>