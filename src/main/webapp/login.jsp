<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Login</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<header class="navbar">
    <div class="logo">VehicleRental</div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="register.jsp">Register</a>
    </nav>
</header>

<div class="login-container">
    <div class="login-box">
        <h2>Welcome Back</h2>
        <form method="post" action="LoginServlet">
            <label for="email">Email:</label>
            <input type="email" name="email" id="email" required>

            <label for="password">Password:</label>
            <input type="password" name="password" id="password" required>

            <button type="submit">Login</button>

            <% String error = (String) request.getAttribute("error");
                if (error != null) { %>
            <p class="error"><%= error %></p>
            <% } %>
        </form>
        <p class="signup">Don't have an account? <a href="register.jsp">Sign up</a></p>
    </div>
</div>
</body>
</html>
