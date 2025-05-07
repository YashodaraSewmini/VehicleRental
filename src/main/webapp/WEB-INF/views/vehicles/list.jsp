<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../../../header.jsp" />

<div class="container">
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h1>Available Vehicles</h1>
    <a href="${pageContext.request.contextPath}/vehicles?action=add" class="btn btn-success">Add Vehicle</a>
  </div>

  <div class="row">
    <c:forEach var="vehicle" items="${vehicles}">
      <div class="col-md-4 mb-4">
        <div class="card vehicle-card">
          <div class="card-body">
            <h5 class="card-title">${vehicle.make} ${vehicle.model}</h5>
            <p class="card-text">
              Year: ${vehicle.year}<br>
              Daily Rate: LKR${vehicle.dailyRate}
            </p>
            <a href="/vehicles?action=view&id=${vehicle.id}" class="btn btn-info btn-sm">Details</a>
            <a href="/rentals/request?vehicleId=${vehicle.id}" class="btn btn-primary btn-sm">Rent Now</a>
          </div>
        </div>
      </div>
    </c:forEach>
  </div>
</div>

<%--<jsp:include page="../../footer.jsp" />--%>