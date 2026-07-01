package com.incubation.dao;

import com.incubation.model.ProgressUpdate;
import com.incubation.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.List;

public class ProgressUpdateDAO {

    public void save(ProgressUpdate update) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction transaction = null;
        try {
            transaction = session.beginTransaction();
            session.saveOrUpdate(update);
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

    public ProgressUpdate findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(ProgressUpdate.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<ProgressUpdate> findByStartupId(Long startupId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from ProgressUpdate where startup.id = :startupId order by submissionDate desc", ProgressUpdate.class)
                    .setParameter("startupId", startupId)
                    .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<ProgressUpdate> getRecentUpdates(int limit) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from ProgressUpdate order by submissionDate desc", ProgressUpdate.class)
                    .setMaxResults(limit)
                    .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public long countAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("select count(id) from ProgressUpdate", Long.class).uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
}
