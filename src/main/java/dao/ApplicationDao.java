package dao;

import entity.Application;
import util.JPAUtil;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.util.List;

public class ApplicationDao {

    public void saveApplication(Application app) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(app);
        em.getTransaction().commit();
        em.close();
    }

    public List<Application> getApplicationsByUser(int userId) {
        EntityManager em = JPAUtil.getEntityManager();
        TypedQuery<Application> q = em.createQuery("SELECT a FROM Application a WHERE a.user.id = :uid", Application.class);
        q.setParameter("uid", userId);
        List<Application> list = q.getResultList();
        em.close();
        return list;
    }

    public List<Application> getApplicationsByJob(int jobId) {
        EntityManager em = JPAUtil.getEntityManager();
        TypedQuery<Application> q = em.createQuery("SELECT a FROM Application a WHERE a.job.id = :jid", Application.class);
        q.setParameter("jid", jobId);
        List<Application> list = q.getResultList();
        em.close();
        return list;
    }

    public boolean existsApplication(int userId, int jobId) {
        EntityManager em = JPAUtil.getEntityManager();
        Long count = em.createQuery(
                "SELECT COUNT(a) FROM Application a WHERE a.user.id = :uid AND a.job.id = :jid", Long.class)
                .setParameter("uid", userId)
                .setParameter("jid", jobId)
                .getSingleResult();
        em.close();
        return count != null && count > 0;
    }
}
