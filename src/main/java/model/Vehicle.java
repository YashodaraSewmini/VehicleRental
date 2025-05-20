package model;



    public abstract class Vehicle {
        protected String id;
        protected String make;
        protected String model;
        protected double price;
        protected boolean available;

        public Vehicle(String id, String make, String model, double price) {
            this.id = id;
            this.make = make;
            this.model = model;
            this.price = price;
            this.available = true;
        }

        // Getters
        public String getId() { return id; }
        public String getMake() { return make; }
        public String getModel() { return model; }
        public double getPrice() { return price; }
        public boolean isAvailable() { return available; }

        // Setters
        public void setPrice(double price) { this.price = price; }
        public void setAvailable(boolean available) { this.available = available; }

        // Abstract methods
        public abstract String getType();
        public abstract String toFileString();
        public abstract String getDisplayDetails();
    }


