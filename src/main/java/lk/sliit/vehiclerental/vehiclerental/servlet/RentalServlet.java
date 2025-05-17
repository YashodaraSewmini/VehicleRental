package lk.sliit.vehiclerental.vehiclerental.servlet;

import lk.sliit.vehiclerental.vehiclerental.model.Rental;
import lk.sliit.vehiclerental.vehiclerental.model.Vehicle;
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
    private VehicleService vehicleService;
    private RentalService rentalService;

    @Override
    public void init() throws ServletException {
        vehicleService = new VehicleService();
        rentalService = new RentalService(vehicleService);
    }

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
            case "/end":
                endRental(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteRental(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getPathInfo();

        if ("/edit".equals(action)) {
            processEditRental(request, response);
            return;
        }

        // Handle rental creation
        String vehicleId = request.getParameter("vehicleId");
        String userId = (String) request.getSession().getAttribute("userId");
        LocalDate startDate = LocalDate.parse(request.getParameter("startDate"));
        LocalDate endDate = LocalDate.parse(request.getParameter("endDate"));

        String rentalId = rentalService.createRental(vehicleId, userId, startDate, endDate);

        if (rentalId != null) {
            Vehicle rentedVehicle = vehicleService.getVehicleById(vehicleId);
            if (rentedVehicle != null) {
                rentedVehicle.setAvailable(false);
                vehicleService.saveVehiclesToFile();
            }
            response.sendRedirect(request.getContextPath() + "/rentals/confirmation?id=" + rentalId);
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Failed to create rental.");
        }
    }

    private void showRentalRequestForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String vehicleId = request.getParameter("vehicleId");
        Vehicle vehicle = vehicleService.getVehicleById(vehicleId);
        if (vehicle != null) {
            request.setAttribute("vehicle", vehicle);
            request.getRequestDispatcher("/WEB-INF/views/rentals/request.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Vehicle not found for ID: " + vehicleId);
        }
    }

    private void showActiveRentals(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String userId = (String) request.getSession().getAttribute("userId");
        List<Rental> rentals = rentalService.getActiveRentals();
        request.setAttribute("rentals", rentals);
        request.getRequestDispatcher("/WEB-INF/views/rentals/dashboard.jsp").forward(request, response);
    }

    private void showConfirmationPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String rentalId = request.getParameter("id");
        Rental rental = rentalService.getRentalById(rentalId);
        if (rental != null) {
            request.setAttribute("rental", rental);
            request.setAttribute("vehicle", rental.getVehicle());
            request.getRequestDispatcher("/WEB-INF/views/rentals/confirmation.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Rental not found with ID: " + rentalId);
        }
    }

    private void endRental(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String rentalId = request.getParameter("id");
        rentalService.endRental(rentalId);
        response.sendRedirect(request.getContextPath() + "/rentals/dashboard");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String rentalId = request.getParameter("id");
        Rental rental = rentalService.getRentalById(rentalId);
        if (rental != null) {
            request.setAttribute("rental", rental);
            request.setAttribute("vehicle", rental.getVehicle());
            request.getRequestDispatcher("/WEB-INF/views/rentals/edit.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Rental not found.");
        }
    }

    private void processEditRental(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String rentalId = request.getParameter("id");
        LocalDate newStartDate = LocalDate.parse(request.getParameter("startDate"));
        LocalDate newEndDate = LocalDate.parse(request.getParameter("endDate"));

        boolean success = rentalService.editRental(rentalId, newStartDate, newEndDate);
        if (success) {
            response.sendRedirect(request.getContextPath() + "/rentals/dashboard");
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Failed to update rental.");
        }
    }

    private void deleteRental(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String rentalId = request.getParameter("id");
        boolean deleted = rentalService.deleteRental(rentalId);
        if (deleted) {
            response.sendRedirect(request.getContextPath() + "/rentals/dashboard");
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Rental not found for deletion.");
        }
    }
}
