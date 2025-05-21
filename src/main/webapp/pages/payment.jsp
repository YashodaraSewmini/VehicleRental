<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Processing</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: linear-gradient(135deg, #e0e7ff 0%, #fff 100%);
        }
        .main-content {
            flex: 1 0 auto;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .payment-card {
            width: 400px;
            border-radius: 18px;
            box-shadow: 0 6px 32px rgba(60, 72, 88, 0.15);
            background: #fff;
            padding: 2rem 2rem 1.5rem 2rem;
            margin-top: 40px;
            margin-bottom: 40px;
        }
        .payment-card h3 {
            font-weight: 600;
            color: #4f46e5;
        }
        .form-check-label {
            font-size: 1rem;
        }
        .btn-success {
            background: linear-gradient(90deg, #4f46e5 0%, #22d3ee 100%);
            border: none;
            font-weight: 600;
            letter-spacing: 0.02em;
            transition: background 0.3s;
        }
        .btn-success:hover {
            background: linear-gradient(90deg, #22d3ee 0%, #4f46e5 100%);
        }
        .footer {
            flex-shrink: 0;
            background: #222;
            color: #fff;
            text-align: center;
            padding: 1rem 0;
            margin-top: auto;
        }
    </style>
</head>
<body>
<div class="main-content">
    <div class="payment-card">
        <h3 class="text-center mb-4">Payment Processing</h3>
        <form action="${pageContext.request.contextPath}/processPayment" method="post">
            <input type="hidden" name="rentalId" value="${param.rentalId}">
            <input type="hidden" name="vehicleId" value="${param.vehicleId}">
            <div class="mb-3">
                <label class="form-label">Vehicle ID:</label>
                <span class="fw-semibold">${param.vehicleId}</span>
            </div>
            <div class="mb-3">
                <label class="form-label">Total Amount:</label>
                <span class="fw-semibold text-primary">
          Rs. 200000
        </span>
            </div>
            <div class="mb-3">
                <label class="form-label">Select Payment Method:</label><br>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="paymentMethod" value="Credit Card" checked>
                    <label class="form-check-label">Credit Card</label>
                </div>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="paymentMethod" value="Cash">
                    <label class="form-check-label">Cash</label>
                </div>
            </div>
            <button type="submit" class="btn btn-success w-100 mt-2">Complete Payment</button>
        </form>
    </div>
</div>
<%@ include file="footer.jsp" %>
</body>
</html>
