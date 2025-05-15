<%@ page import="lk.sliit.vehiclerental.vehiclerental.User" %>
<%
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Vehicle Rental System</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<header class="navbar">
    <div class="logo">VehicleRental</div>
    <nav>
        <a href="#">Home</a>
        <a href="#">Vehicles</a>
        <a href="#">Rentals</a>
        <% if (user == null) { %>
        <a href="login.jsp">Login</a>
        <a href="register.jsp" class="btn">Register</a>
        <% } else { %>
        <a href="logout">Logout</a>
        <% } %>
    </nav>
</header>

<section class="hero" style="background-image: url('images/mypic.png');">
    <div class="overlay">
        <h1>Welcome to Vehicle Rental</h1>
        <p>Find your perfect vehicle today</p>
        <% if (user == null) { %>
        <div class="actions">
            <a href="register.jsp" class="btn">Get Started</a>
            <a href="login.jsp" class="btn outline">Login</a>
        </div>
        <% } else { %>
        <div class="user-info">
            <p>Hello, <%= user.getName() %> (<%= user instanceof com.example.vehicle_booking_system.Driver ? "Driver" : "Passenger" %>)</p>
            <a href="profile.jsp" class="btn">My Profile</a>
            <div class="profile-image">
                <img src="images/photo.jpg" alt="Profile Picture">
            </div>
        </div>
        <% } %>
    </div>
</section>

<footer>
    &copy; 2025 Vehicle Rental System. All rights reserved.
</footer>
</body>
</html>
