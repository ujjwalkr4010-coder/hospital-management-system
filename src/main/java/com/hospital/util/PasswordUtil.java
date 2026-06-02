package com.hospital.util;

import org.mindrot.jbcrypt.BCrypt;

/**
 * PasswordUtil - Handles password hashing and verification using BCrypt
 *
 * BCrypt is a strong, adaptive hashing algorithm.
 * It automatically handles salting, making it safe against rainbow table attacks.
 *
 * @author BCA Group Project Team
 */
public class PasswordUtil {

    // BCrypt work factor (cost) - higher = slower but more secure
    private static final int BCRYPT_ROUNDS = 10;

    /**
     * Hashes a plain-text password using BCrypt
     *
     * @param plainPassword - the raw password entered by user
     * @return hashed password string to store in database
     */
    public static String hashPassword(String plainPassword) {
        return BCrypt.hashpw(plainPassword, BCrypt.gensalt(BCRYPT_ROUNDS));
    }

    /**
     * Verifies a plain-text password against a stored BCrypt hash
     *
     * @param plainPassword  - password entered during login
     * @param hashedPassword - hash stored in database
     * @return true if password matches, false otherwise
     */
    public static boolean checkPassword(String plainPassword, String hashedPassword) {
        try {
            return BCrypt.checkpw(plainPassword, hashedPassword);
        } catch (Exception e) {
            return false;
        }
    }
}
