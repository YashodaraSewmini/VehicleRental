package model;

public class PublicReview extends Review {
    private boolean isAnonymous;

    public PublicReview() {
        super();
        this.isAnonymous = false;
    }

    public PublicReview(String id, String vehicleId, String userId, String userName, int rating, String comment, boolean isAnonymous) {
        super(id, vehicleId, userId, userName, rating, comment);
        this.isAnonymous = isAnonymous;
    }

    public boolean isAnonymous() {
        return isAnonymous;
    }

    public void setAnonymous(boolean anonymous) {
        isAnonymous = anonymous;
    }

    @Override
    public String getUserName() {
        return isAnonymous ? "Anonymous User" : super.getUserName();
    }

    @Override
    public String toString() {
        return super.toString() + "|" + isAnonymous + "|PUBLIC";
    }

    public static PublicReview fromString(String line) {
        String[] parts = line.split("\\|");
        if (parts.length < 10) return null;

        Review baseReview = Review.fromString(line);
        if (baseReview == null) return null;

        PublicReview review = new PublicReview();
        review.setId(baseReview.getId());
        review.setVehicleId(baseReview.getVehicleId());
        review.setUserId(baseReview.getUserId());
        review.setUserName(baseReview.getUserName());
        review.setRating(baseReview.getRating());
        review.setComment(baseReview.getComment());
        review.setDateSubmitted(baseReview.getDateSubmitted());
        review.setVisible(baseReview.isVisible());
        review.setAnonymous(Boolean.parseBoolean(parts[8]));

        return review;
    }
}

