package lk.sliit.vehiclerental.vehiclerental.service;

import lk.sliit.vehiclerental.vehiclerental.model.Vehicle;
import lk.sliit.vehiclerental.vehiclerental.model.Car;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class VehicleService {
    private static final String FILE_PATH = "vehicles.txt";
    private List<Vehicle> vehicles = new ArrayList<>();

    public VehicleService() {
        loadVehiclesFromFile();
    }

    public void addVehicle(Vehicle vehicle) {
        vehicles.add(vehicle);
        saveVehiclesToFile();
    }

    public List<Vehicle> getAllVehicles() {
        return vehicles;
    }

    public Vehicle getVehicleById(String id) {
        return vehicles.stream()
                .filter(v -> v.getId().equals(id))
                .findFirst()
                .orElse(null);
    }

    private void loadVehiclesFromFile() {
        try (BufferedReader reader = new BufferedReader(new FileReader(FILE_PATH))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length >= 6) {
                    Vehicle vehicle;
                    switch (parts[0]) {
                        case "Car":
                            vehicle = new Car(parts[1], parts[2], parts[3],
                                    Integer.parseInt(parts[4]),
                                    Double.parseDouble(parts[5]),
                                    Integer.parseInt(parts[6]));
                            break;
                        // Add other vehicle types as needed
                        default:
                            continue;
                    }
                    vehicle.setAvailable(Boolean.parseBoolean(parts[parts.length-1]));
                    vehicles.add(vehicle);
                }
            }
        } catch (IOException e) {
            System.out.println("No existing vehicle data found. Starting with empty list.");
        }
    }

    private void saveVehiclesToFile() {
        try (PrintWriter writer = new PrintWriter(new FileWriter(FILE_PATH))) {
            for (Vehicle vehicle : vehicles) {
                String line = vehicle.getType() + "," +
                        vehicle.getId() + "," +
                        vehicle.getMake() + "," +
                        vehicle.getModel() + "," +
                        vehicle.getYear() + "," +
                        vehicle.getDailyRate() + ",";

                if (vehicle instanceof Car) {
                    line += ((Car) vehicle).getDoors() + ",";
                }

                line += vehicle.isAvailable();
                writer.println(line);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
