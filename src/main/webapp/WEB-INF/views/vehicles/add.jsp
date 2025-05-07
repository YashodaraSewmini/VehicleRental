<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../../../header.jsp" />

<div class="container">
  <h1>Add New Vehicle</h1>
  <form action="/vehicles" method="post" class="mt-4">
    <div class="mb-3">
      <label class="form-label">Vehicle Type</label>
      <select name="type" class="form-select" required>
        <option value="Car">Car</option>
        <option value="Bike">Bike</option>
        <option value="Truck">Truck</option>
      </select>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label class="form-label">Make</label>
        <input type="text" name="make" class="form-control" required>
      </div>
      <div class="col-md-6 mb-3">
        <label class="form-label">Model</label>
        <input type="text" name="model" class="form-control" required>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label class="form-label">Year</label>
        <input type="number" name="year" class="form-control" required>
      </div>
      <div class="col-md-6 mb-3">
        <label class="form-label">Daily Rate (LKR)</label>
        <input type="number" step="0.01" name="dailyRate" class="form-control" required>
      </div>
    </div>

    <div id="carFields" class="vehicle-type-fields">
      <div class="mb-3">
        <label class="form-label">Number of Doors</label>
        <input type="number" name="doors" class="form-control">
      </div>
    </div>

    <button type="submit" class="btn btn-primary">Add Vehicle</button>
  </form>
</div>

<jsp:include page="../../../footer.jsp" />