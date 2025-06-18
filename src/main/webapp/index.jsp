<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="icon" type="image/png" href="Images/logo.png">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Management System</title>
    <link rel="stylesheet" href="Css/styles.css"> 
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
	
	<%
	if (request.getAttribute("message") != null) {
	%>
	<script type="text/javascript">
        alert("<%=request.getAttribute("successMessage")%>");
    </script>
	<%
	}
	%>
	
	
    <!-- Header Section -->
    <header>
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
                <a href="userProfile.jsp">My Profile</a>
                <a href="LogoutServlet">Logout</a>
            </div>
        </div>
    </div>
    
</header>
    
    <!-- Hero Section -->
    <section id="hero">
        <div class="hero-text">
            <h2>A better way to manage your events</h2>
            <p>Your Vision, Our Passion: Making Events Unforgettable!</p>
            <a href="#events" class="btn">View Events</a>
        </div>
    </section>

    
    <!-- Events Section -->
<section id="events">
    <div class="events-container">
        <!-- Event 1: Corporate Meeting -->
        <div class="event">
            <img src="Images/cm.jpg" alt="Corporate Meeting" class="event-image">
            <p class="event-note">Join us for a productive corporate meeting.</p> <!-- Note under the image -->
        </div>
        <!-- Event 2: Wedding Ceremony -->
        <div class="event">
            <img src="Images/wed.jpg" alt="Wedding Ceremony" class="event-image">
            <p class="event-note">Celebrate love at our beautiful wedding ceremony.</p> <!-- Note under the image -->
        </div>
        <!-- Event 3 birthday party-->
        <div class="event">
            <img src="Images/bd.jpg" alt="Birthday Party" class="event-image">
            <p class="event-note">A fun-filled birthday party for all ages!</p> <!-- Note under the image -->
        </div>
        <!-- Event 4 concert-->
        <div class="event">
            <img src="Images/cc.jpg" alt="Conference" class="event-image">
            <p class="event-note">Join us for an unforgettable night filled with music and excitement!</p> 
        </div>
        <!-- Event 5 seminar-->
        <div class="event">
            <img src="Images/eh.jpg" alt="Charity Gala" class="event-image">
            <p class="event-note">Enhance your knowledge and skills at our informative seminar.</p> 
        </div>
    </div>
</section>
    
    

    <!-- Features Section -->
    <section id="features">
        <h2>Why Choose Us?</h2>
        <div class="features-container">
            <div class="feature">
                <h3>Easy to Use</h3>
                <p>Our system is user-friendly and designed to streamline event planning.</p>
            </div>
            <div class="feature">
                <h3>24/7 Support</h3>
                <p>We provide round-the-clock support to ensure your event runs smoothly.</p>
            </div>
            <div class="feature">
                <h3>Customizable</h3>
                <p>Customize event settings to suit your specific needs.</p>
            </div>
        </div>
    </section>
    
    
    <!-- Footer -->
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
            <a href="https://www.linkedin.com" target="_blank"><i class="fab fa-linkedin-in"></i></a>
        </div>
    </div>
</footer>
</body>
</html>
