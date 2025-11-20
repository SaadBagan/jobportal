package dao;

import entity.Job;
import util.JPAUtil;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.util.List;

public class JobDao {

    public void saveJob(Job job) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(job);
        em.getTransaction().commit();
        em.close();
    }

    public Job getJobById(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        Job j = em.find(Job.class, id);
        em.close();
        return j;
    }

    public List<Job> getJobsByCompany(int companyId) {
        EntityManager em = JPAUtil.getEntityManager();
        TypedQuery<Job> q = em.createQuery("SELECT j FROM Job j WHERE j.company.id = :cid", Job.class);
        q.setParameter("cid", companyId);
        List<Job> list = q.getResultList();
        em.close();
        return list;
    }

    public List<Job> getAllJobs() {
        EntityManager em = JPAUtil.getEntityManager();
        TypedQuery<Job> q = em.createQuery("SELECT j FROM Job j ORDER BY j.id DESC", Job.class);
        List<Job> list = q.getResultList();
        em.close();
        return list;
    }

    public List<Job> getApprovedJobs() {
        EntityManager em = JPAUtil.getEntityManager();
        TypedQuery<Job> q = em.createQuery("SELECT j FROM Job j WHERE j.status = 'APPROVED'", Job.class);
        List<Job> list = q.getResultList();
        em.close();
        return list;
    }

    public void updateJobStatus(int jobId, String status) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        Job job = em.find(Job.class, jobId);
        if (job != null) job.setStatus(status);
        em.getTransaction().commit();
        em.close();
    }
}
