package lk.sliit.vehiclerental.vehiclerental.model;
import java.time.LocalDate;

public class Rental {
    private String rentalId;
    private String vehicleId;
    private String userId;
    private LocalDate startDate;
    private LocalDate endDate;
    private double totalCost;
    private boolean isActive;

    // Constructor, getters, and setters
    public Rental(String rentalId, String vehicleId, String userId, LocalDate startDate,
                  LocalDate endDate, double totalCost) {
        this.rentalId = rentalId;
        this.vehicleId = vehicleId;
        this.userId = userId;
        this.startDate = startDate;
        this.endDate = endDate;
        this.totalCost = totalCost;
        this.isActive = true;
    }

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean active) {
        isActive = active;
    }

    public double getTotalCost() {
        return totalCost;
    }

    public void setTotalCost(double totalCost) {
        this.totalCost = totalCost;
    }

    public LocalDate getEndDate() {
        return endDate;
    }

    public void setEndDate(LocalDate endDate) {
        this.endDate = endDate;
    }

    public LocalDate getStartDate() {
        return startDate;
    }

    public void setStartDate(LocalDate startDate) {
        this.startDate = startDate;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getVehicleId() {
        return vehicleId;
    }

    public void setVehicleId(String vehicleId) {
        this.vehicleId = vehicleId;
    }

    public String getRentalId() {
        return rentalId;
    }

    public void setRentalId(String rentalId) {
        this.rentalId = rentalId;
    }
}