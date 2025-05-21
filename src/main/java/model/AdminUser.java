package model;

public class AdminUser extends User {
    private String role;

    public AdminUser(String id, String username, String password) {
        super(id, username, password, "ADMIN");
        this.role = "ADMIN";
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }
}
