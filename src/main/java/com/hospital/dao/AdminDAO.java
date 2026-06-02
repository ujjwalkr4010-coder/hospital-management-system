package com.hospital.dao;

import com.hospital.entity.Admin;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

/**
 * AdminDAO - Data Access Object for Admin entity
 * Handles all database operations related to Admin
 *
 * @author BCA Group Project Team
 */
public class AdminDAO {

    /**
     * Find admin by username (used during login)
     *
     * @param username - admin username
     * @return Admin object if found, null otherwise
     */
    public Admin findByUsername(String username) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Admin> query = session.createQuery(
                "FROM Admin WHERE username = :username", Admin.class);
            query.setParameter("username", username);
            return query.uniqueResult();
        } catch (Exception e) {
            System.err.println("Error finding admin by username: " + e.getMessage());
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Find admin by email
     */
    public Admin findByEmail(String email) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Admin> query = session.createQuery(
                "FROM Admin WHERE email = :email", Admin.class);
            query.setParameter("email", email);
            return query.uniqueResult();
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    /**
     * Save a new admin to the database
     */
    public boolean save(Admin admin) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.save(admin);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            System.err.println("Error saving admin: " + e.getMessage());
            return false;
        } finally {
            session.close();
        }
    }

    /**
     * Update existing admin
     */
    public boolean update(Admin admin) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.update(admin);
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
     * Count total admins — used by SetupServlet to check if system is initialized
     */
    public long countAdmins() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return (long) session.createQuery("SELECT COUNT(a) FROM Admin a").uniqueResult();
        } catch (Exception e) {
            return 0;
        } finally {
            session.close();
        }
    }

    /**
     * Get all admins (for manage-admins page)
     */
    public java.util.List<Admin> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.createQuery("FROM Admin ORDER BY fullName", Admin.class).list();
        } catch (Exception e) {
            return new java.util.ArrayList<>();
        } finally {
            session.close();
        }
    }

    /**
     * Delete admin by ID (cannot delete yourself)
     */
    public boolean delete(int adminId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            Admin admin = session.get(Admin.class, adminId);
            if (admin != null) {
                session.delete(admin);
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
}
