package com.hospital.service;

import com.hospital.dao.DepartmentDAO;
import com.hospital.dao.DoctorDAO;
import com.hospital.entity.Department;
import com.hospital.entity.Doctor;
import com.hospital.util.PasswordUtil;

import java.util.List;

/**
 * DoctorService - Business logic for Doctor operations
 *
 * @author BCA Group Project Team
 */
public class DoctorService {

    private final DoctorDAO doctorDAO         = new DoctorDAO();
    private final DepartmentDAO departmentDAO = new DepartmentDAO();

    /**
     * Doctor login authentication
     */
    public Doctor login(String email, String password) {
        if (email == null || password == null) return null;

        Doctor doctor = doctorDAO.findByEmail(email.trim());
        if (doctor != null && PasswordUtil.checkPassword(password, doctor.getPassword())) {
            return doctor;
        }
        return null;
    }

    /**
     * Add a new doctor (called by Admin)
     * Hashes password before saving
     */
    public boolean addDoctor(String fullName, String email, String password, String phone,
                              String specialization, String qualification, int experience,
                              double consultationFee, int deptId, String gender) {
        // Check if email already exists
        if (doctorDAO.findByEmail(email) != null) {
            return false;   // duplicate email
        }

        Doctor doctor = new Doctor();
        doctor.setFullName(fullName);
        doctor.setEmail(email);
        doctor.setPassword(PasswordUtil.hashPassword(password));
        doctor.setPhone(phone);
        doctor.setSpecialization(specialization);
        doctor.setQualification(qualification);
        doctor.setExperience(experience);
        doctor.setConsultationFee(consultationFee);
        doctor.setGender(gender);
        doctor.setStatus("Active");

        // Set department
        if (deptId > 0) {
            Department dept = departmentDAO.findById(deptId);
            doctor.setDepartment(dept);
        }

        return doctorDAO.save(doctor);
    }

    /**
     * Update doctor details
     */
    public boolean updateDoctor(int doctorId, String fullName, String phone,
                                 String specialization, String qualification,
                                 int experience, double consultationFee,
                                 int deptId, String gender, String status) {
        Doctor doctor = doctorDAO.findById(doctorId);
        if (doctor == null) return false;

        doctor.setFullName(fullName);
        doctor.setPhone(phone);
        doctor.setSpecialization(specialization);
        doctor.setQualification(qualification);
        doctor.setExperience(experience);
        doctor.setConsultationFee(consultationFee);
        doctor.setGender(gender);
        doctor.setStatus(status);

        if (deptId > 0) {
            Department dept = departmentDAO.findById(deptId);
            doctor.setDepartment(dept);
        }

        return doctorDAO.update(doctor);
    }

    /**
     * Delete a doctor
     */
    public boolean deleteDoctor(int doctorId) {
        return doctorDAO.delete(doctorId);
    }

    /**
     * Get doctor by ID
     */
    public Doctor getDoctorById(int doctorId) {
        return doctorDAO.findById(doctorId);
    }

    /**
     * Get all doctors
     */
    public List<Doctor> getAllDoctors() {
        return doctorDAO.findAll();
    }

    /**
     * Get all active doctors
     */
    public List<Doctor> getActiveDoctors() {
        return doctorDAO.findAllActive();
    }

    /**
     * Search doctors by specialization
     */
    public List<Doctor> searchBySpecialization(String specialization) {
        return doctorDAO.findBySpecialization(specialization);
    }

    /**
     * Get doctors by department
     */
    public List<Doctor> getDoctorsByDepartment(int deptId) {
        return doctorDAO.findByDepartment(deptId);
    }

    /**
     * Total doctor count
     */
    public long getTotalDoctors() {
        return doctorDAO.countAll();
    }
}
