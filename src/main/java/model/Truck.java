package model;


    public class Truck extends Vehicle {
        private double cargoCapacity;

        public Truck(String id, String make, String model, double price, double cargoCapacity) {
            super(id, make, model, price);
            this.cargoCapacity = cargoCapacity;
        }

        @Override public String getType() { return "Truck"; }

        @Override
        public String toFileString() {
            return String.join("|",
                    id, getType(), make, model,
                    String.valueOf(price), String.valueOf(cargoCapacity)
            );
        }

        @Override
        public String getDisplayDetails() {
            return String.format("Truck: %s %s (%.1f tons capacity) - $%.2f/day",
                    make, model, cargoCapacity, price);
        }

        // Getters & Setters
        public double getCargoCapacity() { return cargoCapacity; }
        public void setCargoCapacity(double cargoCapacity) { this.cargoCapacity = cargoCapacity; }
    }


