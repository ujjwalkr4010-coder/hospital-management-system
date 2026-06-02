package com.hospital.dao;

import com.hospital.entity.Billing;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.ArrayList;
import java.util.List;

/**
 * BillingDAO - Data Access Object for Billing entity
 *
 * @author BCA Group Project Team
 */
public class BillingDAO {

    public boolean save(Billing billing) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            billing.calculateTotal();   // auto-calculate before saving
            session.save(billing);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            System.err.println("Error saving bill: " + e.getMessage());
            return false;
        } finally {
            session.close();
        }
    }

    public boolean update(Billing billing) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            billing.calculateTotal();
            session.update(billing);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            return false;
        } finally {
            session.close();
        }
    }

    public Billing findById(int billId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.get(Billing.class, billId);
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Get bill by appointment ID
     */
    public Billing findByAppointment(int appointmentId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Billing> query = session.createQuery(
                "FROM Billing b WHERE b.appointment.appointmentId = :aid", Billing.class);
            query.setParameter("aid", appointmentId);
            return query.uniqueResult();
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Get all bills for a patient
     */
    public List<Billing> findByPatient(int patientId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Billing> query = session.createQuery(
                "FROM Billing b WHERE b.patient.patientId = :pid ORDER BY b.createdAt DESC",
                Billing.class);
            query.setParameter("pid", patientId);
            return query.list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Get all bills (admin view)
     */
    public List<Billing> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.createQuery("FROM Billing ORDER BY createdAt DESC", Billing.class).list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Mark bill as paid
     */
    public boolean markAsPaid(int billId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            Billing bill = session.get(Billing.class, billId);
            if (bill != null) {
                bill.setPaymentStatus("Paid");
                bill.setPaymentDate(new java.util.Date());
                session.update(bill);
                tx.commit();
                return true;
            }
            return false;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            return false;
        } finally {
            session.close();
        }
    }

    /**
     * Get total revenue (sum of paid bills)
     */
    public double getTotalRevenue() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Object result = session.createQuery(
                "SELECT SUM(b.totalAmount) FROM Billing b WHERE b.paymentStatus = 'Paid'")
                .uniqueResult();
            return result != null ? (double) result : 0.0;
        } catch (Exception e) {
            return 0.0;
        } finally {
            session.close();
        }
    }
}
