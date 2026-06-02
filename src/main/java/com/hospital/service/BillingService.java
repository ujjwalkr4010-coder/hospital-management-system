package com.hospital.service;

import com.hospital.dao.BillingDAO;
import com.hospital.entity.Billing;

import java.util.List;

/**
 * BillingService - Business logic for Billing operations
 *
 * @author BCA Group Project Team
 */
public class BillingService {

    private final BillingDAO billingDAO = new BillingDAO();

    /**
     * Get bill by appointment ID
     */
    public Billing getBillByAppointment(int appointmentId) {
        return billingDAO.findByAppointment(appointmentId);
    }

    /**
     * Get bill by bill ID
     */
    public Billing getBillById(int billId) {
        return billingDAO.findById(billId);
    }

    /**
     * Update bill charges (admin adds medicine/test charges)
     */
    public boolean updateBill(int billId, double medicineCharges,
                               double testCharges, double otherCharges) {
        Billing bill = billingDAO.findById(billId);
        if (bill == null) return false;

        bill.setMedicineCharges(medicineCharges);
        bill.setTestCharges(testCharges);
        bill.setOtherCharges(otherCharges);
        bill.calculateTotal();

        return billingDAO.update(bill);
    }

    /**
     * Mark bill as paid
     */
    public boolean markAsPaid(int billId) {
        return billingDAO.markAsPaid(billId);
    }

    /**
     * Get all bills for a patient
     */
    public List<Billing> getPatientBills(int patientId) {
        return billingDAO.findByPatient(patientId);
    }

    /**
     * Get all bills (admin)
     */
    public List<Billing> getAllBills() {
        return billingDAO.findAll();
    }

    /**
     * Get total revenue
     */
    public double getTotalRevenue() {
        return billingDAO.getTotalRevenue();
    }
}
