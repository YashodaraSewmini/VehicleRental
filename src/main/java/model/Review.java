package model;

import java.io.Serializable;
import java.time.LocalDate;

public class Review implements Serializable {
    private String id;
    private String vehicleId;
    private String userId;
    private String userName;
    private int rating;
    private String comment;
    private LocalDate dateSubmitted;
    private boolean isVisible;

    public Review() {
        this.dateSubmitted = LocalDate.now();
        this.isVisible = true;
    }

    public Review(String id, String vehicleId, String userId, String userName, int rating, String comment) {
        this.id = id;
        this.vehicleId = vehicleId;
        this.userId = userId;
        this.userName = userName;
        this.rating = rating;
        this.comment = comment;
        this.dateSubmitted = LocalDate.now();
        this.isVisible = true;
    }

    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getVehicleId() { return vehicleId; }
    public void setVehicleId(String vehicleId) { this.vehicleId = vehicleId; }

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public int getRating() { return rating; }
    public void setRating(int rating) { this.rating = rating; }

    public String getComment() { return comment; }
    public void setComment(String comment) { this.comment = comment; }

    public LocalDate getDateSubmitted() { return dateSubmitted; }
    public void setDateSubmitted(LocalDate dateSubmitted) { this.dateSubmitted = dateSubmitted; }

    public boolean isVisible() { return isVisible; }
    public void setVisible(boolean visible) { isVisible = visible; }

    public String getFormattedDate() {
        return dateSubmitted.toString();
    }

    @Override
    public String toString() {
        return id + "|" + vehicleId + "|" + userId + "|" + userName + "|" + rating + "|" + comment + "|" + dateSubmitted + "|" + isVisible;
    }

    public static Review fromString(String line) {
        String[] parts = line.split("\\|");
        if (parts.length < 8) return null;

        Review review = new Review();
        review.setId(parts[0]);
        review.setVehicleId(parts[1]);
        review.setUserId(parts[2]);
        review.setUserName(parts[3]);
        review.setRating(Integer.parseInt(parts[4]));
        review.setComment(parts[5]);
        review.setDateSubmitted(LocalDate.parse(parts[6]));
        review.setVisible(Boolean.parseBoolean(parts[7]));
        return review;
    }
}

