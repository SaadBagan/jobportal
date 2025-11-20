package controller;

import dao.UserDao;
import entity.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/JobSeekerLoginServlet")
public class JobSeekerLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDao dao = new UserDao();
        User user = dao.findByEmailAndPassword(email, password);

        if (user != null && "JOBSEEKER".equals(user.getRole())) {

            HttpSession session = req.getSession();
            session.setAttribute("jobseeker", user);

            resp.sendRedirect("jobseeker/jobSeekerDashboard.jsp");
        } else {
            resp.sendRedirect("jobseeker/jobSeekerLogin.jsp?error=1");
        }
    }
}
