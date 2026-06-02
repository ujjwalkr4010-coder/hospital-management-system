package com.hospital.dao;

import com.hospital.entity.Doctor;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.ArrayList;
import java.util.List;

/**
 * DoctorDAO - Data Access Object for Doctor entity
 * Handles all CRUD operations for Doctor
 *
 * @author BCA Group Project Team
 */
public class DoctorDAO {

    /**
     * Save a new doctor
     */
    public boolean save(Doctor doctor) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.save(doctor);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            System.err.println("Error saving doctor: " + e.getMessage());
            return false;
        } finally {
            session.close();
        }
    }

    /**
     * Update an existing doctor
     */
    public boolean update(Doctor doctor) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.update(doctor);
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
     * Delete a doctor by ID
     */
    public boolean delete(int doctorId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            Doctor doctor = session.get(Doctor.class, doctorId);
            if (doctor != null) {
                session.delete(doctor);
                tx.commit();
                return true;
            }
            return false;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            System.err.println("Error deleting doctor: " + e.getMessage());
            return false;
        } finally {
            session.close();
        }
    }

    /**
     * Find doctor by ID
     */
    public Doctor findById(int doctorId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.get(Doctor.class, doctorId);
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Find doctor by email (used during login)
     */
    public Doctor findByEmail(String email) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Doctor> query = session.createQuery(
                "FROM Doctor WHERE email = :email", Doctor.class);
            query.setParameter("email", email);
            return query.uniqueResult();
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Get all doctors
     */
    public List<Doctor> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.createQuery("FROM Doctor ORDER BY fullName", Doctor.class).list();
        } catch (Exception e) {
            System.err.println("Error fetching all doctors: " + e.getMessage());
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Get all active doctors
     */
    public List<Doctor> findAllActive() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Doctor> query = session.createQuery(
                "FROM Doctor WHERE status = 'Active' ORDER BY fullName", Doctor.class);
            return query.list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Search doctors by specialization
     */
    public List<Doctor> findBySpecialization(String specialization) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Doctor> query = session.createQuery(
                "FROM Doctor WHERE specialization LIKE :spec AND status = 'Active'", Doctor.class);
            query.setParameter("spec", "%" + specialization + "%");
            return query.list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Get doctors by department ID
     */
    public List<Doctor> findByDepartment(int deptId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Doctor> query = session.createQuery(
                "FROM Doctor d WHERE d.department.deptId = :deptId AND d.status = 'Active'", Doctor.class);
            query.setParameter("deptId", deptId);
            return query.list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Count total doctors
     */
    public long countAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return (long) session.createQuery("SELECT COUNT(d) FROM Doctor d").uniqueResult();
        } catch (Exception e) {
            return 0;
        } finally {
            session.close();
        }
    }
}
