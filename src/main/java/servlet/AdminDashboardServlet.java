package servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

import model.Rental;
import service.AdminService;

@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/admin/dashboard"})
public class AdminDashboardServlet extends HttpServlet {
    private AdminService adminService;

    @Override
    public void init() {
        adminService = new AdminService(getServletContext());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        try {
            // Get actual rentals from your file
            List<Rental> rentals = adminService.getAllRentals();

            // Add debug logs
            System.out.println("Found " + rentals.size() + " rentals");
            for (Rental r : rentals) {
                System.out.println("Rental: " + r.getId() + ", " + r.getUserId() + ", " + r.getVehicleId());
            }

            // Set as request attribute
            request.setAttribute("rentals", rentals);

            // Forward to the dashboard JSP
            request.getRequestDispatcher("/admin-dashboard.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error loading dashboard data", e);
        }
    }
}

