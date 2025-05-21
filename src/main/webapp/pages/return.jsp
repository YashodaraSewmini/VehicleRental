<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Return Vehicle</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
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
        .return-card {
            width: 420px;
            border-radius: 20px;
            box-shadow: 0 8px 40px rgba(80, 90, 140, 0.15), 0 1.5px 4px rgba(80, 90, 140, 0.08);
            background: rgba(255,255,255,0.85);
            padding: 2.2rem 2rem 1.7rem 2rem;
            margin-top: 40px;
            margin-bottom: 40px;
            backdrop-filter: blur(2px);
            border: 1px solid #e0e7ff;
            transition: box-shadow 0.3s;
        }
        .return-card h3 {
            font-weight: 700;
            color: #4f46e5;
            letter-spacing: 0.02em;
            margin-bottom: 1.5rem;
        }
        .form-label, label {
            font-weight: 500;
            color: #374151;
            margin-bottom: 0.4rem;
        }
        .form-control, .form-select, textarea {
            border-radius: 10px;
            font-size: 1.08rem;
            background: #f8fafc;
            border: 1px solid #c7d2fe;
            transition: border-color 0.2s;
        }
        .form-control:focus, .form-select:focus, textarea:focus {
            border-color: #6366f1;
            box-shadow: 0 0 0 2px #a5b4fc55;
        }
        textarea.form-control {
            min-height: 80px;
            max-height: 180px;
            resize: vertical;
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
    <div class="return-card">
        <h3 class="text-center">Return Vehicle</h3>
        <form action="${pageContext.request.contextPath}/returnVehicle" method="post">
            <div class="mb-3">
                <label class="form-label">Rental ID:</label>
                <input type="text" name="rentalId" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Vehicle ID:</label>
                <input type="text" name="vehicleId" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Condition:</label>
                <select name="condition" class="form-select">
                    <option>Excellent</option>
                    <option>Good</option>
                    <option>Fair</option>
                    <option>Poor</option>
                </select>
            </div>
            <div class="mb-3">
                <label class="form-label">Damage Description:</label>
                <textarea name="damageDescription" class="form-control" placeholder="Describe any damage if applicable..."></textarea>
            </div>
            <div class="d-flex justify-content-between">
                <button type="submit" class="btn btn-primary">Submit Return</button>
                <button type="reset" class="btn btn-secondary">Update Details</button>
            </div>
        </form>
    </div>
</div>

</body>
</html>
