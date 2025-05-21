<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@include file="./header.jsp"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
    /* Modern gradient background */
    body {
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        min-height: 100vh;
    }

    /* Card styling */
    .detail-card {
        border: none;
        border-radius: 15px;
        box-shadow: 0 8px 30px rgba(0,0,0,0.12);
        overflow: hidden;
        transition: transform 0.3s ease;
    }

    .detail-card:hover {
        transform: translateY(-5px);
    }

    /* Card header styling */
    .card-title {
        color: #2c3e50;
        font-weight: 700;
        font-size: 2rem;
        letter-spacing: -0.5px;
        margin-bottom: 2rem;
        position: relative;
    }

    .card-title::after {
        content: '';
        position: absolute;
        bottom: -10px;
        left: 0;
        width: 60px;
        height: 4px;
        background: #3498db;
        border-radius: 2px;
    }

    /* Definition list styling */
    dl.row {
        padding: 20px;
        background: rgba(255,255,255,0.9);
        border-radius: 12px;
    }

    dt.col-sm-3 {
        color: #7f8c8d;
        font-weight: 500;
        padding: 12px 15px;
        background: #f8f9fa;
        border-radius: 8px;
        margin-bottom: 8px;
    }

    dd.col-sm-9 {
        color: #2c3e50;
        font-weight: 500;
        padding: 12px 15px;
        margin-bottom: 8px;
        border-left: 3px solid #3498db;
    }

    /* Availability badge */
    .badge {
        padding: 0.6em 1.2em;
        font-size: 0.9em;
        letter-spacing: 0.5px;
        border-radius: 8px;
        text-transform: uppercase;
    }

    .bg-success {
        background-color: #27ae60!important;
    }

    .bg-danger {
        background-color: #e74c3c!important;
    }

    /* Back button styling */
    .back-btn {
        background: #3498db;
        border: none;
        padding: 12px 30px;
        font-size: 1rem;
        letter-spacing: 0.5px;
        transition: all 0.3s ease;
        position: relative;
        overflow: hidden;
    }

    .back-btn:hover {
        background: #2980b9;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(52,152,219,0.3);
    }

    .back-btn::after {
        content: '←';
        position: absolute;
        left: -20px;
        transition: all 0.3s ease;
    }

    .back-btn:hover::after {
        left: 15px;
    }

    /* Responsive adjustments */
    @media (max-width: 768px) {
        dt.col-sm-3 {
            margin-bottom: 0;
            border-bottom: none;
        }

        dd.col-sm-9 {
            margin-bottom: 1rem;
            border-left: none;
            padding-left: 15px;
        }

        .card-title {
            font-size: 1.75rem;
        }
    }
</style>


<div class="container mt-4">
    <div class="card">
        <div class="card-body">
            <h2 class="card-title mb-4">Vehicle Details</h2>

            <dl class="row">
                <dt class="col-sm-3">Vehicle ID:</dt>
                <dd class="col-sm-9">${vehicle.id}</dd>

                <dt class="col-sm-3">Type:</dt>
                <dd class="col-sm-9">${vehicle.getType()}</dd>

                <dt class="col-sm-3">Make:</dt>
                <dd class="col-sm-9">${vehicle.make}</dd>

                <dt class="col-sm-3">Model:</dt>
                <dd class="col-sm-9">${vehicle.model}</dd>

                <dt class="col-sm-3">Daily Price:</dt>
                <dd class="col-sm-9">Rs.${vehicle.price}</dd>

                <dt class="col-sm-3">Availability:</dt>
                <dd class="col-sm-9">
                    <span class="badge ${vehicle.available ? 'bg-success' : 'bg-danger'}">
                        ${vehicle.available ? 'Available' : 'Not Available'}
                    </span>
                </dd>

                <c:choose>
                    <c:when test="${vehicle.getClass().simpleName == 'Car'}">
                        <dt class="col-sm-3">Number of Seats:</dt>
                        <dd class="col-sm-9">${vehicle.numDoors}</dd>
                    </c:when>

                    <c:when test="${vehicle.getClass().simpleName == 'Bike'}">
                        <dt class="col-sm-3">Engine CC:</dt>
                        <dd class="col-sm-9">${vehicle.engineCC}</dd>
                    </c:when>

                    <c:when test="${vehicle.getClass().simpleName == 'Truck'}">
                        <dt class="col-sm-3">Cargo Capacity:</dt>
                        <dd class="col-sm-9">${vehicle.cargoCapacity} tons</dd>
                    </c:when>
                </c:choose>
            </dl>

            <div class="mt-4">
                <a href="${pageContext.request.contextPath}/vehicles/list" class="btn btn-secondary">Back to List</a>

            </div>
        </div>
    </div>
</div>

<%@include file="./footer.jsp"%>
