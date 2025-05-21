<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Receipt</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        html, body {
            height: 100%;
        }
        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: linear-gradient(120deg, #e0e7ff 0%, #f3f4f6 100%);
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .main-content {
            flex: 1 0 auto;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 80vh;
        }
        .receipt-card {
            width: 500px;
            border-radius: 20px;
            box-shadow: 0 8px 40px rgba(80, 90, 140, 0.15), 0 1.5px 4px rgba(80, 90, 140, 0.08);
            background: rgba(255,255,255,0.88);
            padding: 2.2rem 2rem 1.7rem 2rem;
            margin-top: 40px;
            margin-bottom: 40px;
            backdrop-filter: blur(2px);
            border: 1px solid #e0e7ff;
            transition: box-shadow 0.3s;
        }
        .receipt-card h3 {
            font-weight: 700;
            color: #4f46e5;
            letter-spacing: 0.02em;
            margin-bottom: 1.5rem;
        }
        .table {
            background: transparent;
            margin-bottom: 0.5rem;
        }
        .table th {
            font-weight: 600;
            color: #374151;
            background: transparent;
            border: none;
            width: 45%;
            vertical-align: middle;
        }
        .table td {
            font-weight: 500;
            color: #6366f1;
            background: transparent;
            border: none;
            vertical-align: middle;
        }
        .btn-primary {
            background: linear-gradient(90deg, #6366f1 0%, #22d3ee 100%);
            border: none;
            font-weight: 600;
            letter-spacing: 0.02em;
            border-radius: 8px;
            transition: background 0.3s, box-shadow 0.2s;
            box-shadow: 0 2px 12px 0 rgba(99,102,241,0.08);
        }
        .btn-primary:hover, .btn-primary:focus {
            background: linear-gradient(90deg, #22d3ee 0%, #6366f1 100%);
            box-shadow: 0 4px 24px 0 rgba(99,102,241,0.15);
        }
        .btn-secondary {
            font-weight: 600;
            border-radius: 8px;
            background: #e0e7ff;
            color: #4f46e5;
            border: none;
            transition: background 0.2s, color 0.2s;
        }
        .btn-secondary:hover, .btn-secondary:focus {
            background: #c7d2fe;
            color: #3730a3;
        }
        .footer {
            flex-shrink: 0;
            width: 100%;
            background: #222;
            color: #fff;
            text-align: center;
            padding: 1rem 0;
            font-size: 1rem;
            font-family: 'Segoe UI', Arial, sans-serif;
            box-shadow: 0 -2px 24px rgba(60, 72, 88, 0.08);
            letter-spacing: 0.01em;
        }
    </style>
</head>
<body>
<div class="main-content">
    <div class="receipt-card">
        <h3 class="text-center mb-4">Payment Receipt</h3>
        <table class="table">
            <tr>
                <th>Receipt Number:</th>
                <td>${payment.paymentId}</td>
            </tr>
            <tr>
                <th>Date:</th>
                <td>${payment.paymentDate}</td>
            </tr>
            <tr>
                <th>Vehicle:</th>
                <td>${payment.vehicleId}</td>
            </tr>
            <tr>
                <th>Total Paid:</th>
                <td>LKR 10000</td>
            </tr>
            <tr>
                <th>Payment Method:</th>
                <td>${payment.paymentMethod}</td>
            </tr>
        </table>
        <div class="text-center mt-3">
            <a href="${pageContext.request.contextPath}/returnVehicle" class="btn btn-primary me-2">Return another vehicle</a>
            <a href="#" onclick="window.print()" class="btn btn-secondary">Download Receipt (PDF)</a>
        </div>
    </div>
</div>
<%@ include file="footer.jsp" %>
</body>
</html>
