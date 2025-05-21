package servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import model.Rental;
import service.AdminService;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet(name = "AdminRentalServlet", urlPatterns = {
        "/admin/rentals/view",
        "/admin/rentals/edit",
        "/admin/rentals/delete",
        "/admin/rentals/update"
})
public class AdminRentalServlet extends HttpServlet {
    private AdminService adminService;

    @Override
    public void init() {
        adminService = new AdminService(getServletContext());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();
        String id = request.getParameter("id");

        // Check if admin is logged in
        if (request.getSession().getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        try {
            switch(action) {
                case "/admin/rentals/view":
                    viewRental(request, response, id);
                    break;

                case "/admin/rentals/edit":
                    showEditForm(request, response, id);
                    break;

                case "/admin/rentals/delete":
                    deleteRental(request, response, id);
                    break;

                default:
                    response.sendRedirect(request.getContextPath() + "/admin/dashboard");
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error processing rental action", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if admin is logged in
        if (request.getSession().getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        if (request.getServletPath().equals("/admin/rentals/update")) {
            updateRental(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        }
    }

    private void viewRental(HttpServletRequest request, HttpServletResponse response, String id)
            throws ServletException, IOException {
        Rental rental = adminService.getRentalById(id);
        request.setAttribute("rental", rental);
        request.getRequestDispatcher("/rental-details.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response, String id)
            throws ServletException, IOException {
        Rental rental = adminService.getRentalById(id);
        request.setAttribute("rental", rental);
        request.getRequestDispatcher("/edit-rental.jsp").forward(request, response);
    }

    private void deleteRental(HttpServletRequest request, HttpServletResponse response, String id)
            throws ServletException, IOException {
        adminService.deleteRental(id);
        HttpSession session = request.getSession();
        session.setAttribute("message", "Rental successfully deleted");
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    }

    private void updateRental(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");
        String vehicleId = request.getParameter("vehicleId");
        String userId = request.getParameter("userId");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");
        String status = request.getParameter("status");

        Rental rental = new Rental(
                id,
                vehicleId,
                userId,
                LocalDate.parse(startDate),
                LocalDate.parse(endDate),
                status
        );

        adminService.updateRental(rental);
        HttpSession session = request.getSession();
        session.setAttribute("message", "Rental successfully updated");
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    }
}
