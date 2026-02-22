<%@ page import="lk.sliit.vehiclerental.vehiclerental.User" %>
<%@ page import="lk.sliit.vehiclerental.vehiclerental.vehicleOwner" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null) {
    response.sendRedirect("login.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Profile</title>
  <link rel="stylesheet" href="style.css">
</head>
<body class="profile-page">
<header class="navbar">
  <div class="logo">VehicleRental</div>
  <nav>
    <a href="index.jsp">Home</a>
    <a href="logout">Logout</a>
  </nav>
</header>

<main class="profile-container">
  <div class="profile-card">
    <h2>Welcome, <%= user.getName() %>!</h2>

    <form method="post" action="profile" class="profile-form">
      <label for="name">Name:</label>
      <input type="text" id="name" name="name" value="<%= user.getName() %>" required>

      <label for="phone">Phone:</label>
      <input type="text" id="phone" name="phone" value="<%= user.getPhone() %>" required>

      <button type="submit" class="btn profile-btn">Update Profile</button>
    </form>

    <p class="user-role">Role: <%= user instanceof vehicleOwner ? "vehicleOwner" : "Passenger" %></p>

    <div class="profile-links">
      <a href="index.jsp" class="btn outline">Back to Home</a>
    </div>
  </div>
</main>
</body>
</html>
