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
  <title>User Dashboard - Vehicle Rental System</title>
  <link rel="stylesheet" href="dahboard.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<nav class="navbar">
  <div class="logo">Vehicle Rental</div>
  <ul class="nav-links">
    <li><a href="userDashboard.jsp" class="active">Dashboard</a></li>
    <li><a href="viewBookings.jsp">My Bookings</a></li>
    <li><a href="editProfile.jsp">Profile</a></li>
    <li><a href="logout.jsp">Logout</a></li>
  </ul>
</nav>

<div class="dashboard-content">
  <div class="welcome-box">
    <h1>Welcome, <%= username %>!</h1>
    <p>Manage your vehicle rentals quickly and easily.</p>
    <a href="bookVehicle.jsp" class="btn-primary">Book a Vehicle</a>
  </div>

  <div class="quick-links">
    <div class="card">
      <i class="fas fa-car"></i>
      <h3>Book Vehicle</h3>
      <p>Choose from our wide range of vehicles.</p>
      <a href="bookVehicle.jsp">Start Booking →</a>
    </div>

    <div class="card">
      <i class="fas fa-clipboard-list"></i>
      <h3>My Bookings</h3>
      <p>View and manage your existing bookings.</p>
      <a href="viewBookings.jsp">View Bookings →</a>
    </div>

    <div class="card">
      <i class="fas fa-user-edit"></i>
      <h3>Edit Profile</h3>
      <p>Update your personal information.</p>
      <a href="editProfile.jsp">Edit Profile →</a>
    </div>

    <div class="card">
      <i class="fas fa-sign-out-alt"></i>
      <h3>Logout</h3>
      <p>Sign out of your account securely.</p>
      <a href="logout.jsp">Logout →</a>
    </div>
  </div>
</div>

</body>
</html>