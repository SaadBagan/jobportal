package controller;

import dao.UserDao;
import entity.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewJobSeekersServlet")
public class ViewJobSeekersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        UserDao dao = new UserDao();
        List<User> seekers = dao.getAllJobSeekers();

        req.setAttribute("seekers", seekers);
        req.getRequestDispatcher("admin/viewJobSeekers.jsp").forward(req, resp);
    }
}
