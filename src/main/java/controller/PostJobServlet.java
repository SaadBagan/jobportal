package controller;

import dao.JobDao;
import entity.Job;
import entity.Company;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/PostJobServlet")
public class PostJobServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String location = req.getParameter("location");
        String type = req.getParameter("type");
        int companyId = Integer.parseInt(req.getParameter("companyId"));

        if (title == null || title.trim().isEmpty() ||
            description == null || description.trim().isEmpty() ||
            location == null || location.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/employer/postJob.jsp?error=empty");
            return;
        }

        Job job = new Job();
        job.setTitle(title.trim());
        job.setDescription(description.trim());
        job.setLocation(location.trim());
        job.setType(type);
        job.setStatus("PENDING");

        Company c = new Company();
        c.setId(companyId);
        job.setCompany(c);

        JobDao dao = new JobDao();
        dao.saveJob(job);

        resp.sendRedirect(req.getContextPath() + "/employer/viewJobs.jsp?msg=posted");
    }
}
