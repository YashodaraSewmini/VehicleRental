<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Submit Your Review</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .star-rating {
            color: #ccc;
            font-size: 24px;
            cursor: pointer;
        }
        .star-rating .filled {
            color: #ffc107;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">Submit Your Review</h4>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/submitReview" method="post" id="reviewForm">
                        <!-- If param.vehicleId is empty, use a default value -->
                        <input type="hidden" name="vehicleId" value="${not empty param.vehicleId ? param.vehicleId : 'XYZ123'}">
                        <input type="hidden" name="userId" value="${not empty sessionScope.userId ? sessionScope.userId : 'U001'}">
                        <input type="hidden" name="userName" value="${not empty sessionScope.userName ? sessionScope.userName : 'Anonymous User'}">
                        <input type="hidden" name="rentalId" value="${param.rentalId}">

                        <div class="mb-3">
                            <label class="form-label">Rating:</label>
                            <div class="star-rating-container">
                                <div class="star-rating" id="starRating">
                                    <i class="fas fa-star" data-rating="1"></i>
                                    <i class="fas fa-star" data-rating="2"></i>
                                    <i class="fas fa-star" data-rating="3"></i>
                                    <i class="fas fa-star" data-rating="4"></i>
                                    <i class="fas fa-star" data-rating="5"></i>
                                </div>
                                <input type="hidden" name="rating" id="ratingInput" value="1">
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="comment" class="form-label">Your Review:</label>
                            <textarea class="form-control" id="comment" name="comment" rows="5" required></textarea>
                        </div>

                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" id="isAnonymous" name="isAnonymous">
                            <label class="form-check-label" for="isAnonymous">Post anonymously</label>
                        </div>

                        <button type="submit" class="btn btn-primary">Submit Review</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const stars = document.querySelectorAll('.star-rating i');
        const ratingInput = document.getElementById('ratingInput');

        stars.forEach(star => {
            star.addEventListener('click', function() {
                const rating = this.getAttribute('data-rating');
                ratingInput.value = rating;

                // Update star visualization
                stars.forEach(s => {
                    if (s.getAttribute('data-rating') <= rating) {
                        s.classList.add('filled');
                    } else {
                        s.classList.remove('filled');
                    }
                });
            });
        });

        // Initialize with 1 star
        stars[0].classList.add('filled');
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%@ include file="footer.jsp" %>