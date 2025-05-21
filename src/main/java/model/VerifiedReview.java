package model;

public class VerifiedReview extends Review {
    private String rentalId;
    private boolean isPurchaseVerified;

    public VerifiedReview() {
        super();
        this.isPurchaseVerified = true;
    }

    public VerifiedReview(String id, String vehicleId, String userId, String userName, int rating, String comment, String rentalId) {
        super(id, vehicleId, userId, userName, rating, comment);
        this.rentalId = rentalId;
        this.isPurchaseVerified = true;
    }

    public String getRentalId() {
        return rentalId;
    }

    public void setRentalId(String rentalId) {
        this.rentalId = rentalId;
    }

    public boolean isPurchaseVerified() {
        return isPurchaseVerified;
    }

    public void setPurchaseVerified(boolean purchaseVerified) {
        isPurchaseVerified = purchaseVerified;
    }

    @Override
    public String toString() {
        return super.toString() + "|" + rentalId + "|" + isPurchaseVerified + "|VERIFIED";
    }

    public static VerifiedReview fromString(String line) {
        String[] parts = line.split("\\|");
        if (parts.length < 11) return null;

        Review baseReview = Review.fromString(line);
        if (baseReview == null) return null;

        VerifiedReview review = new VerifiedReview();
        review.setId(baseReview.getId());
        review.setVehicleId(baseReview.getVehicleId());
        review.setUserId(baseReview.getUserId());
        review.setUserName(baseReview.getUserName());
        review.setRating(baseReview.getRating());
        review.setComment(baseReview.getComment());
        review.setDateSubmitted(baseReview.getDateSubmitted());
        review.setVisible(baseReview.isVisible());
        review.setRentalId(parts[8]);
        review.setPurchaseVerified(Boolean.parseBoolean(parts[9]));

        return review;
    }
}

