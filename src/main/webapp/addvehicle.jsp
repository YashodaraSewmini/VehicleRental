<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@include file="./header.jsp"%>

<style>
    body {
        min-height: 100vh;
        background: linear-gradient(120deg, #e0eafc 0%, #cfdef3 100%);
    }
    .vehicle-form-card {
        max-width: 520px;
        margin: 48px auto 0 auto;
        border-radius: 22px;
        box-shadow: 0 8px 40px rgba(52, 90, 180, 0.10), 0 1.5px 8px rgba(52,90,180,0.08);
        background: rgba(255,255,255,0.85);
        backdrop-filter: blur(4px);
        border: 1px solid #e3e7ee;
        transition: box-shadow 0.2s;
    }
    .vehicle-form-card:hover {
        box-shadow: 0 16px 48px rgba(52, 90, 180, 0.16), 0 2px 12px rgba(52,90,180,0.11);
    }
    .vehicle-form-title {
        font-weight: 700;
        letter-spacing: 1px;
        color: #3566b7;
        text-shadow: 0 1px 0 #fff;
    }
    .form-label {
        font-weight: 500;
        color: #274472;
    }
    .form-control, .form-select {
        border-radius: 8px;
        border-color: #b3c6e0;
        box-shadow: none;
        transition: border-color 0.2s, box-shadow 0.2s;
        background: rgba(255,255,255,0.97);
    }
    .form-control:focus, .form-select:focus {
        border-color: #3566b7;
        box-shadow: 0 0 0 2px #bcd0f7;
    }
    .vehicle-form-btns {
        display: flex;
        gap: 1rem;
        justify-content: flex-end;
        margin-top: 10px;
    }
    .btn-primary {
        background: linear-gradient(90deg,#3566b7 0%,#5fa8e0 100%);
        border: none;
        font-weight: 600;
        letter-spacing: 0.5px;
        transition: background 0.18s, transform 0.12s;
        box-shadow: 0 2px 8px rgba(52,90,180,0.08);
    }
    .btn-primary:hover, .btn-primary:focus {
        background: linear-gradient(90deg,#274472 0%,#3566b7 100%);
        transform: translateY(-2px) scale(1.03);
    }
    .btn-outline-secondary {
        border-radius: 8px;
        font-weight: 500;
        color: #274472;
        border-color: #b3c6e0;
        background: rgba(255,255,255,0.8);
        transition: color 0.18s, border-color 0.18s, background 0.18s;
    }
    .btn-outline-secondary:hover, .btn-outline-secondary:focus {
        color: #fff;
        background: #274472;
        border-color: #274472;
    }
    .card-title {
        font-size: 1.15rem;
        font-weight: 600;
        letter-spacing: 0.5px;
    }
    .card {
        border-radius: 15px;
        border-width: 1.5px;
        background: rgba(255,255,255,0.95);
        box-shadow: 0 2px 8px rgba(52,90,180,0.06);
    }
</style>

<div class="vehicle-form-card p-4">
    <h2 class="mb-4 vehicle-form-title text-center">Add New Vehicle</h2>
    <form action="${pageContext.request.contextPath}/vehicles/add" method="post" autocomplete="off">
        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label">Vehicle Type</label>
                <select class="form-select" name="type" required id="vehicleType">
                    <option value="">Select Type</option>
                    <option value="Car">Car</option>
                    <option value="Bike">Bike</option>
                    <option value="Truck">Truck</option>
                </select>
            </div>
            <div class="col-md-6">
                <label class="form-label">Make</label>
                <input type="text" class="form-control" name="make" required placeholder="e.g. Toyota">
            </div>
            <div class="col-md-6">
                <label class="form-label">Model</label>
                <input type="text" class="form-control" name="model" required placeholder="e.g. Camry">
            </div>
            <div class="col-md-6">
                <label class="form-label">Daily Price (Rs.)</label>
                <input type="number"  class="form-control" name="price" required placeholder="e.g. 500">
            </div>
            <!-- Car Specific Fields -->
            <div class="col-12 car-fields" style="display: none;">
                <div class="card mb-3 border-primary">
                    <div class="card-body">
                        <h5 class="card-title text-primary">Car Details</h5>
                        <div class="row">
                            <div class="col-md-6">
                                <label class="form-label">Number of Seats</label>
                                <input type="number" class="form-control" name="numDoors" min="2" max="6" placeholder="e.g. 4">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Bike Specific Fields -->
            <div class="col-12 bike-fields" style="display: none;">
                <div class="card mb-3 border-success">
                    <div class="card-body">
                        <h5 class="card-title text-success">Bike Details</h5>
                        <div class="row">
                            <div class="col-md-6">
                                <label class="form-label">Engine CC</label>
                                <input type="text" class="form-control" name="engineCC" placeholder="e.g. 150">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Truck Specific Fields -->
            <div class="col-12 truck-fields" style="display: none;">
                <div class="card mb-3 border-warning">
                    <div class="card-body">
                        <h5 class="card-title text-warning">Truck Details</h5>
                        <div class="row">
                            <div class="col-md-6">
                                <label class="form-label">Cargo Capacity (tons)</label>
                                <input type="number" step="0.1" class="form-control" name="cargoCapacity" placeholder="e.g. 2.5">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-12 vehicle-form-btns">
                <button type="submit" class="btn btn-primary px-4">Add Vehicle</button>
                <a href="/vehicles/list" class="btn btn-outline-secondary px-4">Cancel</a>
            </div>
        </div>
    </form>
</div>

<script>
    document.getElementById('vehicleType').addEventListener('change', function() {
        document.querySelectorAll('[class$="-fields"]').forEach(div => {
            div.style.display = 'none';
        });
        if(this.value) {
            document.querySelector('.' + this.value.toLowerCase() + '-fields').style.display = 'block';
        }
    });
</script>

<%@include file="./footer.jsp"%>
