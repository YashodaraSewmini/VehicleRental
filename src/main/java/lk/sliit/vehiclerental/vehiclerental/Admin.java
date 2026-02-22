package lk.sliit.vehiclerental.vehiclerental;

import lk.sliit.vehiclerental.vehiclerental.User;

public class Admin extends User {

    public Admin(String id, String name, String email, String password, String phone, String role) {
        super(id, name, email, password, phone, role);
    }

    // You can add admin-specific methods here if needed
}
