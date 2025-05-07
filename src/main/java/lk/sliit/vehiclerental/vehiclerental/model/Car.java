package lk.sliit.vehiclerental.vehiclerental.model;

public class Car extends Vehicle {
    private int doors;

    public Car(String id, String make, String model, int year, double dailyRate, int doors) {
        super(id, make, model, year, dailyRate);
        this.doors = doors;
    }

    @Override
    public String getType() { return "Car"; }
    public int getDoors() { return doors; }
}
