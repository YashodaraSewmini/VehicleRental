package lk.sliit.vehiclerental.vehiclerental.servlet;

import lk.sliit.vehiclerental.vehiclerental.model.Rental;
import lk.sliit.vehiclerental.vehiclerental.service.RentalService;
import lk.sliit.vehiclerental.vehiclerental.service.VehicleService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "RentalServlet", urlPatterns = {"/rentals/*"})
public class RentalServlet extends HttpServlet {
    private RentalService rentalService = new RentalService();
    private VehicleService vehicleService = new VehicleService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getPathInfo();

        if (action == null || action.equals("/")) {
            action = "/dashboard";
        }

        switch (action) {
            case "/request":
                showRentalRequestForm(request, response);
                break;
            case "/dashboard":
                showActiveRentals(request, response);
                break;
            case "/confirmation":
                showConfirmationPage(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String vehicleId = request.getParameter("vehicleId");
        String userId = (String) request.getSession().getAttribute("userId");
        LocalDate startDate = LocalDate.parse(request.getParameter("startDate"));
        LocalDate endDate = LocalDate.parse(request.getParameter("endDate"));
        double dailyRate = Double.parseDouble(request.getParameter("dailyRate"));

        String rentalId = rentalService.createRental(vehicleId, userId, startDate, endDate, dailyRate);

        response.sendRedirect(request.getContextPath() + "/WEB-INF/views/rentals/confirmation?id=" + rentalId);
    }

    private void showRentalRequestForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String vehicleId = request.getParameter("vehicleId");
        request.setAttribute("vehicle", vehicleService.getVehicleById(vehicleId));
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/rentals/request.jsp");
        dispatcher.forward(request, response);
    }

    private void showActiveRentals(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String userId = (String) request.getSession().getAttribute("userId");
        List<Rental> rentals = rentalService.getActiveRentals();
        request.setAttribute("rentals", rentals);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/rentals/dashboard.jsp");
        dispatcher.forward(request, response);
    }

    private void showConfirmationPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String rentalId = request.getParameter("id");
        // In a real app, you would get the rental by ID
        request.setAttribute("rentalId", rentalId);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/rentals/confirmation.jsp");
        dispatcher.forward(request, response);
    }
}