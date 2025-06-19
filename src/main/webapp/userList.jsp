<%@page import="model.User"%>
<%@page import="utility.UserDBUtil"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List of Users</title>
<link rel="stylesheet" type="text/css" href="Css/userList.css">
<link rel="icon" type="image/png" href="Images/logo.png">
</head>

<%@ include file="adminsidebar.jsp" %>
<body>
	<h1>List of Users</h1>

	<table>
		<thead>
			<tr>
				<th>ID</th>
				<th>First Name</th>
				<th>Last Name</th>
				<th>Email</th>
				<th>Username</th>
			</tr>
		</thead>
		<tbody>
			<%
                ArrayList<User> list = UserDBUtil.listUser(); 
                for(User user : list) {
            %>
			<tr>
				<td><%=user.getId() %></td>
				<td><%=user.getFname() %></td>
				<td><%=user.getLname() %></td>
				<td><%=user.getEmail() %></td>
				<td><%=user.getUname() %></td>
			</tr>
			<% } %>
		</tbody>
	</table>

	<br>
	<hr>
	<br>

	<div class="form-container">
		<form action="UserDeleteServlet" method="post">
			<label for="uid">Enter User ID to delete the record:</label> <input
				type="text" name="uid" id="uid" required> <input
				type="submit" value="Delete">
		</form>
	</div>

</body>
</html>
