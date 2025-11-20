package controller;

import dao.JobDao;
import entity.Job;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminViewJobsServlet")
public class AdminViewJobsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        JobDao dao = new JobDao();
        List<Job> jobs = dao.getAllJobs();

        req.setAttribute("jobs", jobs);
        req.getRequestDispatcher("admin/manageJobs.jsp").forward(req, resp);
    }
}
