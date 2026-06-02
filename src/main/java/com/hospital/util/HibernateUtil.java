package com.hospital.util;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

/**
 * HibernateUtil - Singleton SessionFactory provider
 *
 * This utility class creates and manages the Hibernate SessionFactory.
 * SessionFactory is thread-safe and should be created only ONCE per application.
 *
 * @author BCA Group Project Team
 */
public class HibernateUtil {

    // Single instance of SessionFactory (Singleton pattern)
    private static SessionFactory sessionFactory;

    // Private constructor - prevents instantiation
    private HibernateUtil() {}

    /**
     * Returns the SessionFactory instance.
     * Creates it on first call (lazy initialization).
     */
    public static synchronized SessionFactory getSessionFactory() {
        if (sessionFactory == null || sessionFactory.isClosed()) {
            try {
                // Load configuration from hibernate.cfg.xml
                Configuration configuration = new Configuration();
                configuration.configure("hibernate.cfg.xml");
                sessionFactory = configuration.buildSessionFactory();
                System.out.println("✅ Hibernate SessionFactory initialized successfully.");
            } catch (Exception e) {
                System.err.println("❌ Failed to initialize Hibernate SessionFactory: " + e.getMessage());
                throw new RuntimeException("Hibernate initialization failed", e);
            }
        }
        return sessionFactory;
    }

    /**
     * Closes the SessionFactory (call on application shutdown)
     */
    public static void shutdown() {
        if (sessionFactory != null && !sessionFactory.isClosed()) {
            sessionFactory.close();
            System.out.println("Hibernate SessionFactory closed.");
        }
    }
}
