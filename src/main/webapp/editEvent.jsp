<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Event" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Event</title>
    <link rel="icon" type="image/png" href="Images/logo.png">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 20px;
            margin: 0;
        }

        h2 {
            color: #333;
        }

        a {
            text-decoration: none;
            color: #007bff;
        }

        .form-container {
            background-color: #fff;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            max-width: 400px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }

        input[type="text"],
        input[type="email"],
        input[type="number"] {
            width: 100%;
            padding: 8px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: 3px;
        }

        input[type="submit"] {
            width: 100%;
            padding: 10px;
            background-color: #28a745;
            color: #fff;
            border: none;
            border-radius: 3px;
            cursor: pointer;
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

    <h2>Edit Event</h2>
    <a href="viewEvents.jsp">Back to Events List</a>
    <br><br>

    <%
        // Retrieve the event from the request
        Event event = (Event) request.getAttribute("event");

        if (event != null) {
    %>
    <form action="event?action=update&id=<%= event.getId() %>" method="post" class="form-container">
        <label for="title">Title:</label>
        <input type="text" name="title" value="<%= event.getTitle() %>" required />

        <label for="description">Description:</label>
        <input type="text" name="description" value="<%= event.getDescription() %>" required />

        <label for="location">Location:</label>
        <input type="text" name="location" value="<%= event.getLocation() %>" required />

        <label for="category">Category:</label>
        <input type="text" name="category" value="<%= event.getCategory() %>" required />

        <label for="ogName">Organizer Name:</label>
        <input type="text" name="ogName" value="<%= event.getOgName() %>" required />

        <label for="ogEmail">Organizer Email:</label>
        <input type="email" name="ogEmail" value="<%= event.getOgEmail() %>" required />

        <label for="ogContact">Organizer Contact:</label>
        <input type="text" name="ogContact" value="<%= event.getOgContact() %>" required title="Please enter a 10-digit contact number" />

        <label for="budget">Budget:</label>
        <input type="number" name="budget" value="<%= event.getBudget() %>" min="0" required />

        <label for="audience">Audience:</label>
        <input type="text" name="audience" value="<%= event.getAudience() %>" required />

        <label for="goals">Goals:</label>
        <input type="text" name="goals" value="<%= event.getGoals() %>" required />

        <input type="submit" value="Update Event" />
    </form>
    <%
        } else {
    %>
    <p style="color: red;">Error: Event not found!</p>
    <%
        }
    %>

    <!-- Footer Section -->
    <footer>
        <div class="footer-content">
            <div class="footer-logo">
                <img src="Images/ev2.png" alt="EventPro Logo" />
                <h4>Events.lk</h4>
            </div>
            <h4>Your One-Stop Solution for Event Success</h4>
            <div class="social-icons">
                <a href="https://www.facebook.com" target="_blank"><i class="fab fa-facebook-f"></i></a>
                <a href="https://www.twitter.com" target="_blank"><i class="fab fa-twitter"></i></a>
                <a href="https://www.instagram.com" target="_blank"><i class="fab fa-instagram"></i></a>
            </div>
        </div>
    </footer>

</body>
</html>