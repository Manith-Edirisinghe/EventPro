<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
        
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="Css/update.css">
<link rel="icon" type="image/png" href="Images/logo.png">
<title>Insert title here</title>
</head>
<body>
	<%
	String id = request.getParameter("id");
	String event = request.getParameter("event");
	String clientId = request.getParameter("clientId");
	String eventDate = request.getParameter("eventDate");
	String startTime = request.getParameter("startTime");
	String endTime = request.getParameter("endTime");
	String guestCount = request.getParameter("guestCount");
	String note = request.getParameter("note");
	%>
	
	<form action = "UpdateServlet" method ="post">
	<h2>Event Update Form</h2>
		<table>
		<tr>
				<td>ID</td>
				<td><input type="text" id="id" name="id" value="<%=id%>" readonly></td>
			</tr>
    <tr>
        <td>Event</td>
        <td>
            <select  name="event" required>
                <option value="" disabled selected>Select an Event</option>
                <option value="birthday" <%=event.equals("birthday") ? "selected" : "" %>>Birthday Party</option>
                <option value="wedding" <%=event.equals("wedding") ? "selected" : "" %>>Wedding Ceremony</option>
                <option value="corporate" <%=event.equals("corporate") ? "selected" : "" %>>Corporate Event</option>
                <option value="concert" <%=event.equals("concert") ? "selected" : "" %>>Concert</option>
                <option value="seminar" <%=event.equals("seminar") ? "selected" : "" %>>Seminar</option>
            </select>
        </td>
    </tr>
			<tr>
				<td>Client Id</td>
				<td><input type="text" id="clientId" name="clientId" value="<%=clientId%>" required pattern="\d{1,10}" title="Client ID must be numeric and 1-10 digits."></td>
			</tr>
			<tr>
				<td>Event Date</td>
				<td><input type="date"  id="eventDate" name="eventDate" value="<%=eventDate%>" required></td>
			</tr>
			<tr>
				<td>Start Time</td>
				<td><input type="time" id="startTime"  name="startTime" value="<%=startTime%>" required></td>
			</tr>
			<tr>
				<td>End Time</td>
				<td><input type="time" id="endTime" name="endTime" value="<%=endTime%>" required></td>
			</tr>
			<tr>
				<td>Guest Count</td>
				<td><input type="text" id="guestCount" name="guestCount" value="<%=guestCount%>" required min="10" max="1000" title="Enter a valid guest count (10-1000)."></td>
			</tr>
			<tr>
				<td>Note</td>
				<td><textarea id="note" name="note"><%=note%></textarea></td>
			</tr>
			<tr>
			<td colspan ="2"><input type= "submit" value="update"></td>
			</tr>
				</table>
	</form>
	
	<!-- Date and time validation using JS -->
<script>
document.querySelector('form').addEventListener('submit', function(event) {
    const today = new Date();
    const eventDate = new Date(document.querySelector('input[name="eventDate"]').value);
    const startTime = document.querySelector('input[name="startTime"]').value;
    const endTime = document.querySelector('input[name="endTime"]').value;

    // Check if event date is in the past
    if (eventDate < today.setHours(0, 0, 0, 0)) {
        alert('Event date cannot be in the past.');
        event.preventDefault(); // Prevent form submission
        return; 
    }

    // Check if start time is before end time
    if (startTime >= endTime) {
        alert('Start time must be before end time.');
        event.preventDefault(); // Prevent form submission
        return; 
    }
});
</script>
</body>
</html>