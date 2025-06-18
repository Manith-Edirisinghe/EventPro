<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Profile</title>
<link rel="icon" type="image/png" href="Images/logo.png">
<link rel="stylesheet" type="text/css" href="Css/adminProfile.css">
</head>
<body>

	<% if (request.getAttribute("message") != null) { %>
	<script type="text/javascript">
        alert("<%= request.getAttribute("message") %>");
    </script>
	<% } %>
	
	<script>
        document.addEventListener('DOMContentLoaded', function () {
            const urlParams = new URLSearchParams(window.location.search);
            const message = urlParams.get('message');
            if (message === 'deleteSuccess') {
                alert("Payment deleted successfully!");
            } else if (message === 'deleteError') {
                alert("Error deleting payment. Please try again.");
            }
        });
        
    </script>

	<%@ page session="false"%>
	<%
	HttpSession session = request.getSession(false);
	if (session == null || !"admin".equals(session.getAttribute("role"))) {
		response.sendRedirect("login.jsp");
		return;
	}
	%>

	<!-- Sidebar -->
	<div class="sidebar" id="sidebar">
		<div class="logo-container">
			<a href="#"><img src="Images/logo.png" width="100px"></a>
		</div>
		<h2
			style="color: white; text-align: center; font-family: 'Fredoka', sans-serif; font-weight: 400;">ADMIN</h2>
		<ul class="sidebar-menu">
			<li><a href="adminProfile.jsp">Dashboard</a></li>
			<li><a href="userList.jsp">Users</a></li>
			<li><a href="event">View Event</a></li>
			<li><a href="GetAllServlet">Booking</a></li>
			<li><a href='FeedbackGetAllServlet'>Feedback</a></li>
			<li><a href="adminviewPayment.jsp">Payment</a></li>
		</ul>
		<div class="profile-section">
			<img class="profile-icon" src="Images/user-setting.png" width="40px"
				alt="admin icon"> <a href="LogoutServlet"><button
					class="logout">Log Out</button></a>
		</div>
	</div>

	<!-- Main Content -->
	<div class="main-content" id="main-content">
		<div class="section1">
			<h1 style="color: white; font-weight: bold;">Welcome Back</h1>
			<div class="section1a">
				<div class="userManagement card">
					<h2>Manage All Registered Users</h2>
					<p>You can view and delete any registered user accounts using
						the user management system.</p>
					<a href="userList.jsp"><button class="mbtn">Manage
							User Accounts</button></a>
				</div>
				<div class="userManagement card">
					<h2>Manage All The Events</h2>
					<p>You can add, view, update, and delete event using the event
						management system.</p>
					<a href="addEvent.jsp"><button class="mbtn">Manage Events</button></a>
				</div>
			</div>
			<div class="section1b">
				<div class="userManagement card">
					<h2>Manage Event Booking</h2>
					<p>You can view, update, and delete event booking using the
						booking management system.</p>
					<a href="GetAllServlet"><button class="mbtn">Manage Event Booking</button></a>
				</div>
				<div class="userManagement card">
					<h2>Manage Payment</h2>
					<p>You can delete payment details using the
						payment management system.</p>
					<a href="adminviewPayment.jsp"><button class="mbtn">Manage Payment</button></a>
				</div>
			</div>
			<div class="section1c">	
				<div class="userManagement card">
					<h2>Feedback</h2>
					<p>You can view, update, and delete event booking using the
						booking management system.</p>
					<a href="FeedbackGetAllServlet"><button class="mbtn">Manage Feedback Requests</button></a>
				</div>
			</div>
		</div>
	</div>

</body>
</html>


