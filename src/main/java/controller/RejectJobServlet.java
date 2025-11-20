package controller;

import dao.JobDao;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/RejectJobServlet")
public class RejectJobServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        JobDao dao = new JobDao();
        dao.updateJobStatus(id, "REJECTED");

        resp.sendRedirect("AdminViewJobsServlet");
    }
}
