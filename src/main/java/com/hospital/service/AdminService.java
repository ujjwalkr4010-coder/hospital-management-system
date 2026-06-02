package com.hospital.service;

import com.hospital.dao.AdminDAO;
import com.hospital.entity.Admin;
import com.hospital.util.PasswordUtil;

/**
 * AdminService - Business logic layer for Admin operations
 *
 * The Service layer sits between Servlets (Controller) and DAO (Data layer).
 * It handles business rules, validation, and password hashing.
 *
 * @author BCA Group Project Team
 */
public class AdminService {

    private final AdminDAO adminDAO = new AdminDAO();

    /**
     * Authenticate admin login
     *
     * @param username - entered username
     * @param password - entered plain-text password
     * @return Admin object if credentials are valid, null otherwise
     */
    public Admin login(String username, String password) {
        // Input validation
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            return null;
        }

        // Find admin by username
        Admin admin = adminDAO.findByUsername(username.trim());

        // Verify password using BCrypt
        if (admin != null && PasswordUtil.checkPassword(password, admin.getPassword())) {
            return admin;
        }

        return null;
    }

    /**
     * Get admin by ID
     */
    public Admin getAdminById(int adminId) {
        // We use a workaround since AdminDAO doesn't have findById
        // In a real project, add findById to AdminDAO
        return null;
    }

    /**
     * Update admin password
     */
    public boolean changePassword(String username, String oldPassword, String newPassword) {
        Admin admin = adminDAO.findByUsername(username);
        if (admin != null && PasswordUtil.checkPassword(oldPassword, admin.getPassword())) {
            admin.setPassword(PasswordUtil.hashPassword(newPassword));
            return adminDAO.update(admin);
        }
        return false;
    }
}
