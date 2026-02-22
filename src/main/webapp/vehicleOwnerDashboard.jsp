<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Owner Dashboard - Vehicle Rental System</title>
    <link rel="stylesheet" href="ownerDashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<nav class="navbar">
    <div class="logo">Vehicle Rental</div>
    <ul class="nav-links">
        <li><a href="vehicleOwnerDashboard.jsp" class="active">Dashboard</a></li>
        <li><a href="addVehicle.jsp">Add Vehicle</a></li>
        <li><a href="vehicleList.jsp">My Vehicles</a></li>
        <li><a href="ownerBookings.jsp">Bookings</a></li>
        <li><a href="profile.jsp">Profile</a></li>
        <li><a href="logout">Logout</a></li>
    </ul>
</nav>

<div class="dashboard-content">
    <div class="welcome-box">
        <h1>Welcome, <%= username %>!</h1>
        <p>Manage your vehicles, view bookings, and update your profile.</p>
        <a href="addVehicle.jsp" class="btn-primary">Add New Vehicle</a>
    </div>

    <div class="quick-links">
        <div class="card">
            <i class="fas fa-plus-circle"></i>
            <h3>Add Vehicle</h3>
            <p>Register a new vehicle for rental.</p>
            <a href="addVehicle.jsp">Add Now →</a>
        </div>

        <div class="card">
            <i class="fas fa-car"></i>
            <h3>My Vehicles</h3>
            <p>View and manage listed vehicles.</p>
            <a href="vehicleList.jsp">View Vehicles →</a>
        </div>

        <div class="card">
            <i class="fas fa-calendar-check"></i>
            <h3>Bookings</h3>
            <p>See who has booked your vehicles.</p>
            <a href="ownerBookings.jsp">View Bookings →</a>
        </div>

        <div class="card">
            <i class="fas fa-user-edit"></i>
            <h3>Edit Profile</h3>
            <p>Update your contact and profile information.</p>
            <a href="profile.jsp">Edit Profile →</a>
        </div>
    </div>
</div>

</body>
</html>