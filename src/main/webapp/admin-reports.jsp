<%@ page contentType="text/html;charset=UTF-8" language="java" %>


<!DOCTYPE html>
<html>
<head>
    <title>System Reports - Vehicle Rental</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="/assets/css/style.css" rel="stylesheet">
    <!-- jsPDF and autoTable for PDF export -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.7.0/jspdf.plugin.autotable.min.js"></script>
</head>
<body class="d-flex flex-column min-vh-100">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="/">VehicleRental</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="/admin/dashboard">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/admin/reports">Reports</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/admin/logout">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<main class="container mt-4">
    <h2 class="mb-4">System Reports</h2>
    <div class="card mb-4">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/reports/generate" method="post" class="row g-3 align-items-end">
                <div class="col-md-5">
                    <label class="form-label">Report Type</label>
                    <select class="form-select" name="reportType">
                        <option value="rental">Rental Activity</option>
                        <option value="revenue">Revenue Report</option>
                    </select>
                </div>
                <div class="col-md-5">
                    <label class="form-label">Time Period</label>
                    <select class="form-select" name="timePeriod">
                        <option value="7">Last 7 Days</option>
                        <option value="30">Last 30 Days</option>
                        <option value="90">Last 90 Days</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-danger w-100">Generate Report</button>
                </div>
            </form>
        </div>
    </div>

    <div class="card mb-4">
        <div class="card-body">
            <h5 class="card-title">Rental Activity Overview</h5>
            <div style="height: 200px; background-color: #f8f9fa; border-radius: 8px; display: flex; align-items: center; justify-content: center; color: #adb5bd;">
                [Chart visualization would appear here]
            </div>
        </div>
    </div>

    <div class="card mb-4">
        <div class="card-body">
            <h5 class="card-title mb-3">Detailed Report Data</h5>
            <div class="table-responsive">
                <table class="table" id="reportTable">
                    <thead>
                    <tr>
                        <th>Date</th>
                        <th>Rentals</th>
                        <th>Returns</th>
                        <th>Revenue</th>
                        <th>Vehicles Rented</th>
                    </tr>
                    </thead>
                    <tbody>
                    <tr>
                        <td>2025-05-01</td>
                        <td>6</td>
                        <td>3</td>
                        <td>LKR 1,250,000</td>
                        <td>9</td>
                    </tr>
                    <tr>
                        <td>2025-05-02</td>
                        <td>12</td>
                        <td>7</td>
                        <td>LKR 1,850,000</td>
                        <td>9</td>
                    </tr>
                    <tr>
                        <td>2025-05-03</td>
                        <td>10</td>
                        <td>6</td>
                        <td>LKR 1,540,000</td>
                        <td>9</td>
                    </tr>
                    <tr>
                        <td>2025-05-04</td>
                        <td>15</td>
                        <td>1</td>
                        <td>LKR 2,120,000</td>
                        <td>12</td>
                    </tr>
                    </tbody>
                </table>
            </div>
            <div class="mt-3 text-end">
                <button class="btn btn-info me-2" onclick="exportToCSV()">Export as CSV</button>
                <button class="btn btn-danger me-2" onclick="exportToPDF()">Export as PDF</button>
                <button class="btn btn-primary" onclick="window.print()">Print Report</button>
            </div>
        </div>
    </div>
</main>

<%@ include file="footer.jsp" %>

<script>
    function exportToCSV() {
        let csv = [];
        const rows = document.querySelectorAll("#reportTable tr");
        for (let row of rows) {
            let cols = row.querySelectorAll("th,td");
            let rowData = [];
            for (let col of cols) {
                // Remove commas from cell text to avoid CSV issues
                rowData.push('"' + col.innerText.replace(/"/g, '""') + '"');
            }
            csv.push(rowData.join(","));
        }
        // Download
        let csvFile = new Blob([csv.join("\n")], { type: "text/csv" });
        let downloadLink = document.createElement("a");
        downloadLink.download = "report.csv";
        downloadLink.href = window.URL.createObjectURL(csvFile);
        downloadLink.style.display = "none";
        document.body.appendChild(downloadLink);
        downloadLink.click();
        document.body.removeChild(downloadLink);
    }

    function exportToPDF() {
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF();
        doc.text("Vehicle Rental System Report", 14, 16);
        doc.autoTable({ html: '#reportTable', startY: 24 });
        doc.save('report.pdf');
    }
</script>
</body>
</html>

