package service;

import jakarta.servlet.ServletContext;
import model.PublicReview;
import model.Review;
import model.VerifiedReview;

import java.io.*;
import java.time.LocalDate;
import java.util.*;
import java.util.stream.Collectors;

public class ReviewService {
    private final String reviewsFilePath;
    private final ServletContext context;

    public ReviewService(ServletContext context) {
        this.context = context;
        this.reviewsFilePath = "/data/reviews.txt";
        ensureFileExists();
        System.out.println("Review file path: " + context.getRealPath(reviewsFilePath));
    }

    private void ensureFileExists() {
        try {
            String realPath = context.getRealPath(reviewsFilePath);
            if (realPath == null) {
                System.err.println("Cannot determine real path for " + reviewsFilePath);
                return;
            }
            File file = new File(realPath);
            if (!file.exists()) {
                File parent = file.getParentFile();
                if (parent != null && !parent.exists()) {
                    parent.mkdirs();
                }
                file.createNewFile();
                saveSampleReviews(file);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void saveSampleReviews(File file) throws IOException {
        List<Review> sampleReviews = new ArrayList<>();
        sampleReviews.add(new VerifiedReview("VR001", "XYZ123", "U001", "John Smith", 4,
                "Great vehicle! Smooth drive and very clean interior.", "R001"));
        sampleReviews.add(new PublicReview("PR001", "XYZ123", "U002", "Alice Johnson", 3,
                "Good performance but the AC wasn't very effective.", false));
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (Review review : sampleReviews) {
                writer.write(review.toString());
                writer.newLine();
            }
        }
    }

    public List<Review> getAllReviews() throws IOException {
        List<Review> reviews = new ArrayList<>();
        String realPath = context.getRealPath(reviewsFilePath);
        if (realPath == null) {
            System.err.println("Cannot determine real path for " + reviewsFilePath);
            return reviews;
        }
        File file = new File(realPath);
        if (!file.exists()) {
            return reviews;
        }
        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (line.trim().isEmpty()) continue;
                if (line.endsWith("VERIFIED")) {
                    VerifiedReview review = VerifiedReview.fromString(line);
                    if (review != null) reviews.add(review);
                } else if (line.endsWith("PUBLIC")) {
                    PublicReview review = PublicReview.fromString(line);
                    if (review != null) reviews.add(review);
                }
            }
        }
        return reviews;
    }

    public void saveAllReviews(List<Review> reviews) throws IOException {
        String realPath = context.getRealPath(reviewsFilePath);
        if (realPath == null) {
            throw new IOException("Cannot determine real path for " + reviewsFilePath);
        }
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(realPath))) {
            for (Review review : reviews) {
                writer.write(review.toString());
                writer.newLine();
            }
        }
    }

    public List<Review> getReviewsByVehicleId(String vehicleId) throws IOException {
        // Safely handle null values
        if (vehicleId == null || vehicleId.isEmpty()) {
            return new ArrayList<>();
        }

        return getAllReviews().stream()
                .filter(review -> review.getVehicleId().equals(vehicleId) && review.isVisible())
                .sorted(Comparator.comparing(Review::getDateSubmitted).reversed())
                .collect(Collectors.toList());
    }

    public void addReview(Review review) throws IOException {
        List<Review> reviews = getAllReviews();
        String prefix = (review instanceof VerifiedReview) ? "VR" : "PR";
        String id = prefix + String.format("%03d", reviews.size() + 1);
        review.setId(id);
        reviews.add(review);
        saveAllReviews(reviews);
        System.out.println("Added review with ID: " + id + " for vehicle: " + review.getVehicleId());
    }

    public void deleteReview(String reviewId) throws IOException {
        List<Review> reviews = getAllReviews();
        reviews.removeIf(review -> review.getId().equals(reviewId));
        saveAllReviews(reviews);
    }

    public void toggleVisibility(String reviewId) throws IOException {
        List<Review> reviews = getAllReviews();
        for (Review review : reviews) {
            if (review.getId().equals(reviewId)) {
                review.setVisible(!review.isVisible());
                break;
            }
        }
        saveAllReviews(reviews);
    }

    public Map<String, Integer> getReviewStatistics() throws IOException {
        List<Review> reviews = getAllReviews();
        Map<String, Integer> stats = new HashMap<>();
        stats.put("totalReviews", reviews.size());
        stats.put("averageRating", calculateAverageRating(reviews));
        stats.put("verified", (int) reviews.stream().filter(r -> r instanceof VerifiedReview).count());
        return stats;
    }

    private int calculateAverageRating(List<Review> reviews) {
        if (reviews.isEmpty()) return 0;
        int sum = reviews.stream().mapToInt(Review::getRating).sum();
        return Math.round((float) sum / reviews.size());
    }

    public List<Review> filterReviews(String vehicleId, Integer minRating, Boolean verifiedOnly) throws IOException {
        List<Review> allReviews = getAllReviews();
        return allReviews.stream()
                .filter(r -> vehicleId == null || vehicleId.isEmpty() || r.getVehicleId().equals(vehicleId))
                .filter(r -> minRating == null || r.getRating() >= minRating)
                .filter(r -> !verifiedOnly || r instanceof VerifiedReview)
                .filter(Review::isVisible)
                .sorted(Comparator.comparing(Review::getDateSubmitted).reversed())
                .collect(Collectors.toList());
    }
}

