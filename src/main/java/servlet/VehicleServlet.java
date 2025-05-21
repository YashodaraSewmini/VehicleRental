package servlet;



import model.*;
import service.VehicleService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.*;

    @WebServlet(name = "VehicleServlet", urlPatterns = {"/vehicles/*"})
    public class VehicleServlet extends HttpServlet {
        private final VehicleService vehicleService = new VehicleService();

        protected void doGet(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {

            String action = request.getPathInfo() != null ? request.getPathInfo() : "/list";

            switch (action) {
                case "/add":
                    showAddForm(request, response);
                    break;
                case "/update":
                    showUpdateForm(request, response);
                    break;
                case "/list":
                    listVehicles(request, response);
                    break;
                case "/details":
                    showDetails(request, response);
                    break;
                default:
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        }

        protected void doPost(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {

            String action = request.getPathInfo();
            if ("/add".equals(action)) {
                addVehicle(request, response);
            } else if ("/update".equals(action)) {
                updateVehicle(request, response);
            } else if ("/delete".equals(action)) {
                deleteVehicle(request, response);
            } else {
                doGet(request, response);
            }
        }

        // Show update form with vehicle data
        private void showUpdateForm(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {
            String id = request.getParameter("id");
            List<Vehicle> vehicles = vehicleService.searchVehicles(null, null, null);
            Vehicle vehicle = vehicles.stream()
                    .filter(v -> v.getId().equals(id))
                    .findFirst()
                    .orElse(null);
            if (vehicle == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Vehicle not found");
                return;
            }
            request.setAttribute("vehicle", vehicle);
            request.getRequestDispatcher("/update-vehicle.jsp").forward(request, response);
        }

        private void updateVehicle(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {
            String id = request.getParameter("id");
            String type = request.getParameter("type");
            String make = request.getParameter("make");
            String model = request.getParameter("model");
            double price = Double.parseDouble(request.getParameter("price"));

            Vehicle updatedVehicle = switch (type) {
                case "Car" -> new Car(id, make, model, price, Integer.parseInt(request.getParameter("numDoors")));
                case "Bike" -> new Bike(id, make, model, price, request.getParameter("engineCC"));
                case "Truck" -> new Truck(id, make, model, price, Double.parseDouble(request.getParameter("cargoCapacity")));
                default -> throw new IllegalArgumentException("Invalid vehicle type");
            };

            vehicleService.updateVehicle(updatedVehicle);
            response.sendRedirect(request.getContextPath() + "/vehicles/list");
        }

        private void deleteVehicle(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {
            String id = request.getParameter("id");
            vehicleService.deleteVehicle(id);
            response.sendRedirect(request.getContextPath() + "/vehicles/list");
        }


        private void showAddForm(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {
            request.getRequestDispatcher("/add-vehicle.jsp").forward(request, response);
        }

        private void listVehicles(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {

            String type = request.getParameter("type");
            String make = request.getParameter("make");
            String model = request.getParameter("model");

            List<Vehicle> vehicles = vehicleService.searchVehicles(type, make, model);

            String sortBy = request.getParameter("sort");
            if (sortBy != null && !sortBy.isEmpty()) {
                vehicleService.sortVehicles(vehicles, sortBy);
            }

            request.setAttribute("vehicles", vehicles);
            request.getRequestDispatcher("/list-vehicles.jsp").forward(request, response);
        }

        private void showDetails(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {

            String id = request.getParameter("id");
            try {
                List<Vehicle> vehicles = vehicleService.searchVehicles(null, null, null);
                Vehicle vehicle = vehicles.stream()
                        .filter(v -> v.getId().equals(id))
                        .findFirst()
                        .orElseThrow();

                request.setAttribute("vehicle", vehicle);
                request.getRequestDispatcher("/vehicle-details.jsp").forward(request, response);

            } catch (NoSuchElementException e) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Vehicle not found");
            }
        }

        private void addVehicle(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {

            try {
                Vehicle vehicle = createVehicleFromRequest(request);
                vehicleService.addVehicle(vehicle);
                response.sendRedirect(request.getContextPath() + "/vehicles/details?id=" + vehicle.getId());

            } catch (IllegalArgumentException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid vehicle data");
            }
        }

        private Vehicle createVehicleFromRequest(HttpServletRequest request) {
            String type = request.getParameter("type");
            String id = UUID.randomUUID().toString();
            String make = request.getParameter("make");
            String model = request.getParameter("model");
            double price = Double.parseDouble(request.getParameter("price"));

            return switch (type) {
                case "Car" -> new Car(
                        id, make, model, price,
                        Integer.parseInt(request.getParameter("numDoors"))
                );
                case "Bike" -> new Bike(
                        id, make, model, price,
                        request.getParameter("engineCC")
                );
                case "Truck" -> new Truck(
                        id, make, model, price,
                        Double.parseDouble(request.getParameter("cargoCapacity"))
                );
                default -> throw new IllegalArgumentException("Invalid vehicle type");
            };
        }
    }

