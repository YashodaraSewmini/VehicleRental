package lk.sliit.vehiclerental.vehiclerental.service;

import lk.sliit.vehiclerental.vehiclerental.model.Rental;
import java.io.*;
import java.time.LocalDate;
import java.util.LinkedList;
import java.util.List;
import java.util.UUID;

    public class RentalService {
        private static final String FILE_PATH = "src/main/resources/rentals.txt";
        private LinkedList<Rental> activeRentals = new LinkedList<>();

        public RentalService() {
            loadRentalsFromFile();
        }

        public String createRental(String vehicleId, String userId, LocalDate startDate,
                                   LocalDate endDate, double dailyRate) {
            String rentalId = UUID.randomUUID().toString();
            long days = startDate.until(endDate).getDays();
            double totalCost = days * dailyRate;

            Rental rental = new Rental(rentalId, vehicleId, userId, startDate, endDate, totalCost);
            activeRentals.add(rental);
            saveRentalsToFile();
            return rentalId;
        }

        public List<Rental> getActiveRentals() {
            return activeRentals;
        }

        private void loadRentalsFromFile() {
            try (BufferedReader reader = new BufferedReader(new FileReader(FILE_PATH))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    String[] parts = line.split(",");
                    if (parts.length == 7) {
                        Rental rental = new Rental(
                                parts[0], parts[1], parts[2],
                                LocalDate.parse(parts[3]),
                                LocalDate.parse(parts[4]),
                                Double.parseDouble(parts[5])
                        );
                        rental.setActive(Boolean.parseBoolean(parts[6]));
                        if (rental.isActive()) {
                            activeRentals.add(rental);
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
                            rental.getVehicleId(),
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
    }
