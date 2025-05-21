<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Feedback Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .stats-card {
            border-radius: 15px;
            transition: transform 0.3s;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
        }
        .stats-card:hover {
            transform: translateY(-5px);
        }
        .stats-icon {
            font-size: 2.5rem;
            padding: 10px;
            border-radius: 50%;
        }
        .table thead th {
            cursor: pointer;
        }
        .table thead th:hover {
            background-color: #f0f0f0;
        }
        .pagination {
            justify-content: center;
        }
        .status-badge {
            border-radius: 20px;
            padding: 0.25rem 0.75rem;
        }
        .action-buttons button {
            padding: 0.25rem 0.5rem;
            font-size: 0.875rem;
        }
    </style>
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
<body>
<div class="container-fluid mt-4">
    <h1 class="mb-4">
        <i class="fas fa-comment-dots me-2"></i> Customer Feedback Dashboard
    </h1>

    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card stats-card bg-primary text-white">
                <div class="card-body d-flex align-items-center">
                    <div class="stats-icon bg-white text-primary rounded-circle">
                        <i class="fas fa-comments"></i>
                    </div>
                    <div class="ms-3">
                        <h3 class="card-title mb-0">${statistics.totalReviews}</h3>
                        <p class="card-text">Total Reviews</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card stats-card bg-warning text-dark">
                <div class="card-body d-flex align-items-center">
                    <div class="stats-icon bg-white text-warning rounded-circle">
                        <i class="fas fa-star"></i>
                    </div>
                    <div class="ms-3">
                        <h3 class="card-title mb-0">${statistics.averageRating}/5</h3>
                        <p class="card-text">Average Rating</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card stats-card bg-success text-white">
                <div class="card-body d-flex align-items-center">
                    <div class="stats-icon bg-white text-success rounded-circle">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div class="ms-3">
                        <h3 class="card-title mb-0">${statistics.verified}</h3>
                        <p class="card-text">Verified Reviews</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="card shadow">
        <div class="card-header">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <h3 class="mb-0">Reviews</h3>
                </div>
                <div class="col-md-6">
                    <form class="d-flex" action="${pageContext.request.contextPath}/admin/reviews" method="get">
                        <input type="text" class="form-control me-2" name="vehicleId" placeholder="Filter by Vehicle ID">
                        <button class="btn btn-outline-primary" type="submit">
                            <i class="fas fa-search"></i>
                        </button>
                    </form>
                </div>
            </div>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead class="table-light">
                    <tr>
                        <th><i class="fas fa-sort me-1"></i> Vehicle ID</th>
                        <th><i class="fas fa-sort me-1"></i> User</th>
                        <th><i class="fas fa-sort me-1"></i> Rating</th>
                        <th>Comment</th>
                        <th><i class="fas fa-sort me-1"></i> Date</th>
                        <th><i class="fas fa-sort me-1"></i> Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${reviews}" var="review">
                        <tr>
                            <td>${review.vehicleId}</td>
                            <td>${review.userName}</td>
                            <td>
                                <div class="text-warning">
                                    <c:forEach begin="1" end="5" varStatus="loop">
                                        <i class="fas fa-star${loop.index <= review.rating ? '' : '-o'}"></i>
                                    </c:forEach>
                                </div>
                            </td>
                            <td>${review.comment}</td>
                            <td>${review.formattedDate}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${review['class'].simpleName == 'VerifiedReview'}">
                                        <span class="badge bg-success status-badge">Verified</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary status-badge">Public</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="action-buttons">
                                <form action="${pageContext.request.contextPath}/admin/reviews" method="post" style="display: inline;">
                                    <input type="hidden" name="reviewId" value="${review.id}">
                                    <input type="hidden" name="action" value="toggleVisibility">
                                    <button type="submit" class="btn btn-${review.visible ? 'warning' : 'success'} btn-sm">
                                        <i class="fas fa-${review.visible ? 'eye-slash' : 'eye'}"></i>
                                    </button>
                                </form>
                                <form action="${pageContext.request.contextPath}/admin/reviews" method="post" style="display: inline;">
                                    <input type="hidden" name="reviewId" value="${review.id}">
                                    <input type="hidden" name="action" value="delete">
                                    <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this review?');">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <nav>
                <ul class="pagination">
                    <li class="page-item disabled">
                        <a class="page-link" href="#" tabindex="-1" aria-disabled="true">Previous</a>
                    </li>
                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">3</a></li>
                    <li class="page-item">
                        <a class="page-link" href="#">Next</a>
                    </li>
                </ul>
            </nav>
        </div>
    </div>
</div>

<footer class="bg-dark text-white mt-auto p-4 text-center">
    <div class="container">
        <p>&copy; 2025 Vehicle Rental System</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
