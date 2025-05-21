package servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import model.CSVReport;
import model.PDFReport;
import model.ReportGenerator;
import service.ReportService;

@WebServlet(name = "AdminReportServlet", urlPatterns = {"/admin/reports"})
public class AdminReportServlet extends HttpServlet {
    private ReportService reportService;

    @Override
    public void init() {
        reportService = new ReportService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.getRequestDispatcher("/admin-reports.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String reportType = request.getParameter("reportType");
        String filename = "report_" + System.currentTimeMillis() +
                (reportType.equals("pdf") ? ".pdf" : ".csv");

        ReportGenerator generator;
        if (reportType.equals("pdf")) {
            generator = new PDFReport();
        } else {
            generator = new CSVReport();
        }

        reportService.generateAndSaveReport(generator, filename);

        // Add success message to request
        request.setAttribute("message", "Report successfully generated: " + filename);
        request.getRequestDispatcher("/admin-reports.jsp").forward(request, response);
    }
}

