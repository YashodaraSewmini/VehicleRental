package model;

import java.io.Serializable;
import java.time.LocalDate;

    public class Payment implements Serializable {
        private String paymentId;
        private String rentalId;
        private String vehicleId;
        private double amount;
        private String paymentMethod;
        private LocalDate paymentDate;

        public Payment() {
            this.paymentDate = LocalDate.now();
        }

        public Payment(String paymentId, String rentalId, String vehicleId, double amount, String paymentMethod, LocalDate paymentDate) {
            this.paymentId = paymentId;
            this.rentalId = rentalId;
            this.vehicleId = vehicleId;
            this.amount = amount;
            this.paymentMethod = paymentMethod;
            this.paymentDate = paymentDate;
        }

        // Getters and setters
        public String getPaymentId() { return paymentId; }
        public void setPaymentId(String paymentId) { this.paymentId = paymentId; }

        public String getRentalId() { return rentalId; }
        public void setRentalId(String rentalId) { this.rentalId = rentalId; }

        public String getVehicleId() { return vehicleId; }
        public void setVehicleId(String vehicleId) { this.vehicleId = vehicleId; }

        public double getAmount() { return amount; }
        public void setAmount(double amount) { this.amount = amount; }

        public String getPaymentMethod() { return paymentMethod; }
        public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

        public LocalDate getPaymentDate() { return paymentDate; }
        public void setPaymentDate(LocalDate paymentDate) { this.paymentDate = paymentDate; }

        @Override
        public String toString() {
            return paymentId + "|" + rentalId + "|" + vehicleId + "|" + amount + "|" + paymentMethod + "|" + paymentDate;
        }

        public static Payment fromString(String line) {
            String[] parts = line.split("\\|");
            if (parts.length < 6) return null;
            return new Payment(
                    parts[0], parts[1], parts[2], Double.parseDouble(parts[3]), parts[4], LocalDate.parse(parts[5])
            );
        }
    }


