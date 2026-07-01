package com.incubation.util;

import com.incubation.model.User;
import com.incubation.model.Mentor;
import com.incubation.model.Startup;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.List;

public class DatabaseSeeder {

    public static void seedDatabase() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction transaction = null;
        try {
            // Check if database is already seeded
            List<User> users = session.createQuery("from User", User.class).getResultList();
            if (!users.isEmpty()) {
                System.out.println("Database already contains users. Skipping seeding.");
                return;
            }

            transaction = session.beginTransaction();
            System.out.println("Seeding database with default records...");

            // 1. Seed Admin
            User admin = new User(
                "admin",
                PasswordUtil.hashPassword("admin123"),
                "ADMIN",
                "System Administrator",
                "admin@incubation.com"
            );
            session.save(admin);

            // 2. Seed Mentors
            User mentorUser1 = new User(
                "mentor1",
                PasswordUtil.hashPassword("password"),
                "MENTOR",
                "Dr. Sarah Connor",
                "sarah@incubation.com"
            );
            session.save(mentorUser1);

            Mentor mentor1 = new Mentor(mentorUser1, "AI/ML & Deep Tech", 8);
            session.save(mentor1);

            User mentorUser2 = new User(
                "mentor2",
                PasswordUtil.hashPassword("password"),
                "MENTOR",
                "John Doe",
                "john.doe@incubation.com"
            );
            session.save(mentorUser2);

            Mentor mentor2 = new Mentor(mentorUser2, "SaaS & Growth Strategy", 6);
            session.save(mentor2);

            // 3. Seed Founder
            User founderUser = new User(
                "founder1",
                PasswordUtil.hashPassword("password"),
                "FOUNDER",
                "Alice Cooper",
                "alice@quantumtech.com"
            );
            session.save(founderUser);

            // 4. Seed Startup for Founder
            Startup startup = new Startup(
                "Quantum Tech",
                "Quantum Computing",
                "Building next-generation quantum key distribution networks for secure communications.",
                "IDEA",
                founderUser
            );
            startup.setMentor(mentor1);
            session.save(startup);

            // 5. Seed progress update & feedback
            java.time.LocalDateTime updateDate = java.time.LocalDateTime.now().minusDays(2);
            com.incubation.model.ProgressUpdate progressUpdate = new com.incubation.model.ProgressUpdate(
                startup,
                "Prototype Sandbox Success",
                "Successfully simulated the key exchange protocol on localhost with 0% packet loss.",
                updateDate
            );
            session.save(progressUpdate);

            com.incubation.model.Feedback feedback = new com.incubation.model.Feedback(
                progressUpdate,
                mentor1,
                "Excellent milestone! Zero packet loss is highly encouraging. Let's schedule a call to review the staging deployment next week.",
                java.time.LocalDateTime.now().minusDays(1)
            );
            session.save(feedback);

            transaction.commit();
            System.out.println("Seeding completed successfully.");

        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            System.err.println("Database seeding failed: " + e.getMessage());
            e.printStackTrace();
        } finally {
            session.close();
        }
    }
}
