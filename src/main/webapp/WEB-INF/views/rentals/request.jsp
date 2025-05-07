<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../../../header.jsp" />

<div class="container rental-container">
    <div class="row">
        <div class="col-md-8 mx-auto">
            <div class="card rental-card">
                <div class="card-header bg-primary text-white">
                    <h3 class="mb-0">Rental Request</h3>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/rentals" method="post">
                        <input type="hidden" name="vehicleId" value="${vehicle.id}">
                        <input type="hidden" name="dailyRate" value="${vehicle.dailyRate}">

                        <div class="mb-4">
                            <h4>${vehicle.make} ${vehicle.model} (${vehicle.year})</h4>
                            <p class="text-muted">Daily Rate: LKR${vehicle.dailyRate}/day</p>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="startDate" class="form-label">Start Date</label>
                                <input type="date" id="startDate" name="startDate"
                                       class="form-control" required
                                       min="${java.time.LocalDate.now()}">
                            </div>
                            <div class="col-md-6">
                                <label for="endDate" class="form-label">End Date</label>
                                <input type="date" id="endDate" name="endDate"
                                       class="form-control" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Estimated Total</label>
                            <div class="total-display bg-light p-3 rounded">
                                <h5 id="totalAmount">LKR0.00</h5>
                                <small class="text-muted" id="daysCount">0 days</small>
                            </div>
                        </div>

                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="/vehicles" class="btn btn-secondary me-md-2">Cancel</a>
                            <button type="submit" class="btn btn-primary">Confirm Rental</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const startDate = document.getElementById('startDate');
        const endDate = document.getElementById('endDate');
        const totalAmount = document.getElementById('totalAmount');
        const daysCount = document.getElementById('daysCount');
        const dailyRate = ${vehicle.dailyRate};

        function calculateTotal() {
            if (startDate.value && endDate.value) {
                const start = new Date(startDate.value);
                const end = new Date(endDate.value);
                const diffTime = Math.max(end - start, 0);
                const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24)) + 1;

                daysCount.textContent = diffDays + (diffDays === 1 ? ' day' : ' days');
                totalAmount.textContent = 'LKR' + (diffDays * dailyRate).toFixed(2);
            }
        }

        startDate.addEventListener('change', calculateTotal);
        endDate.addEventListener('change', calculateTotal);
    });
</script>

<style>
    .rental-container {
        padding: 2rem 0;
    }
    .rental-card {
        border: none;
        box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
    }
    .total-display {
        border-left: 4px solid #4a6baf;
    }
</style>

<jsp:include page="../../../footer.jsp" />