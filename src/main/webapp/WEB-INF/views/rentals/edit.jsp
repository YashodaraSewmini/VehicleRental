<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="../../../header.jsp" />

<div class="container mt-5">
  <h1>Edit Rental</h1>

  <form action="${pageContext.request.contextPath}/rentals/edit" method="post">
    <input type="hidden" name="id" value="${rental.rentalId}" />

    <div class="mb-3">
      <label class="form-label">Vehicle</label>
      <input type="text" class="form-control"
             value="${vehicle.make} ${vehicle.model} (${vehicle.year})" disabled />
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label class="form-label">Start Date</label>
        <input type="date" name="startDate" class="form-control"
               value="${rental.startDate}" required />
      </div>
      <div class="col-md-6 mb-3">
        <label class="form-label">End Date</label>
        <input type="date" name="endDate" class="form-control"
               value="${rental.endDate}" required />
      </div>
    </div>

    <button type="submit" class="btn btn-success">Update Rental</button>
    <a href="${pageContext.request.contextPath}/rentals/dashboard"
       class="btn btn-secondary ms-2">Cancel</a>
  </form>
</div>

<jsp:include page="../../../footer.jsp" />
