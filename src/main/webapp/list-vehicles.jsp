<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@include file="./header.jsp"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<style>
    /* Vehicle Inventory Section */
    .vehicle-inventory-grid .col {
        display: flex;
    }

    /* Vehicle Card Styles */
    .vehicle-card {
        border-radius: 18px;
        box-shadow: 0 4px 24px rgba(52,90,180,0.10), 0 1.5px 5px rgba(0,0,0,0.04);
        border: 1.5px solid #e5e7eb;
        background: linear-gradient(135deg, #f8fafc 60%, #e0e7ef 100%);
        transition: transform 0.18s, box-shadow 0.18s, border-color 0.18s;
        overflow: hidden;
        position: relative;
        margin-bottom: 1.2rem;
    }
    .vehicle-card:hover {
        transform: translateY(-6px) scale(1.025);
        box-shadow: 0 12px 32px rgba(52,90,180,0.15), 0 1.5px 5px rgba(0,0,0,0.07);
        border-color: #2563eb;
    }
    .vehicle-card .card-title {
        color: #1e293b;
        font-size: 1.18rem;
        font-weight: 700;
        margin-bottom: 0.6rem;
        letter-spacing: 0.2px;
    }
    .vehicle-card .card-text {
        color: #64748b;
        font-size: 1.02rem;
        margin-bottom: 0.8rem;
        min-height: 32px;
    }

    /* Badge styling */
    .vehicle-badge {
        font-size: 0.9rem;
        padding: 0.45em 1.1em;
        border-radius: 12px;
        font-weight: 600;
        letter-spacing: 0.5px;
        text-transform: uppercase;
        background: #f1f5f9;
        color: #2563eb;
        box-shadow: 0 1px 4px rgba(52,90,180,0.04);
    }
    .vehicle-badge.bg-success {
        background: #d1fae5 !important;
        color: #16a34a !important;
    }
    .vehicle-badge.bg-danger {
        background: #fee2e2 !important;
        color: #dc2626 !important;
    }

    /* Card Button Styles */
    .vehicle-card .btn {
        min-width: 80px;
        font-weight: 600;
        border-radius: 8px;
        font-size: 0.98rem;
        letter-spacing: 0.2px;
        box-shadow: 0 2px 8px rgba(52,90,180,0.05);
        margin-right: 0.3rem;
    }
    .vehicle-card .btn-warning {
        background: linear-gradient(90deg, #fbbf24 0%, #fde68a 100%);
        color: #1e293b;
        border: none;
    }
    .vehicle-card .btn-warning:hover,
    .vehicle-card .btn-warning:focus {
        background: linear-gradient(90deg, #f59e42 0%, #fbbf24 100%);
        color: #fff;
    }
    .vehicle-card .btn-danger {
        background: linear-gradient(90deg, #ef4444 0%, #fca5a5 100%);
        border: none;
    }
    .vehicle-card .btn-danger:hover,
    .vehicle-card .btn-danger:focus {
        background: linear-gradient(90deg, #b91c1c 0%, #ef4444 100%);
        color: #fff;
    }

    /* Responsive adjustments */
    @media (max-width: 768px) {
        .vehicle-card {
            margin-bottom: 1.5rem;
        }
    }
</style>

<div class="d-flex justify-content-between align-items-center mb-4">
    <div class="d-flex justify-content-between align-items-center">



    </div>

    <h2 class="mb-0">Vehicle Inventory</h2>
    <a href="${pageContext.request.contextPath}/vehicles/add" class="btn btn-success">
        Add Vehicle
    </a>
</div>

<div class="card mb-4">
    <div class="card-body">
        <form class="row g-3">
            <div class="col-md-3">
                <select class="form-select" name="type">
                    <option value="">All Types</option>
                    <option value="Car" ${param.type eq 'Car' ? 'selected' : ''}>Cars</option>
                    <option value="Bike" ${param.type eq 'Bike' ? 'selected' : ''}>Bikes</option>
                    <option value="Truck" ${param.type eq 'Truck' ? 'selected' : ''}>Trucks</option>
                </select>
            </div>
            <div class="col-md-3">
                <input type="text" class="form-control" placeholder="Make" name="make" value="${param.make}">
            </div>
            <div class="col-md-3">
                <input type="text" class="form-control" placeholder="Model" name="model" value="${param.model}">
            </div>
            <div class="col-md-3">
                <button type="submit" class="btn btn-primary w-100">Search</button>
            </div>
        </form>
    </div>
</div>

<div class="card">
    <div class="card-body">
        <div class="d-flex justify-content-between mb-3">
            <h5 class="card-title">Search Results</h5>
            <div>
                <a href="?sort=price" class="btn btn-outline-secondary btn-sm">Sort by Price</a>
                <a href="?sort=availability" class="btn btn-outline-secondary btn-sm">Sort by Availability</a>
            </div>
        </div>
        <div class="row row-cols-1 row-cols-md-3 g-4">
            <c:forEach items="${vehicles}" var="vehicle">
                <div class="col">
                    <div class="card h-100 vehicle-card">
                        <div class="card-body">
                            <h5 class="card-title">${vehicle.make} ${vehicle.model}</h5>
                            <p class="card-text">${vehicle.getDisplayDetails()}</p>
                            <p class="card-text">
                                <span class="badge ${vehicle.available ? 'bg-success' : 'bg-danger'}">
                                        ${vehicle.available ? 'Available' : 'Not Available'}
                                </span>
                            </p>
                            <div class="d-flex justify-content-between align-items-center">
                                <a href="${pageContext.request.contextPath}/vehicles/update?id=${vehicle.id}" class="btn btn-warning btn-sm me-2">Update</a>
                                <form action="${pageContext.request.contextPath}/vehicles/delete" method="post" style="display:inline;">
                                    <input type="hidden" name="id" value="${vehicle.id}">
                                    <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this vehicle?');">Delete</button>
                                </form>

                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>

<%@include file="./footer.jsp"%>
