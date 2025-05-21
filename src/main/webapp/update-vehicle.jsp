<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@include file="./header.jsp"%>

<div class="container mt-4">
    <h2>Update Vehicle</h2>
    <form action="${pageContext.request.contextPath}/vehicles/update" method="post">
        <input type="hidden" name="id" value="${vehicle.id}" />
        <div class="mb-3">
            <label class="form-label">Type</label>
            <input type="text" class="form-control" name="type" value="${vehicle.type}" readonly>
        </div>
        <div class="mb-3">
            <label class="form-label">Make</label>
            <input type="text" class="form-control" name="make" value="${vehicle.make}" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Model</label>
            <input type="text" class="form-control" name="model" value="${vehicle.model}" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Price</label>
            <input type="number" class="form-control" name="price" value="${vehicle.price}" required>
        </div>
        <c:choose>
            <c:when test="${vehicle.type == 'Car'}">
                <div class="mb-3">
                    <label class="form-label">Number of Doors</label>
                    <input type="number" class="form-control" name="numDoors" value="${vehicle.numDoors}" required>
                </div>
            </c:when>
            <c:when test="${vehicle.type == 'Bike'}">
                <div class="mb-3">
                    <label class="form-label">Engine CC</label>
                    <input type="text" class="form-control" name="engineCC" value="${vehicle.engineCC}" required>
                </div>
            </c:when>
            <c:when test="${vehicle.type == 'Truck'}">
                <div class="mb-3">
                    <label class="form-label">Cargo Capacity</label>
                    <input type="number" class="form-control" name="cargoCapacity" value="${vehicle.cargoCapacity}" required>
                </div>
            </c:when>
        </c:choose>
        <button type="submit" class="btn btn-primary">Update Vehicle</button>
        <a href="${pageContext.request.contextPath}/vehicles/list" class="btn btn-secondary">Cancel</a>
    </form>
</div>

<%@include file="./footer.jsp"%>
