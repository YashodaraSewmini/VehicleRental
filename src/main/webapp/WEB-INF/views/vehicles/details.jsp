<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../../../header.jsp" />

<div class="container vehicle-details">
  <div class="row">
    <div class="col-md-6">
      <!-- Vehicle Image Placeholder -->
      <div class="vehicle-image mb-4">
        <img src="https://via.placeholder.com/600x400?text=${vehicle.make}+${vehicle.model}"
             alt="${vehicle.make} ${vehicle.model}"
             class="img-fluid rounded">
      </div>
    </div>

    <div class="col-md-6">
      <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
          <li class="breadcrumb-item"><a href="/">Home</a></li>
          <li class="breadcrumb-item"><a href="/vehicles">Vehicles</a></li>
          <li class="breadcrumb-item active">${vehicle.make} ${vehicle.model}</li>
        </ol>
      </nav>

      <h1 class="mb-3">${vehicle.make} ${vehicle.model} <span class="badge bg-primary">${vehicle.year}</span></h1>

      <div class="vehicle-specs mb-4">
        <div class="spec-item">
          <span class="spec-label">Daily Rate:</span>
          <span class="spec-value">LKR${vehicle.dailyRate}</span>
        </div>

        <div class="spec-item">
          <span class="spec-label">Availability:</span>
          <span class="spec-value">
                        <c:choose>
                          <c:when test="${vehicle.available}">
                            <span class="text-success">Available</span>
                          </c:when>
                          <c:otherwise>
                            <span class="text-danger">Unavailable</span>
                          </c:otherwise>
                        </c:choose>
                    </span>
        </div>

        <c:if test="${vehicle.getClass().simpleName == 'Car'}">
          <div class="spec-item">
            <span class="spec-label">seats:</span>
            <span class="spec-value">${vehicle.seats}</span>
          </div>
          <div class="spec-item">
            <span class="spec-label">Type:</span>
            <span class="spec-value">Car</span>
          </div>
        </c:if>
      </div>

      <div class="vehicle-actions mt-4">
        <a href="/vehicles" class="btn btn-outline-secondary">
          <i class="bi bi-arrow-left"></i> Back to List
        </a>

        <c:if test="${vehicle.available}">
          <a href="/rentals/request?vehicleId=${vehicle.id}" class="btn btn-primary ms-2">
            <i class="bi bi-calendar-check"></i> Rent Now
          </a>
        </c:if>
      </div>
    </div>
  </div>

  <!-- Vehicle Description Section -->
  <div class="row mt-5">
    <div class="col-12">
      <div class="card">
        <div class="card-header">
          <h3>Vehicle Details</h3>
        </div>
        <div class="card-body">
          <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam vehicula ipsum a erat lobortis fermentum.</p>
          <ul class="list-group list-group-flush">
            <li class="list-group-item">Engine: 2.0L Turbocharged</li>
            <li class="list-group-item">Transmission: Automatic</li>
            <li class="list-group-item">Fuel Economy: 28 MPG City / 35 MPG Highway</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</div>

<style>
  .vehicle-details {
    padding: 2rem 0;
  }
  .vehicle-image {
    border: 1px solid #dee2e6;
    border-radius: 0.5rem;
    overflow: hidden;
  }
  .spec-item {
    display: flex;
    margin-bottom: 0.8rem;
    padding-bottom: 0.8rem;
    border-bottom: 1px solid #eee;
  }
  .spec-label {
    font-weight: 600;
    width: 120px;
    color: #666;
  }
  .spec-value {
    flex: 1;
  }
</style>

<jsp:include page="../../../footer.jsp" />