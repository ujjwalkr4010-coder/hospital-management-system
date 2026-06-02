package com.hospital.util;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

/**
 * SessionUtil - Helper methods for session management
 *
 * Centralizes session attribute keys and common session operations.
 * Prevents typos in session attribute names across the project.
 *
 * @author BCA Group Project Team
 */
public class SessionUtil {

    // Session attribute keys (constants to avoid typos)
    public static final String SESSION_ADMIN_ID    = "adminId";
    public static final String SESSION_ADMIN_NAME  = "adminName";
    public static final String SESSION_DOCTOR_ID   = "doctorId";
    public static final String SESSION_DOCTOR_NAME = "doctorName";
    public static final String SESSION_PATIENT_ID  = "patientId";
    public static final String SESSION_PATIENT_NAME= "patientName";
    public static final String SESSION_USER_ROLE   = "userRole";

    // Role constants
    public static final String ROLE_ADMIN   = "ADMIN";
    public static final String ROLE_DOCTOR  = "DOCTOR";
    public static final String ROLE_PATIENT = "PATIENT";

    /** Check if admin is logged in */
    public static boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute(SESSION_ADMIN_ID) != null;
    }

    /** Check if doctor is logged in */
    public static boolean isDoctorLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute(SESSION_DOCTOR_ID) != null;
    }

    /** Check if patient is logged in */
    public static boolean isPatientLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute(SESSION_PATIENT_ID) != null;
    }

    /** Invalidate session on logout */
    public static void invalidateSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
    }

    /** Get logged-in patient ID from session */
    public static Integer getPatientId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (Integer) session.getAttribute(SESSION_PATIENT_ID);
        }
        return null;
    }

    /** Get logged-in doctor ID from session */
    public static Integer getDoctorId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (Integer) session.getAttribute(SESSION_DOCTOR_ID);
        }
        return null;
    }
}
