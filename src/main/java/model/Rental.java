package model;


import java.io.Serializable;

    public class Rental implements Serializable {
        private String rentalId;
        private String vehicleId;
        private String userId;
        private double totalAmount;

        public Rental() {}

        public Rental(String rentalId, String vehicleId, String userId, double totalAmount) {
            this.rentalId = rentalId;
            this.vehicleId = vehicleId;
            this.userId = userId;
            this.totalAmount = totalAmount;
        }

        public String getRentalId() { return rentalId; }
        public void setRentalId(String rentalId) { this.rentalId = rentalId; }

        public String getVehicleId() { return vehicleId; }
        public void setVehicleId(String vehicleId) { this.vehicleId = vehicleId; }

        public String getUserId() { return userId; }
        public void setUserId(String userId) { this.userId = userId; }

        public double getTotalAmount() { return totalAmount; }
        public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    }


