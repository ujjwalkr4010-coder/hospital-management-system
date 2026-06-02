package com.hospital.service;

import com.hospital.dao.PatientDAO;
import com.hospital.entity.Patient;
import com.hospital.util.PasswordUtil;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

/**
 * PatientService - Business logic for Patient operations
 *
 * @author BCA Group Project Team
 */
public class PatientService {

    private final PatientDAO patientDAO = new PatientDAO();

    /**
     * Patient login authentication
     */
    public Patient login(String email, String password) {
        if (email == null || password == null) return null;

        Patient patient = patientDAO.findByEmail(email.trim());
        if (patient != null && PasswordUtil.checkPassword(password, patient.getPassword())) {
            return patient;
        }
        return null;
    }

    /**
     * Register a new patient
     *
     * @return true if registration successful, false if email already exists
     */
    public boolean register(String fullName, String email, String password, String phone,
                             String dobStr, String gender, String bloodGroup, String address) {
        // Check if email already registered
        if (patientDAO.emailExists(email)) {
            return false;
        }

        Patient patient = new Patient();
        patient.setFullName(fullName);
        patient.setEmail(email.trim().toLowerCase());
        patient.setPassword(PasswordUtil.hashPassword(password));
        patient.setPhone(phone);
        patient.setGender(gender);
        patient.setBloodGroup(bloodGroup);
        patient.setAddress(address);

        // Parse date of birth
        if (dobStr != null && !dobStr.isEmpty()) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date dob = sdf.parse(dobStr);
                patient.setDob(dob);
            } catch (ParseException e) {
                // DOB is optional, skip if invalid
            }
        }

        return patientDAO.save(patient);
    }

    /**
     * Update patient profile
     */
    public boolean updateProfile(int patientId, String fullName, String phone,
                                  String dobStr, String gender, String bloodGroup, String address) {
        Patient patient = patientDAO.findById(patientId);
        if (patient == null) return false;

        patient.setFullName(fullName);
        patient.setPhone(phone);
        patient.setGender(gender);
        patient.setBloodGroup(bloodGroup);
        patient.setAddress(address);

        if (dobStr != null && !dobStr.isEmpty()) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                patient.setDob(sdf.parse(dobStr));
            } catch (ParseException e) {
                // keep existing DOB
            }
        }

        return patientDAO.update(patient);
    }

    /**
     * Get patient by ID
     */
    public Patient getPatientById(int patientId) {
        return patientDAO.findById(patientId);
    }

    /**
     * Get all patients (admin view)
     */
    public List<Patient> getAllPatients() {
        return patientDAO.findAll();
    }

    /**
     * Total patient count
     */
    public long getTotalPatients() {
        return patientDAO.countAll();
    }
}
