package com.incubation.dao;

import com.incubation.model.Feedback;
import com.incubation.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class FeedbackDAO {

    public void save(Feedback feedback) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction transaction = null;
        try {
            transaction = session.beginTransaction();
            session.saveOrUpdate(feedback);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        } finally {
            session.close();
        }
    }

    public Feedback findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Feedback.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public Feedback findByProgressUpdateId(Long progressUpdateId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from Feedback where progressUpdate.id = :progressUpdateId", Feedback.class)
                    .setParameter("progressUpdateId", progressUpdateId)
                    .uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
