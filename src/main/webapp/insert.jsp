<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="icon" type="image/png" href="Images/logo.png">
    <title>Event Booking Form</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    
 <style>
 
	 body {
			font-family: Arial, sans-serif;
			margin: 0;
			padding: 0; 
			background-color: #CCCCFF;
			display: flex;
			flex-direction: column;
			min-height: 100vh; 
			width:100%;
			min-height: 90vh;
}
       
		/* Container for form and image */
	  .form-container {
   			display: flex; /* Use Flexbox for layout */
    		justify-content: space-between; /* Space out form and image */
    		margin: 80px; 
}
       

		/* Title */
		h2 {
    		text-align: center;
    		margin-bottom: 20px;
}

		/* Header Styles */
		header {
			background-color: #2E2E2E;
    		padding: 20px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            width: 100%; /* Ensure the header takes full width */
            box-sizing: border-box; /* Include padding in the width calculation */
            position: fixed; /* Fixed position to stick to the top */
            top: 0; /* Position at the top */
            z-index: 1000; /* Ensure it stays on top of other elements */
}

        header .logo h1 {
            font-size: 30px;
            margin: 0; 
}

        nav ul {
            list-style: none;
            display: flex;
            margin: 0;
            padding: 0; 
}

        nav ul li {
            margin-left: 20px;
}

        nav ul li a {
            color: white;
            text-decoration: none;
            font-size: 18px;
}

        nav ul li a:hover {
            color: #f5a623;
            transition: color 0.3s ease;
}
        
		/* Align the nav and profile to the right */
		header nav, .profile {
    		margin-left: auto;
}
		.profile {
 			position: relative;
			margin-left: 20px;
 
}
 		.profile-icon {
 			cursor: pointer;
}

		.dropdown-content {
			display: none;
			position: absolute;
			right: 0;
			background-color: #f5a623;
			min-width: 160px;
			box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.2);
			z-index: 1;
}

        .dropdown-content a {
            color: black;
            padding: 12px 16px;
            text-decoration: none;
            display: block;
}

        .dropdown-content a:hover {
            background-color: #f1f1f1;
}

        .profile:hover .dropdown-content {
            display: block;
}
    
		/* Styling the form */
	   form {
	
   			background-color: #03346E;
    		padding: 20px 20px;
    		border-radius: 8px;
    		box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
    		max-width: 600px; 
    		width: 100%;
    		height: 600px;
    		color:white;
    		margin-top:40px;
    		margin-bottom: 0;
}
        
		/* Table Styles */
        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
           
           
}

        td {
            padding: 10px  ;
            border: 1px  #ddd;
            
}

        input[type="text"],
        input[type="number"],
        input[type="date"],
        input[type="time"],
        select,
        textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            background-color:#03346E;
            color:white;
}

        input[type="submit"] {
            background-color: #F95454;
    		color: white;
    		padding: 10px 15px;
    		border: none;
    		border-radius: 20px;
    		cursor: pointer;
    		width: 100%;
    		font-size: 1rem;
}

        input[type="submit"]:hover {
            background-color: #FF8A8A
}

		/* Right Image Styling */
        .right-image {
        	margin-left: 20px;
            text-align: center;
            margin-top: 80px;
            flex:1;
}
		
		.right-image img {
    		max-width: 100%;          
    		height: 500px;	
}
		
	
@media (max-width: 600px) {
    	form {
       		 padding: 15px;
}

    	td {
       		 padding: 5px;
}


  
}
		/* Footer Styles */
        footer {
            background-color: #2E2E2E;
            color: white;
            text-align: center;
            padding: 10px 0;
            width: 100%; /* Ensure the footer takes full width */
            position: relative; /* Set position relative to body */
            margin-top: auto; /* Pushes footer to the bottom */
            box-sizing: border-box; /* Include padding in the width calculation */
}
        
      .footer-content {
    		text-align: center; 
    		padding: 20px; 
    		background-color: #333; 
    		color: #fff;  
}

	.footer-logo {
    		display: flex;
    		align-items: center; /* Align logo and text vertically */
   			justify-content: center; /* Center the logo and text */
   			margin-bottom: 10px; /* Space below the logo section */
}

	.footer-logo img {
    		height: 40px; /* Adjust logo height */
    		margin-right: 10px; /* Space between logo and name */
}

	.social-icons {
   			 margin-top: 10px; /* Space above social icons */
}
	.social-icons {
    		margin-top: 20px;
    		text-align: center; /* Centers the icons horizontally */
}

	.social-icons a {
    		color: #fff;  /* White icons */
    		margin: 0 20px;  /* Adjusts spacing between icons */
    		font-size: 1.5rem;  /* Size of the icons */
   			transition: color 0.3s ease;
}

	.social-icons a:hover {
    		color: #f5a623;  /* Change color on hover */
}
	.logo {
    		display: flex;
    		align-items: center; /* Vertically centers the logo and text */
}

	.logo img {
    		height: 50px; /* Adjust height as needed */
    		margin-right: 10px; /* Space between logo and text */
}

	h1 {
    		font-size: 1.5rem; 
    		color: #fff;   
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
            <li><a href="index.jsp#events">Events</a></li>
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
                <a href="#profile">My Profile</a>
                <a href="#logout">Logout</a>
            </div>
        </div>
    </div>
</header>

    <!-- Form for insert data with validation -->
<div class="form-container">
    <form action="InsertServlet" method="post">
        <h2>Event Request Form</h2>
        <table>
            
            <tr>
                <td>Event</td>
                <td>
                    <select name="event" required>
                        <option value="" disabled selected>Select an Event</option>
                        <option value="birthday">Birthday Party</option>
                        <option value="wedding">Wedding Ceremony</option>
                        <option value="corporate">Corporate Event</option>
                        <option value="concert">Concert</option>
                        <option value="seminar">Seminar</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Client Id</td>
                <td><input type="text" name="clientId" required pattern="\d{1,10}" title="Client ID must be numeric and 1-10 digits."></td>
            </tr>
            <tr>
                <td>Event Date</td>
                <td><input type="date" name="eventDate" required></td>
            </tr>
            <tr>
                <td>Start Time</td>
                <td><input type="time" name="startTime" required></td>
            </tr>
            <tr>
                <td>End Time</td>
                <td><input type="time" name="endTime" required></td>
            </tr>
            <tr>
                <td>Guest Count</td>
                <td><input type="number" name="guestCount" required min="10" max="1000" title="Enter a valid guest count (10-1000)."></td>
            </tr>
            <tr>
                <td>Note</td>
                <td><textarea name="note"></textarea></td>
            </tr>
            <tr>
                <td colspan="2"><input type="submit" value="Submit"></td>
            </tr>
        </table>
    </form>

    <div class="right-image">
        <img src="Images/formgif.gif" alt="Event Image">
    </div>
</div>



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

<!-- Footer Section -->
<footer>

    <div class="footer-content">
        <div class="footer-logo">
            <img src="Images/ev2.png" alt="Event.lk Logo" /> 
            <h4>Events.lk</h4> 
        </div>
        <h4>Your One-Stop Solution for Event Success</h4>
        <div class="social-icons">
            <a href="https://www.facebook.com" target="_blank"><i class="fab fa-facebook-f"></i></a>
            <a href="https://www.twitter.com" target="_blank"><i class="fab fa-twitter"></i></a>
            <a href="https://www.instagram.com" target="_blank"><i class="fab fa-instagram"></i></a>
            <a href="https://www.linkedin.com" target="_blank"><i class="fab fa-linkedin-in"></i></a>
        </div>
    </div>

</footer>

</body>
</html>
