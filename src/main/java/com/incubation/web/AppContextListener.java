package com.incubation.web;

import com.incubation.util.DatabaseSeeder;
import com.incubation.util.HibernateUtil;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("System starting up...");
        try {
            // Eagerly initialize Hibernate SessionFactory
            HibernateUtil.getSessionFactory();
            // Seed database with default admin, mentors and test startup
            DatabaseSeeder.seedDatabase();
        } catch (Exception e) {
            System.err.println("Failed to initialize application context: " + e.getMessage());
            e.printStackTrace();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("System shutting down...");
        HibernateUtil.shutdown();
    }
}
