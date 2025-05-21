package service;

import model.AdminUser;

public class AuthService {
    public AdminUser authenticate(String username, String password) {
        // In a real implementation, this would check against a database
        if ("admin".equals(username) && "admin123".equals(password)) {
            return new AdminUser("ADM-001", username, password);
        }
        return null;
    }
}
