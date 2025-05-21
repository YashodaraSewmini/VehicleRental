package servlet;

import model.Review;
import service.ReviewService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/reviews")
public class AdminReviewDashboardServlet extends HttpServlet {
    private ReviewService reviewService;

    @Override
    public void init() {
        reviewService = new ReviewService(getServletContext());
    }


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get filter parameters
        String vehicleId = request.getParameter("vehicleId");
        String minRatingParam = request.getParameter("minRating");
        String verifiedOnlyParam = request.getParameter("verifiedOnly");

        Integer minRating = null;
        if (minRatingParam != null && !minRatingParam.isEmpty()) {
            minRating = Integer.parseInt(minRatingParam);
        }

        Boolean verifiedOnly = "on".equals(verifiedOnlyParam);

        List<Review> reviews = reviewService.filterReviews(vehicleId, minRating, verifiedOnly);
        Map<String, Integer> statistics = reviewService.getReviewStatistics();

        request.setAttribute("reviews", reviews);
        request.setAttribute("statistics", statistics);

        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-dashboard.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String reviewId = request.getParameter("reviewId");

        if ("delete".equals(action) && reviewId != null) {
            reviewService.deleteReview(reviewId);
        } else if ("toggleVisibility".equals(action) && reviewId != null) {
            reviewService.toggleVisibility(reviewId);
        }

        // Redirect back to the dashboard
        response.sendRedirect(request.getContextPath() + "/admin/reviews");
    }
}

