package com.hospital.dao;

import com.hospital.entity.Appointment;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.ArrayList;
import java.util.List;

/**
 * AppointmentDAO - Data Access Object for Appointment entity
 *
 * @author BCA Group Project Team
 */
public class AppointmentDAO {

    /**
     * Book a new appointment
     */
    public boolean save(Appointment appointment) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.save(appointment);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            System.err.println("Error booking appointment: " + e.getMessage());
            return false;
        } finally {
            session.close();
        }
    }

    /**
     * Update appointment (status change, reschedule, etc.)
     */
    public boolean update(Appointment appointment) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.update(appointment);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            return false;
        } finally {
            session.close();
        }
    }

    /**
     * Find appointment by ID
     */
    public Appointment findById(int appointmentId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.get(Appointment.class, appointmentId);
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Get all appointments for a specific patient
     */
    public List<Appointment> findByPatient(int patientId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Appointment> query = session.createQuery(
                "FROM Appointment a WHERE a.patient.patientId = :pid ORDER BY a.appointmentDate DESC",
                Appointment.class);
            query.setParameter("pid", patientId);
            return query.list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Get all appointments for a specific doctor
     */
    public List<Appointment> findByDoctor(int doctorId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Appointment> query = session.createQuery(
                "FROM Appointment a WHERE a.doctor.doctorId = :did ORDER BY a.appointmentDate DESC",
                Appointment.class);
            query.setParameter("did", doctorId);
            return query.list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Get all appointments (admin view)
     */
    public List<Appointment> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.createQuery(
                "FROM Appointment ORDER BY appointmentDate DESC", Appointment.class).list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Cancel an appointment by ID
     */
    public boolean cancel(int appointmentId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            Appointment appt = session.get(Appointment.class, appointmentId);
            if (appt != null) {
                appt.setStatus("Cancelled");
                session.update(appt);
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
     * Update appointment status
     */
    public boolean updateStatus(int appointmentId, String status) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            Appointment appt = session.get(Appointment.class, appointmentId);
            if (appt != null) {
                appt.setStatus(status);
                session.update(appt);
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
     * Count total appointments
     */
    public long countAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return (long) session.createQuery("SELECT COUNT(a) FROM Appointment a").uniqueResult();
        } catch (Exception e) {
            return 0;
        } finally {
            session.close();
        }
    }

    /**
     * Count today's appointments
     */
    public long countToday() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query query = session.createQuery(
                "SELECT COUNT(a) FROM Appointment a WHERE DATE(a.appointmentDate) = CURRENT_DATE");
            return (long) query.uniqueResult();
        } catch (Exception e) {
            return 0;
        } finally {
            session.close();
        }
    }
}
