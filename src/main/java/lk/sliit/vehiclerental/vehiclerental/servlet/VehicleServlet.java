package lk.sliit.vehiclerental.vehiclerental.servlet;

import lk.sliit.vehiclerental.vehiclerental.model.Car;
import lk.sliit.vehiclerental.vehiclerental.model.Vehicle;
import lk.sliit.vehiclerental.vehiclerental.service.VehicleService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "VehicleServlet", urlPatterns = {"/vehicles"})
public class VehicleServlet extends HttpServlet {
    private VehicleService vehicleService = new VehicleService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            // Forward to add vehicle form
            request.getRequestDispatcher("/WEB-INF/views/vehicles/add.jsp").forward(request, response);
        }
        else if ("view".equals(action)) {
            // Existing view handling
            String id = request.getParameter("id");
            Vehicle vehicle = vehicleService.getVehicleById(id);
            request.setAttribute("vehicle", vehicle);
            request.getRequestDispatcher("/WEB-INF/views/vehicles/details.jsp").forward(request, response);
        }
        else {
            // Default vehicle listing
            request.setAttribute("vehicles", vehicleService.getAllVehicles());
            request.getRequestDispatcher("/WEB-INF/views/vehicles/list.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String type = request.getParameter("type");
        String make = request.getParameter("make");
        String model = request.getParameter("model");
        int year = Integer.parseInt(request.getParameter("year"));
        double dailyRate = Double.parseDouble(request.getParameter("dailyRate"));

        Vehicle vehicle;
        if ("Car".equals(type)) {
            int seats = Integer.parseInt(request.getParameter("seats"));
            vehicle = new Car(
                    "V" + System.currentTimeMillis(),
                    make, model, year, dailyRate, seats
            );
        } else {
            // Handle other vehicle types
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid vehicle type");
            return;
        }

        vehicleService.addVehicle(vehicle);
        response.sendRedirect(request.getContextPath() + "/vehicles");
    }
}