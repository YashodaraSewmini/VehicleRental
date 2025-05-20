package model;



    public class Bike extends Vehicle {
        private String engineCC;

        public Bike(String id, String make, String model, double price, String engineCC) {
            super(id, make, model, price);
            this.engineCC = engineCC;
        }

        @Override public String getType() { return "Bike"; }

        @Override
        public String toFileString() {
            return String.join("|",
                    id, getType(), make, model,
                    String.valueOf(price), engineCC
            );
        }

        @Override
        public String getDisplayDetails() {
            return String.format("Bike: %s %s (%s CC) - $%.2f/day",
                    make, model, engineCC, price);
        }

        // Getters & Setters
        public String getEngineCC() { return engineCC; }
        public void setEngineCC(String engineCC) { this.engineCC = engineCC; }
    }




