package service;

import model.Rental;

import java.util.HashMap;
import java.util.Map;

    public class RentalService {
        private static final Map<String, Rental> rentals = new HashMap<>();

        static {
            rentals.put("R001", new Rental("R001", "XYZ123", "U001", 12000));
            rentals.put("R002", new Rental("R002", "ABC456", "U002", 8000));
        }

        public Rental getRentalById(String rentalId) {
            return rentals.get(rentalId);
        }
    }


