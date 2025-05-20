package model;

    public class Car extends Vehicle {
        private int numDoors;

        public Car(String id, String make, String model, double price, int numDoors) {
            super(id, make, model, price);
            this.numDoors = numDoors;
        }

        @Override public String getType() { return "Car"; }

        @Override
        public String toFileString() {
            return String.join("|",
                    id, getType(), make, model,
                    String.valueOf(price), String.valueOf(numDoors)
            );
        }

        @Override
        public String getDisplayDetails() {
            return String.format("Car: %s %s (%d doors) - $%.2f/day",
                    make, model, numDoors, price);
        }

        // Getters & Setters
        public int getNumDoors() { return numDoors; }
        public void setNumDoors(int numDoors) { this.numDoors = numDoors; }
    }


