package dao;

import entity.User;
import util.JPAUtil;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.util.List;

public class UserDao {

    public User findByEmailAndPassword(String email, String password) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            TypedQuery<User> q = em.createQuery(
                    "SELECT u FROM User u WHERE u.email = :email AND u.password = :password",
                    User.class
            );
            q.setParameter("email", email);
            q.setParameter("password", password);

            List<User> result = q.getResultList();
            return result.isEmpty() ? null : result.get(0);

        } finally {
            em.close();
        }
    }

    public List<User> getAllJobSeekers() {
        EntityManager em = JPAUtil.getEntityManager();

        TypedQuery<User> q = em.createQuery(
                "SELECT u FROM User u WHERE u.role = 'JOBSEEKER'",
                User.class
        );

        return q.getResultList();
    }

    public List<User> getAllEmployers() {
        EntityManager em = JPAUtil.getEntityManager();

        TypedQuery<User> q = em.createQuery(
                "SELECT u FROM User u WHERE u.role = 'EMPLOYER'",
                User.class
        );

        return q.getResultList();
    }

    public User getUserById(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        return em.find(User.class, id);
    }

    public void saveUser(User user) {
        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(user);
        em.getTransaction().commit();
        em.close();
    }
}
