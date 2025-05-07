<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../../../header.jsp" />

<div class="container dashboard-container">
    <h1 class="mb-4">My Rentals</h1>

    <c:choose>
        <c:when test="${empty rentals}">
            <div class="alert alert-info">
                <h4 class="alert-heading">No Active Rentals</h4>
                <p>You don't have any active rentals. <a href="/vehicles" class="alert-link">Browse our vehicles</a> to get started!</p>
            </div>
        </c:when>

        <c:otherwise>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>Rental ID</th>
                        <th>Vehicle</th>
                        <th>Rental Period</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="rental" items="${rentals}">
                        <tr>
                            <td>${rental.rentalId}</td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <img src="https://via.placeholder.com/50?text=${rental.vehicle.make.substring(0,1)}${rental.vehicle.model.substring(0,1)}"
                                         alt="${rental.vehicle.make}"
                                         class="rounded me-3">
                                    <div>
                                        <h6 class="mb-0">${rental.vehicle.make} ${rental.vehicle.model}</h6>
                                        <small class="text-muted">${rental.vehicle.year}</small>
                                    </div>
                                </div>
                            </td>
                            <td>
                                    ${rental.startDate} to ${rental.endDate}<br>
<%--                                <small class="text-muted">${rental.days} days</small>--%>
                            </td>
                            <td>
                                <span class="badge bg-success">Active</span>
                            </td>
                            <td>
                                <a href="/rentals/details?id=${rental.rentalId}" class="btn btn-sm btn-outline-primary me-1">
                                    Details
                                </a>
                                <button class="btn btn-sm btn-outline-danger">
                                    Cancel
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<style>
    .dashboard-container {
        padding: 2rem 0;
    }
    .table img {
        width: 50px;
        height: 50px;
        object-fit: cover;
    }
</style>

<jsp:include page="../../../footer.jsp" />