<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Rental - Admin Dashboard</title>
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
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h3 class="m-0">Edit Rental</h3>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/rentals/update" method="post" class="needs-validation" novalidate>
                <input type="hidden" name="id" value="${rental.id}">

                <div class="mb-3 row">
                    <label for="rentalId" class="col-sm-3 col-form-label">Rental ID</label>
                    <div class="col-sm-9">
                        <input type="text" class="form-control" id="rentalId" value="${rental.id}" disabled>
                    </div>
                </div>

                <div class="mb-3 row">
                    <label for="vehicleId" class="col-sm-3 col-form-label">Vehicle ID</label>
                    <div class="col-sm-9">
                        <input type="text" class="form-control" id="vehicleId" name="vehicleId" value="${rental.vehicleId}" required>
                        <div class="invalid-feedback">
                            Please provide a vehicle ID.
                        </div>
                    </div>
                </div>

                <div class="mb-3 row">
                    <label for="userId" class="col-sm-3 col-form-label">User ID</label>
                    <div class="col-sm-9">
                        <input type="text" class="form-control" id="userId" name="userId" value="${rental.userId}" required>
                        <div class="invalid-feedback">
                            Please provide a user ID.
                        </div>
                    </div>
                </div>

                <div class="mb-3 row">
                    <label for="startDate" class="col-sm-3 col-form-label">Start Date</label>
                    <div class="col-sm-9">
                        <input type="date" class="form-control" id="startDate" name="startDate" value="${rental.startDate}" required>
                        <div class="invalid-feedback">
                            Please provide a start date.
                        </div>
                    </div>
                </div>

                <div class="mb-3 row">
                    <label for="endDate" class="col-sm-3 col-form-label">End Date</label>
                    <div class="col-sm-9">
                        <input type="date" class="form-control" id="endDate" name="endDate" value="${rental.endDate}" required>
                        <div class="invalid-feedback">
                            Please provide an end date.
                        </div>
                    </div>
                </div>

                <div class="mb-3 row">
                    <label for="status" class="col-sm-3 col-form-label">Status</label>
                    <div class="col-sm-9">
                        <select class="form-select" id="status" name="status" required>
                            <option value="ACTIVE" ${rental.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                            <option value="PENDING" ${rental.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                            <option value="COMPLETED" ${rental.status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                            <option value="CANCELLED" ${rental.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                        </select>
                        <div class="invalid-feedback">
                            Please select a status.
                        </div>
                    </div>
                </div>

                <div class="mb-3 row">
                    <div class="col-sm-9 offset-sm-3">
                        <button type="submit" class="btn btn-primary">Update Rental</button>
                        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary ms-2">Cancel</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</main>

<footer class="bg-dark text-white mt-auto p-4 text-center">
    <div class="container">
        <p>&copy; 2025 Vehicle Rental System</p>
    </div>
</footer>

<script>
    // Form validation
    (function() {
        'use strict';
        window.addEventListener('load', function() {
            var forms = document.getElementsByClassName('needs-validation');
            Array.prototype.filter.call(forms, function(form) {
                form.addEventListener('submit', function(event) {
                    if (form.checkValidity() === false) {
                        event.preventDefault();
                        event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                }, false);
            });
        }, false);
    })();
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

