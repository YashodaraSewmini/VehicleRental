package service;
import model.*;
import java.io.*;
import java.util.*;


    public class VehicleService {
        private static final String FILE_PATH = "data/vehicles.txt";

        public synchronized void addVehicle(Vehicle vehicle) throws IOException {
            File file = new File(FILE_PATH);
            File parent = file.getParentFile();
            if (parent != null && !parent.exists()) {
                parent.mkdirs(); // Create the data directory if it doesn't exist
            }
            try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
                writer.write(vehicle.toFileString());
                writer.newLine();
            }
        }

        public List<Vehicle> searchVehicles(String type, String make, String model) throws IOException {
            List<Vehicle> vehicles = new ArrayList<>();
            File file = new File(FILE_PATH);

            if (!file.exists()) return vehicles;

            try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    String[] parts = line.split("\\|");
                    if (matchesSearch(parts, type, make, model)) {
                        vehicles.add(createVehicleFromParts(parts));
                    }
                }
            }
            return vehicles;
        }

        private boolean matchesSearch(String[] parts, String type, String make, String model) {
            boolean match = true;
            if (type != null && !type.isEmpty()) match &= parts[1].equalsIgnoreCase(type);
            if (make != null && !make.isEmpty()) match &= parts[2].equalsIgnoreCase(make);
            if (model != null && !model.isEmpty()) match &= parts[3].equalsIgnoreCase(model);
            return match;
        }

        private Vehicle createVehicleFromParts(String[] parts) {
            String type = parts[1];
            String id = parts[0];
            String make = parts[2];
            String model = parts[3];
            double price = Double.parseDouble(parts[4]);

            return switch (type) {
                case "Car" -> new Car(id, make, model, price, Integer.parseInt(parts[5]));
                case "Bike" -> new Bike(id, make, model, price, parts[5]);
                case "Truck" -> new Truck(id, make, model, price, Double.parseDouble(parts[5]));
                default -> throw new IllegalArgumentException("Unknown vehicle type");
            };
        }

        public void sortVehicles(List<Vehicle> vehicles, String sortBy) {
            int n = vehicles.size();
            for (int i = 0; i < n-1; i++) {
                int minIndex = i;
                for (int j = i+1; j < n; j++) {
                    if (shouldSwap(vehicles.get(j), vehicles.get(minIndex), sortBy)) {
                        minIndex = j;
                    }
                }
                Vehicle temp = vehicles.get(i);
                vehicles.set(i, vehicles.get(minIndex));
                vehicles.set(minIndex, temp);
            }
        }

        private boolean shouldSwap(Vehicle a, Vehicle b, String sortBy) {
            if ("price".equalsIgnoreCase(sortBy)) {
                return a.getPrice() < b.getPrice();
            }
            if ("availability".equalsIgnoreCase(sortBy)) {
                return a.isAvailable() && !b.isAvailable();
            }
            return false;
        }

        public void updateVehicle(Vehicle updatedVehicle) throws IOException {
            List<Vehicle> vehicles = searchVehicles(null, null, null);
            for (int i = 0; i < vehicles.size(); i++) {
                if (vehicles.get(i).getId().equals(updatedVehicle.getId())) {
                    vehicles.set(i, updatedVehicle);
                    break;
                }
            }
            saveVehicles(vehicles);
        }

        public void deleteVehicle(String id) throws IOException {
            List<Vehicle> vehicles = searchVehicles(null, null, null);
            vehicles.removeIf(v -> v.getId().equals(id));
            saveVehicles(vehicles);
        }

        private void saveVehicles(List<Vehicle> vehicles) throws IOException {
            File file = new File(FILE_PATH);
            try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, false))) {
                for (Vehicle v : vehicles) {
                    writer.write(v.toFileString());
                    writer.newLine();
                }
            }
        }


    }


