package service;

import model.Vehicle;
import java.util.HashMap;
import java.util.Map;

public class VehicleService {
    private static final Map<String, Vehicle> vehicles = new HashMap<>();

    static {
        // Add sample vehicles
        vehicles.put("XYZ123", new Vehicle("XYZ123", "Toyota", "Camry", 2023, 45.99));
        vehicles.put("ABC456", new Vehicle("ABC456", "Honda", "Civic", 2022, 39.99));
        vehicles.put("DEF789", new Vehicle("DEF789", "Tesla", "Model 3", 2023, 79.99));
    }

    public Vehicle getVehicleById(String id) {
        // Safety check for null/empty ID
        if (id == null || id.isEmpty()) {
            return null;
        }
        return vehicles.get(id);
    }

    public Map<String, Vehicle> getAllVehicles() {
        return new HashMap<>(vehicles);
    }
}

