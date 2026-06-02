package com.hospital.service;

import com.hospital.dao.AppointmentDAO;
import com.hospital.dao.DoctorDAO;
import com.hospital.dao.PatientDAO;
import com.hospital.dao.PrescriptionDAO;
import com.hospital.entity.Appointment;
import com.hospital.entity.Doctor;
import com.hospital.entity.Patient;
import com.hospital.entity.Prescription;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

/**
 * PrescriptionService - Business logic for Prescription operations
 *
 * @author BCA Group Project Team
 */
public class PrescriptionService {

    private final PrescriptionDAO prescriptionDAO = new PrescriptionDAO();
    private final AppointmentDAO  appointmentDAO  = new AppointmentDAO();
    private final DoctorDAO       doctorDAO       = new DoctorDAO();
    private final PatientDAO      patientDAO      = new PatientDAO();

    /**
     * Add a new prescription (by doctor after consultation)
     */
    public boolean addPrescription(int appointmentId, int doctorId, int patientId,
                                    String diagnosis, String medicines,
                                    String instructions, String followUpDateStr) {
        Appointment appointment = appointmentDAO.findById(appointmentId);
        Doctor      doctor      = doctorDAO.findById(doctorId);
        Patient     patient     = patientDAO.findById(patientId);

        if (appointment == null || doctor == null || patient == null) return false;

        Prescription prescription = new Prescription();
        prescription.setAppointment(appointment);
        prescription.setDoctor(doctor);
        prescription.setPatient(patient);
        prescription.setDiagnosis(diagnosis);
        prescription.setMedicines(medicines);
        prescription.setInstructions(instructions);

        // Parse follow-up date
        if (followUpDateStr != null && !followUpDateStr.isEmpty()) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date followUp = sdf.parse(followUpDateStr);
                prescription.setFollowUpDate(followUp);
            } catch (ParseException e) {
                // follow-up date is optional
            }
        }

        // Mark appointment as Completed
        appointment.setStatus("Completed");
        appointmentDAO.update(appointment);

        return prescriptionDAO.save(prescription);
    }

    /**
     * Get prescription by appointment ID
     */
    public Prescription getPrescriptionByAppointment(int appointmentId) {
        return prescriptionDAO.findByAppointment(appointmentId);
    }

    /**
     * Get all prescriptions for a patient
     */
    public List<Prescription> getPatientPrescriptions(int patientId) {
        return prescriptionDAO.findByPatient(patientId);
    }

    /**
     * Get all prescriptions written by a doctor
     */
    public List<Prescription> getDoctorPrescriptions(int doctorId) {
        return prescriptionDAO.findByDoctor(doctorId);
    }
}
