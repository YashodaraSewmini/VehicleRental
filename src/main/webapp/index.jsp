<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="header.jsp" />

<div class="container">
    <h1>Welcome to Vehicle Rental</h1>
    <p>Find your perfect vehicle today</p>
    <div class="action-buttons">
        <a href="${pageContext.request.contextPath}/vehicles" class="btn btn-primary">Browse Vehicles</a>
        <a href="/login" class="btn btn-secondary">Login</a>
    </div>
</div>

<jsp:include page="footer.jsp" />