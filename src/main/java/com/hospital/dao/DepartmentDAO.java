package com.hospital.dao;

import com.hospital.entity.Department;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.ArrayList;
import java.util.List;

/**
 * DepartmentDAO - Data Access Object for Department entity
 *
 * @author BCA Group Project Team
 */
public class DepartmentDAO {

    public boolean save(Department department) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.save(department);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            return false;
        } finally {
            session.close();
        }
    }

    public boolean update(Department department) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.update(department);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            return false;
        } finally {
            session.close();
        }
    }

    public boolean delete(int deptId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            Department dept = session.get(Department.class, deptId);
            if (dept != null) {
                session.delete(dept);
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

    public Department findById(int deptId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.get(Department.class, deptId);
        } catch (Exception e) {
            return null;
        } finally {
            session.close();
        }
    }

    public List<Department> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.createQuery("FROM Department ORDER BY deptName", Department.class).list();
        } catch (Exception e) {
            return new ArrayList<>();
        } finally {
            session.close();
        }
    }
}
