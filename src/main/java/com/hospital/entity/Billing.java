package com.hospital.entity;

import javax.persistence.*;
import java.util.Date;

/**
 * Billing Entity - Maps to 'billing' table in MySQL
 *
 * @author BCA Group Project Team
 */
@Entity
@Table(name = "billing")
public class Billing {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "bill_id")
    private int billId;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "appointment_id", nullable = false)
    private Appointment appointment;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "patient_id", nullable = false)
    private Patient patient;

    @Column(name = "consultation_fee", precision = 10, scale = 2)
    private double consultationFee;

    @Column(name = "medicine_charges", precision = 10, scale = 2)
    private double medicineCharges;

    @Column(name = "test_charges", precision = 10, scale = 2)
    private double testCharges;

    @Column(name = "other_charges", precision = 10, scale = 2)
    private double otherCharges;

    @Column(name = "total_amount", precision = 10, scale = 2)
    private double totalAmount;

    @Column(name = "payment_status", length = 15)
    private String paymentStatus = "Pending";
    // Values: Pending, Paid, Cancelled

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "payment_date")
    private Date paymentDate;

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "created_at", updatable = false)
    private Date createdAt;

    // ===== Constructors =====

    public Billing() {}

    // ===== Lifecycle Callback =====

    @PrePersist
    protected void onCreate() {
        this.createdAt = new Date();
        // Auto-calculate total
        this.totalAmount = consultationFee + medicineCharges + testCharges + otherCharges;
    }

    /**
     * Recalculates total amount from all charge components
     */
    public void calculateTotal() {
        this.totalAmount = consultationFee + medicineCharges + testCharges + otherCharges;
    }

    // ===== Getters and Setters =====

    public int getBillId() { return billId; }
    public void setBillId(int billId) { this.billId = billId; }

    public Appointment getAppointment() { return appointment; }
    public void setAppointment(Appointment appointment) { this.appointment = appointment; }

    public Patient getPatient() { return patient; }
    public void setPatient(Patient patient) { this.patient = patient; }

    public double getConsultationFee() { return consultationFee; }
    public void setConsultationFee(double consultationFee) { this.consultationFee = consultationFee; }

    public double getMedicineCharges() { return medicineCharges; }
    public void setMedicineCharges(double medicineCharges) { this.medicineCharges = medicineCharges; }

    public double getTestCharges() { return testCharges; }
    public void setTestCharges(double testCharges) { this.testCharges = testCharges; }

    public double getOtherCharges() { return otherCharges; }
    public void setOtherCharges(double otherCharges) { this.otherCharges = otherCharges; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    public Date getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }

    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
}
