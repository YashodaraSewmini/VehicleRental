package lk.sliit.vehiclerental.vehiclerental.service;

import lk.sliit.vehiclerental.vehiclerental.model.Rental;
import lk.sliit.vehiclerental.vehiclerental.model.Vehicle;
import java.io.*;
import java.time.LocalDate;
import java.util.LinkedList;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

public class RentalService {
    private static final String FILE_PATH = "rentals.txt";
    private LinkedList<Rental> activeRentals = new LinkedList<>();
    private final VehicleService vehicleService; // Dependency on VehicleService

    public RentalService(VehicleService vehicleService) {
        this.vehicleService = vehicleService;
        loadRentalsFromFile();
    }

    public String createRental(String vehicleId, String userId, LocalDate startDate,
                               LocalDate endDate) {
        Vehicle vehicle = vehicleService.getVehicleById(vehicleId);
        if (vehicle == null) {
            System.err.println("Error: Vehicle with ID " + vehicleId + " not found.");
            return null; // Or throw an exception
        }

        String rentalId = UUID.randomUUID().toString();
        long days = startDate.until(endDate).getDays();
        double totalCost = days * vehicle.getDailyRate(); // Use dailyRate from Vehicle

        Rental rental = new Rental(rentalId, vehicle, userId, startDate, endDate, totalCost);
        activeRentals.add(rental);
        saveRentalsToFile();
        return rentalId;
    }

    public List<Rental> getActiveRentals() {
        return activeRentals;
    }

    public Rental getRentalById(String rentalId) {
        return activeRentals.stream()
                .filter(r -> r.getRentalId().equals(rentalId))
                .findFirst()
                .orElse(null);
    }

    public void endRental(String rentalId) {
        Rental rental = getRentalById(rentalId);
        if (rental != null) {
            rental.setActive(false);
            rental.getVehicle().setAvailable(true); // Mark vehicle as available
            saveRentalsToFile();
            vehicleService.saveVehiclesToFile(); // Update vehicle availability in file
        }
    }

    private void loadRentalsFromFile() {
        try (BufferedReader reader = new BufferedReader(new FileReader(FILE_PATH))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 7) {
                    String rentalId = parts[0];
                    String vehicleId = parts[1];
                    String userId = parts[2];
                    LocalDate startDate = LocalDate.parse(parts[3]);
                    LocalDate endDate = LocalDate.parse(parts[4]);
                    double totalCost = Double.parseDouble(parts[5]);
                    boolean isActive = Boolean.parseBoolean(parts[6]);

                    Vehicle vehicle = vehicleService.getVehicleById(vehicleId);
                    if (vehicle != null) {
                        Rental rental = new Rental(rentalId, vehicle, userId, startDate, endDate, totalCost);
                        rental.setActive(isActive);
                        if (rental.isActive()) {
                            activeRentals.add(rental);
                        }
                    } else {
                        System.err.println("Warning: Rental with ID " + rentalId + " refers to a non-existent vehicle with ID " + vehicleId + ". This rental will be skipped.");
                    }
                }
            }
        } catch (IOException e) {
            System.out.println("No existing rental data found. Starting with empty list.");
        }
    }

    private void saveRentalsToFile() {
        try (PrintWriter writer = new PrintWriter(new FileWriter(FILE_PATH))) {
            for (Rental rental : activeRentals) {
                writer.println(String.join(",",
                        rental.getRentalId(),
                        rental.getVehicle().getId(), // Save Vehicle ID, not the object
                        rental.getUserId(),
                        rental.getStartDate().toString(),
                        rental.getEndDate().toString(),
                        String.valueOf(rental.getTotalCost()),
                        String.valueOf(rental.isActive())
                ));
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // Optional: Method to get rentals for a specific vehicle
    public List<Rental> getRentalsByVehicleId(String vehicleId) {
        return activeRentals.stream()
                .filter(rental -> rental.getVehicle().getId().equals(vehicleId))
                .collect(Collectors.toList());
    }
}