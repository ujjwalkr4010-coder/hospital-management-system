package com.hospital.dao;

import com.hospital.entity.Prescription;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.ArrayList;
import java.util.List;

/**
 * PrescriptionDAO - Data Access Object for Prescription entity
 *
 * @author BCA Group Project Team
 */
public class PrescriptionDAO {

    public boolean save(Prescription prescription) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.save(prescription);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            System.err.println("Error saving prescription: " + e.getMessage());
            return false;
        } finally {
            session.close();
        }
    }

    public boolean update(Prescription prescription) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.update(prescription);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            return false;
        } finally {
            session.close();
        }
    }

    public Prescription findById(int prescriptionId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.get(Prescription.class, prescriptionId);
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Get prescription by appointment ID
     */
    public Prescription findByAppointment(int appointmentId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Prescription> query = session.createQuery(
                "FROM Prescription p WHERE p.appointment.appointmentId = :aid", Prescription.class);
            query.setParameter("aid", appointmentId);
            return query.uniqueResult();
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Get all prescriptions for a patient
     */
    public List<Prescription> findByPatient(int patientId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Prescription> query = session.createQuery(
                "FROM Prescription p WHERE p.patient.patientId = :pid ORDER BY p.createdAt DESC",
                Prescription.class);
            query.setParameter("pid", patientId);
            return query.list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Get all prescriptions written by a doctor
     */
    public List<Prescription> findByDoctor(int doctorId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Prescription> query = session.createQuery(
                "FROM Prescription p WHERE p.doctor.doctorId = :did ORDER BY p.createdAt DESC",
                Prescription.class);
            query.setParameter("did", doctorId);
            return query.list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }
}
