package com.hospital.dao;

import com.hospital.entity.Patient;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.ArrayList;
import java.util.List;

/**
 * PatientDAO - Data Access Object for Patient entity
 *
 * @author BCA Group Project Team
 */
public class PatientDAO {

    /**
     * Register a new patient
     */
    public boolean save(Patient patient) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.save(patient);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            System.err.println("Error saving patient: " + e.getMessage());
            return false;
        } finally {
            session.close();
        }
    }

    /**
     * Update patient profile
     */
    public boolean update(Patient patient) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.update(patient);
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
     * Find patient by ID
     */
    public Patient findById(int patientId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.get(Patient.class, patientId);
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Find patient by email (used during login and registration check)
     */
    public Patient findByEmail(String email) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Patient> query = session.createQuery(
                "FROM Patient WHERE email = :email", Patient.class);
            query.setParameter("email", email);
            return query.uniqueResult();
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Get all patients
     */
    public List<Patient> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.createQuery("FROM Patient ORDER BY fullName", Patient.class).list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Check if email already exists (for registration validation)
     */
    public boolean emailExists(String email) {
        return findByEmail(email) != null;
    }

    /**
     * Count total patients
     */
    public long countAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return (long) session.createQuery("SELECT COUNT(p) FROM Patient p").uniqueResult();
        } catch (Exception e) {
            return 0;
        } finally {
            session.close();
        }
    }
}
