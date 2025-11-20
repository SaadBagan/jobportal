package controller;

import dao.ApplicationDao;
import dao.JobDao;
import entity.Application;
import entity.Job;
import entity.User;
import util.JPAUtil;
import javax.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Date;

@WebServlet("/ApplyJobServlet")
public class ApplyJobServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("jobseeker") == null) {
            resp.sendRedirect(req.getContextPath() + "/jobseeker/jobseekerLogin.jsp?error=login");
            return;
        }

        User user = (User) session.getAttribute("jobseeker");
        int userId = user.getId();
        int jobId = Integer.parseInt(req.getParameter("jobId"));

        JobDao jobDao = new JobDao();
        Job job = jobDao.getJobById(jobId);
        if (job == null || !"APPROVED".equals(job.getStatus())) {
            resp.sendRedirect(req.getContextPath() + "/jobseeker/jobList.jsp?error=not_available");
            return;
        }

        ApplicationDao appDao = new ApplicationDao();
        boolean exists = appDao.existsApplication(userId, jobId);
        if (exists) {
            resp.sendRedirect(req.getContextPath() + "/jobseeker/jobDetails.jsp?id=" + jobId + "&error=already_applied");
            return;
        }

        Application app = new Application();
        app.setJob(job);
        app.setUser(user);
        app.setAppliedDate(new Date());
        app.setStatus("APPLIED");

        appDao.saveApplication(app);

        resp.sendRedirect("jobseeker/appliedSuccess.jsp");

    }
}
