package service;

import jakarta.servlet.ServletContext;
import model.Rental;
import java.io.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class AdminService {
    private final String rentalsFilePath;
    private final ServletContext context;

    public AdminService(ServletContext context) {
        this.context = context;
        this.rentalsFilePath = "/data/rentals.txt";
        ensureFileExists();
    }

    private void ensureFileExists() {
        try {
            String realPath = context.getRealPath(rentalsFilePath);
            if (realPath == null) {
                System.err.println("Cannot determine real path for " + rentalsFilePath);
                return;
            }

            File file = new File(realPath);
            if (!file.exists()) {
                File parent = file.getParentFile();
                if (parent != null && !parent.exists()) {
                    parent.mkdirs();
                }
                file.createNewFile();

                // Add sample data
                try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
                    writer.write("R001|V001|U001|2025-05-01|2025-05-20|ACTIVE");
                    writer.newLine();
                    writer.write("R002|V002|U002|2025-05-10|2025-05-25|PENDING");
                    writer.newLine();
                    writer.write("R003|V003|U003|2025-04-28|2025-05-05|COMPLETED");
                    writer.newLine();
                }
            }
        } catch (IOException e) {
            System.err.println("Error creating rentals file: " + e.getMessage());
        }
    }

    public List<Rental> getAllRentals() throws IOException {
        List<Rental> rentals = new ArrayList<>();
        String realPath = context.getRealPath(rentalsFilePath);
        if (realPath == null) {
            System.err.println("Cannot determine real path for " + rentalsFilePath);
            return rentals;
        }

        File file = new File(realPath);
        if (!file.exists()) {
            return rentals;
        }

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split("\\|");
                rentals.add(new Rental(
                        parts[0], parts[1], parts[2],
                        LocalDate.parse(parts[3]),
                        LocalDate.parse(parts[4]),
                        parts[5]
                ));
            }
        }
        return rentals;
    }

    public int countActiveRentals() throws IOException {
        return (int) getAllRentals().stream()
                .filter(r -> "ACTIVE".equalsIgnoreCase(r.getStatus()))
                .count();
    }

    public int countAvailableVehicles() {
        // In a real implementation, this would query the vehicles database
        return 42;  // Sample value from screenshot
    }

    public int countRegisteredUsers() {
        // In a real implementation, this would query the users database
        return 156;  // Sample value from screenshot
    }

    public void deleteRental(String rentalId) throws IOException {
        List<Rental> rentals = getAllRentals();
        rentals.removeIf(r -> r.getId().equals(rentalId));

        String realPath = context.getRealPath(rentalsFilePath);
        if (realPath == null) {
            throw new IOException("Cannot determine real path for " + rentalsFilePath);
        }

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(realPath))) {
            for (Rental rental : rentals) {
                writer.write(rental.toString());
                writer.newLine();
            }
        }
    }

    public Rental getRentalById(String id) throws IOException {
        List<Rental> rentals = getAllRentals();
        for (Rental rental : rentals) {
            if (rental.getId().equals(id)) {
                return rental;
            }
        }
        return null;
    }

    public void updateRental(Rental updatedRental) throws IOException {
        List<Rental> rentals = getAllRentals();

        for (int i = 0; i < rentals.size(); i++) {
            if (rentals.get(i).getId().equals(updatedRental.getId())) {
                rentals.set(i, updatedRental);
                break;
            }
        }

        saveRentals(rentals);
    }

    private void saveRentals(List<Rental> rentals) throws IOException {
        String realPath = context.getRealPath(rentalsFilePath);
        if (realPath == null) {
            throw new IOException("Cannot determine real path for " + rentalsFilePath);
        }

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(realPath))) {
            for (Rental rental : rentals) {
                writer.write(rental.toString());
                writer.newLine();
            }
        }
    }

}
