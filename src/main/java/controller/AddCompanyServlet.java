package controller;

import dao.CompanyDao;
import entity.Company;
import entity.User;
import util.JPAUtil;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.persistence.EntityManager;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/AddCompanyServlet")
public class AddCompanyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int userId = Integer.parseInt(req.getParameter("userId"));
        String name = req.getParameter("name");
        String description = req.getParameter("description");

        CompanyDao dao = new CompanyDao();
        Company company = dao.getCompanyByUserId(userId);

        EntityManager em = JPAUtil.getEntityManager();
        em.getTransaction().begin();

        if (company == null) {
            company = new Company();
            User user = em.find(User.class, userId);
            company.setUser(user);
        }

        company.setName(name);
        company.setDescription(description);

        em.persist(company);
        em.getTransaction().commit();
        em.close();

        resp.sendRedirect("employer/employerDashboard.jsp");
    }
}
