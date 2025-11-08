<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="icon" type="image/png" href="Images/logo.png">
<link rel="stylesheet"  href="Css/display.css">

</head>
<body>
	<h2>Booking Table</h2>
	<input type="text" id="searchInput" placeholder="seacrh...">
	<table>
		<tr>
			<!-- Table headers-->
			<th>ID</th>
			<th>Event</th>
			<th>Client Id</th>
			<th>Event Date</th>
			<th>Start Time</th>
			<th>End Time</th>
			<th>Guest Count</th>
			<th>Note</th>
			<th>Action</th> <!-- Column for update/delete actions -->
		</tr>
		<c:forEach var ="booking" items ="${allBookings}">
		<tr>
		<td>${booking.id}</td>
		<td>${booking.event}</td>
		<td>${booking.clientId}</td>
		<td>${booking.eventDate}</td>
		<td>${booking.startTime}</td>
		<td>${booking.endTime}</td>
		<td>${booking.guestCount}</td>
		<td>${booking.note}</td>
			<td>
				<!-- Update link which passes booking details to 'update.jsp' using query parameters -->
				<a href = "update.jsp?id=${booking.id}&event=${booking.event}&clientId=${booking.clientId}&eventDate=${booking.eventDate}&startTime=${booking.startTime}&endTime=${booking.endTime}&guestCount=${booking.guestCount}&note=${booking.note}">
					<button>Update</button>
				</a>
				<!-- Form to delete a booking using its ID -->
				<form action="DeleteServlet" method="post">
				<input type="hidden" name="id" value="${booking.id}"/>
				<button>Delete</button>
				</form>
		</td>
		</tr>
		</c:forEach>
	</table>
	
	<script>
	function filterTable(){
		var input,filter,table,tr,td,i,txtValue;
		input = document.getElementById("searchInput");
		filter = input.value.toUpperCase();
		table = document.querySelector("table");
		tr=table.getElementsByTagName("tr");
		
		
		for(i=0; i<tr.length; i++){
			td=tr[i].getElementsByTagName("td");
			for(var j=0; j<td.length; j++){
				if(td[j]){
					txtValue = td[j].textContent || td[j].innerText;
					if(txtValue.toUpperCase().indexOf(filter)> -1){
						tr[i],style.display =""
							break;
				}else{
					tr[i].style.display ="none";
				}
				
			}
		}
	}
}
		document.getElementById("searchInput").addEventListener("input",filterTable);
</script>
</body>
</html>