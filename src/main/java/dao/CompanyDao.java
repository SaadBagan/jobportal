package dao;

import entity.Company;
import util.JPAUtil;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.util.List;

public class CompanyDao {

    public Company getCompanyByUserId(int userId) {
        EntityManager em = JPAUtil.getEntityManager();

        TypedQuery<Company> q = em.createQuery(
                "SELECT c FROM Company c WHERE c.user.id = :uid",
                Company.class
        );
        q.setParameter("uid", userId);

        List<Company> result = q.getResultList();
        return result.isEmpty() ? null : result.get(0);
    }

    public List<Company> getAllCompanies() {
        EntityManager em = JPAUtil.getEntityManager();
        TypedQuery<Company> q = em.createQuery("SELECT c FROM Company c", Company.class);
        return q.getResultList();
    }

    public Company getCompanyById(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        return em.find(Company.class, id);
    }

    public void saveCompany(Company company) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(company);
        em.getTransaction().commit();
        em.close();
    }
}
