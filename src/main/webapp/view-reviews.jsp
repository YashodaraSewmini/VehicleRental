<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>

<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reviews for ${vehicle.fullName}</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .review-card {
            margin-bottom: 20px;
            transition: transform 0.2s;
        }
        .review-card:hover {
            transform: translateY(-5px);
        }
        .star-rating {
            color: #ffc107;
        }
        .verified-badge {
            background-color: #198754;
            color: white;
            font-size: 0.8rem;
            padding: 0.2rem 0.5rem;
            border-radius: 12px;
        }
        .review-date {
            color: #6c757d;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <h1 class="mb-4">
        <i class="fas fa-car me-2"></i> Reviews for Vehicle ${vehicle.fullName}
    </h1>

    <div class="row mb-4">
        <div class="col-md-8">
            <div class="d-flex align-items-center">
                <div class="star-rating me-2">
                    <c:forEach begin="1" end="5" varStatus="loop">
                        <i class="fas fa-star${loop.index <= averageRating ? '' : '-half-alt'}"></i>
                    </c:forEach>
                </div>
                <h4 class="mb-0">${averageRating} out of 5</h4>
            </div>
            <p>${reviews.size()} reviews for this vehicle</p>
        </div>
        <div class="col-md-4 text-end">
            <a href="${pageContext.request.contextPath}/submitReview?vehicleId=${vehicle.id}" class="btn btn-primary me-2">
                <i class="fas fa-edit"></i> Write a Review
            </a>
            <a href="${pageContext.request.contextPath}/admin/reviews" class="btn btn-secondary">
                <i class="fas fa-tachometer-alt"></i> View Dashboard
            </a>
        </div>
    </div>

    <c:forEach items="${reviews}" var="review">
        <div class="card review-card shadow-sm">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <div>
                        <div class="star-rating">
                            <c:forEach begin="1" end="5" varStatus="loop">
                                <i class="fas fa-star${loop.index <= review.rating ? '' : '-o'}"></i>
                            </c:forEach>
                        </div>
                    </div>
                    <c:if test="${review['class'].simpleName == 'VerifiedReview'}">
                            <span class="verified-badge">
                                <i class="fas fa-check-circle me-1"></i> Verified Purchase
                            </span>
                    </c:if>
                </div>

                <p class="card-text">${review.comment}</p>

                <div class="d-flex justify-content-between align-items-center">
                    <p class="mb-0">By ${review.userName}</p>
                    <span class="review-date">${review.formattedDate}</span>
                </div>
            </div>
        </div>
    </c:forEach>

    <c:if test="${empty reviews}">
        <div class="alert alert-info">
            <i class="fas fa-info-circle me-2"></i> No reviews yet for this vehicle.
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%@ include file="footer.jsp" %>