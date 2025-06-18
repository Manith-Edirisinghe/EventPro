<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Panel</title>
    <link rel="icon" type="image/png" href="Images/logo.png">
</head>
<body style="margin: 0; padding: 0;">
    <div class="sidebar" id="sidebar" 
         style="width: 250px; background-color: #001c32; height: 100vh; position: fixed; display: flex; flex-direction: column; align-items: center; padding: 20px 0; gap: 20px;">

        <!-- Logo Section -->
        <div class="logo-container">
            <a href="#"><img src="Images/logo.png" width="100px" alt="Logo"></a>
        </div>

        <!-- Admin Heading -->
        <h2 style="color: white; font-family: 'Fredoka', sans-serif; font-weight: 400;">ADMIN</h2>

        <!-- Sidebar Menu -->
        <ul class="sidebar-menu" style="list-style: none; padding: 0; width: 100%; flex-grow: 1;">
            <li style="margin: 15px 0;">
                <a href="adminProfile.jsp" style="text-decoration: none; font-family: 'Fredoka', sans-serif; font-weight: 400; color: white; padding: 10px 20px; display: block;">Dashboard</a>
            </li>
            <li style="margin: 15px 0;">
                <a href="userList.jsp" style="text-decoration: none; font-family: 'Fredoka', sans-serif; font-weight: 400; color: white; padding: 10px 20px; display: block;">Users</a>
            </li>
            <li style="margin: 15px 0;">
                <a href="event" style="text-decoration: none; font-family: 'Fredoka', sans-serif; font-weight: 400; color: white; padding: 10px 20px; display: block;">View Event</a>
            </li>
            <li style="margin: 15px 0;">
                <a href="GetAllServlet" style="text-decoration: none; font-family: 'Fredoka', sans-serif; font-weight: 400; color: white; padding: 10px 20px; display: block;">Booking</a>
            </li>
            <li style="margin: 15px 0;">
                <a href="FeedbackGetAllServlet" style="text-decoration: none; font-family: 'Fredoka', sans-serif; font-weight: 400; color: white; padding: 10px 20px; display: block;">Feedback</a>
            </li>
            <li style="margin: 15px 0;">
                <a href="adminviewPayment.jsp" style="text-decoration: none; font-family: 'Fredoka', sans-serif; font-weight: 400; color: white; padding: 10px 20px; display: block;">Payment</a>
            </li>
        </ul>

        <!-- Profile and Logout Section -->
        <div class="profile-section" 
             style="display: flex; align-items: center; gap: 10px; color: white; margin-bottom: 20px;">
            <img class="profile-icon" src="Images/user-setting.png" width="40px" alt="admin icon"
                 style="border: 2px solid #0099ff; border-radius: 50%;">
            
            <a href="login.jsp">
                <button class="logout mbtn" 
                        style="background-color: #ff3131; color: white; padding: 0.75rem 1.5rem; font-size: 1rem; border-radius: 8px; border: none; cursor: pointer; transition: background-color 0.3s ease;"
                        onmouseover="this.style.backgroundColor='#005bb5'; this.style.transform='scale(1.05)'; this.style.boxShadow='0px 10px 20px rgba(0, 0, 0, 0.2)';" 
                        onmouseout="this.style.backgroundColor='#ff3131'; this.style.transform='scale(1)'; this.style.boxShadow='none';">
                    Log Out
                </button>
            </a>
        </div>
    </div>
</body>
</html>
 
 
 