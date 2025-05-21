package servlet;

import model.Review;
import model.Vehicle;
import service.ReviewService;
import service.VehicleService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/vehicleReviews")
public class ViewReviewsServlet extends HttpServlet {
    private ReviewService reviewService;
    private final VehicleService vehicleService = new VehicleService();

    @Override
    public void init() {
        reviewService = new ReviewService(getServletContext());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String vehicleId = request.getParameter("id");
        System.out.println("ViewReviewsServlet received vehicleId: " + vehicleId);

        if (vehicleId == null || vehicleId.isEmpty()) {
            // Use a default value instead of redirecting to error
            vehicleId = "XYZ123"; // Default to a known vehicle ID
        }

        Vehicle vehicle = vehicleService.getVehicleById(vehicleId);

        if (vehicle == null) {
            // Create a fallback vehicle object
            vehicle = new Vehicle(vehicleId, "Unknown", "Vehicle", 2023, 0.0);
        }

        List<Review> reviews = reviewService.getReviewsByVehicleId(vehicleId);

        double averageRating = 0;
        if (!reviews.isEmpty()) {
            averageRating = reviews.stream().mapToInt(Review::getRating).average().orElse(0);
        }

        request.setAttribute("vehicle", vehicle);
        request.setAttribute("reviews", reviews);
        request.setAttribute("averageRating", averageRating);

        RequestDispatcher dispatcher = request.getRequestDispatcher("/view-reviews.jsp");
        dispatcher.forward(request, response);
    }
}

