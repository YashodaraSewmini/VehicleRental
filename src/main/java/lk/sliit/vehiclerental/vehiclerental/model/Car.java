package lk.sliit.vehiclerental.vehiclerental.model;

public class Car extends Vehicle {
    private int seats;

    public Car(String id, String make, String model, int year, double dailyRate, int seats) {
        super(id, make, model, year, dailyRate);
        this.seats = seats;
    }

    @Override
    public String getType() { return "Car"; }
    public int getSeats() { return seats; }
}
