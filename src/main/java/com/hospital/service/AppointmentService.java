package com.hospital.service;

import com.hospital.dao.AppointmentDAO;
import com.hospital.dao.BillingDAO;
import com.hospital.dao.DoctorDAO;
import com.hospital.dao.PatientDAO;
import com.hospital.entity.Appointment;
import com.hospital.entity.Billing;
import com.hospital.entity.Doctor;
import com.hospital.entity.Patient;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

/**
 * AppointmentService - Business logic for Appointment operations
 *
 * @author BCA Group Project Team
 */
public class AppointmentService {

    private final AppointmentDAO appointmentDAO = new AppointmentDAO();
    private final DoctorDAO      doctorDAO      = new DoctorDAO();
    private final PatientDAO     patientDAO     = new PatientDAO();
    private final BillingDAO     billingDAO     = new BillingDAO();

    /**
     * Book a new appointment
     * Also auto-creates a billing record with consultation fee
     */
    public boolean bookAppointment(int patientId, int doctorId, String dateStr,
                                    String timeSlot, String reason) {
        // Validate inputs
        if (dateStr == null || timeSlot == null || timeSlot.isEmpty()) return false;

        Patient patient = patientDAO.findById(patientId);
        Doctor  doctor  = doctorDAO.findById(doctorId);

        if (patient == null || doctor == null) return false;

        // Parse appointment date
        Date appointmentDate;
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            appointmentDate = sdf.parse(dateStr);
        } catch (ParseException e) {
            return false;
        }

        // Create appointment
        Appointment appointment = new Appointment();
        appointment.setPatient(patient);
        appointment.setDoctor(doctor);
        appointment.setAppointmentDate(appointmentDate);
        appointment.setTimeSlot(timeSlot);
        appointment.setReason(reason);
        appointment.setStatus("Pending");

        boolean saved = appointmentDAO.save(appointment);

        // Auto-create billing record with consultation fee
        if (saved) {
            Billing billing = new Billing();
            billing.setAppointment(appointment);
            billing.setPatient(patient);
            billing.setConsultationFee(doctor.getConsultationFee());
            billing.setMedicineCharges(0);
            billing.setTestCharges(0);
            billing.setOtherCharges(0);
            billing.calculateTotal();
            billing.setPaymentStatus("Pending");
            billingDAO.save(billing);
        }

        return saved;
    }

    /**
     * Cancel an appointment
     */
    public boolean cancelAppointment(int appointmentId, int patientId) {
        Appointment appt = appointmentDAO.findById(appointmentId);
        // Ensure the appointment belongs to this patient
        if (appt != null && appt.getPatient().getPatientId() == patientId) {
            if ("Pending".equals(appt.getStatus()) || "Confirmed".equals(appt.getStatus())) {
                return appointmentDAO.cancel(appointmentId);
            }
        }
        return false;
    }

    /**
     * Update appointment status (by doctor or admin)
     */
    public boolean updateStatus(int appointmentId, String status) {
        return appointmentDAO.updateStatus(appointmentId, status);
    }

    /**
     * Get appointment by ID
     */
    public Appointment getAppointmentById(int appointmentId) {
        return appointmentDAO.findById(appointmentId);
    }

    /**
     * Get all appointments for a patient
     */
    public List<Appointment> getPatientAppointments(int patientId) {
        return appointmentDAO.findByPatient(patientId);
    }

    /**
     * Get all appointments for a doctor
     */
    public List<Appointment> getDoctorAppointments(int doctorId) {
        return appointmentDAO.findByDoctor(doctorId);
    }

    /**
     * Get all appointments (admin)
     */
    public List<Appointment> getAllAppointments() {
        return appointmentDAO.findAll();
    }

    /**
     * Total appointment count
     */
    public long getTotalAppointments() {
        return appointmentDAO.countAll();
    }

    /**
     * Today's appointment count
     */
    public long getTodayAppointments() {
        return appointmentDAO.countToday();
    }
}
