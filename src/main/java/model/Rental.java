package model;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;

public class Rental {
    private String id;
    private String vehicleId;
    private String userId;
    private LocalDate startDate;
    private LocalDate endDate;
    private String status;

    public Rental(String id, String vehicleId, String userId,
                  LocalDate startDate, LocalDate endDate, String status) {
        this.id = id;
        this.vehicleId = vehicleId;
        this.userId = userId;
        this.startDate = startDate;
        this.endDate = endDate;
        this.status = status;
    }

    public Rental(String id, String vehicleId, String userId,
                  String startDate, String endDate, String status) {
        this.id = id;
        this.vehicleId = vehicleId;
        this.userId = userId;
        this.startDate = LocalDate.parse(startDate);
        this.endDate = LocalDate.parse(endDate);
        this.status = status;
    }

    public static Rental fromString(String line) {
        String[] parts = line.split("\\|");
        if (parts.length < 6) {
            throw new IllegalArgumentException("Invalid rental data: " + line);
        }

        try {
            return new Rental(
                    parts[0],      // id
                    parts[1],      // vehicleId
                    parts[2],      // userId
                    parts[3],      // startDate
                    parts[4],      // endDate
                    parts[5]       // status
            );
        } catch (DateTimeParseException e) {
            throw new IllegalArgumentException("Invalid date format in data: " + line, e);
        }
    }

    public String toString() {
        return String.join("|",
                id,
                vehicleId,
                userId,
                startDate.toString(),
                endDate.toString(),
                status
        );
    }

    public String getId() { return id; }
    public String getVehicleId() { return vehicleId; }
    public String getUserId() { return userId; }
    public LocalDate getStartDate() { return startDate; }
    public LocalDate getEndDate() { return endDate; }
    public String getStatus() { return status; }
    public boolean isActive() { return "ACTIVE".equalsIgnoreCase(status); }
}
