<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Registration</title>
  <link rel="stylesheet" type="text/css" href="style.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
<!-- Navbar -->
<header class="navbar">
  <div class="navbar-brand">VehicleRental</div>
  <nav class="navbar-menu">
    <a href="index.jsp">Home</a>
    <a href="register.jsp">Register</a>
  </nav>
</header>


<!-- Registration Form -->
<div class="form-container">
  <div class="form-box">
    <h2>Join Our Vehicle rental Service</h2>
    <p class="subtitle">Create your account in just a few steps</p>
    <form method="post" action="register" class="registration-form">
      <div class="form-row">
        <div class="form-group">
          <label for="role">Account Type</label>
          <select name="role" id="role" required>
            <option value="">Select account type</option>
            <option value="vehicleOwner">vehicleOwner</option>
            <option value="passenger">Passenger</option>
          </select>
        </div>
        <div class="form-group">
          <label for="name">Full Name</label>
          <input type="text" name="name" id="name" required />
        </div>
      </div>

      <div class="form-group">
        <label for="email">Email Address</label>
        <input type="email" name="email" id="email" required />
      </div>

      <div class="form-group">
        <label for="phone">Phone Number</label>
        <input type="text" name="phone" id="phone" placeholder="+94" required />
      </div>

      <div class="form-row">
        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" name="password" id="password" required />
        </div>
        <div class="form-group">
          <label for="confirm-password">Confirm Password</label>
          <input type="password" id="confirm-password" name="confirm-password" required />
        </div>
      </div>

      <div class="form-group checkbox-group">
        <input type="checkbox" id="terms" name="terms" required />
        <label for="terms">I agree to the <a href="#">Terms</a></label>
      </div>

      <button type="submit" class="btn-primary">Create Account</button>
      <p class="login-link">Already have an account? <a href="login.jsp">Sign in</a></p>
    </form>
  </div>
</div>
</body>
</html>
