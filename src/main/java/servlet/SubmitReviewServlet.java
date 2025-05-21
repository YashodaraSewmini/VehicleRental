package servlet;

import model.PublicReview;
import model.Review;
import model.VerifiedReview;
import service.ReviewService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/submitReview")
public class SubmitReviewServlet extends HttpServlet {
    private ReviewService reviewService;

    @Override
    public void init() {
        reviewService = new ReviewService(getServletContext());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Forward to the review form page
        RequestDispatcher dispatcher = request.getRequestDispatcher("/submit-review.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String vehicleId = request.getParameter("vehicleId");
        String userId = request.getParameter("userId");
        String userName = request.getParameter("userName");

        // Debug output
        System.out.println("Submitted vehicleId: " + vehicleId);

        if (vehicleId == null || vehicleId.isEmpty()) {
            // Default to a known vehicle ID if not provided
            vehicleId = "XYZ123";
        }

        // Default username if not provided
        if (userName == null || userName.isEmpty()) {
            userName = "Anonymous User";
        }

        int rating = 1;
        try {
            rating = Integer.parseInt(request.getParameter("rating"));
        } catch (NumberFormatException e) {
            // Use default of 1 if parsing fails
        }

        String comment = request.getParameter("comment");
        String rentalId = request.getParameter("rentalId");
        boolean isAnonymous = "on".equals(request.getParameter("isAnonymous"));

        Review review;

        // Create appropriate review type
        if (rentalId != null && !rentalId.trim().isEmpty()) {
            review = new VerifiedReview(null, vehicleId, userId, userName, rating, comment, rentalId);
        } else {
            review = new PublicReview(null, vehicleId, userId, userName, rating, comment, isAnonymous);
        }

        reviewService.addReview(review);

        // Redirect to vehicle reviews page with the correct parameter
        response.sendRedirect(request.getContextPath() + "/vehicleReviews?id=" + vehicleId);
    }
}

