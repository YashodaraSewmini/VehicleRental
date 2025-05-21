<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Vehicle Rental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="/">VehicleRental</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/reports">Reports</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/logout">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<main class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Admin Dashboard</h2>
        <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-primary">Generate Report</a>
    </div>

    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card h-100 text-center p-3">
                <h3 class="display-4 fw-bold">24</h3>
                <p class="text-muted">Active Rentals</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card h-100 text-center p-3">
                <h3 class="display-4 fw-bold">42</h3>
                <p class="text-muted">Available Vehicles</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card h-100 text-center p-3">
                <h3 class="display-4 fw-bold">156</h3>
                <p class="text-muted">Registered Users</p>
            </div>
        </div>
    </div>

    <div class="card mb-4">
        <div class="card-body">
            <h5 class="card-title mb-3">Recent Rentals</h5>

            <c:if test="${not empty message}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                        ${message}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                    <tr>
                        <th>Rental ID</th>
                        <th>Customer</th>
                        <th>Vehicle</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="rental" items="${rentals}">
                        <tr>
                            <td>${rental.id}</td>
                            <td>${rental.userId}</td>
                            <td>${rental.vehicleId}</td>
                            <td>${rental.startDate}</td>
                            <td>${rental.endDate}</td>
                            <td>
                  <span class="badge bg-${rental.status == 'ACTIVE' ? 'success' :
                                      (rental.status == 'PENDING' ? 'warning' : 'secondary')}">
                          ${rental.status}
                  </span>
                            </td>
                            <td>
                                <div class="btn-group" role="group">
                                    <a href="${pageContext.request.contextPath}/admin/rentals/edit?id=${rental.id}"
                                       class="btn btn-primary btn-sm">Edit</a>
                                    <button type="button" class="btn btn-danger btn-sm"
                                            onclick="confirmDelete('${rental.id}')">Delete</button>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</main>

<footer class="bg-dark text-white mt-auto p-4 text-center">
    <div class="container">
        <p>&copy; 2025 Vehicle Rental System</p>
    </div>
</footer>

<script>
    function confirmDelete(id) {
        if (confirm('Are you sure you want to delete this rental?')) {
            window.location.href = '${pageContext.request.contextPath}/admin/rentals/delete?id=' + id;
        }
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

