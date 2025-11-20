package controller;

import dao.UserDao;
import dao.CompanyDao;
import entity.User;
import entity.Company;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewEmployersServlet")
public class ViewEmployersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        UserDao userDao = new UserDao();
        List<User> employers = userDao.getAllEmployers();

        req.setAttribute("employers", employers);
        req.getRequestDispatcher("admin/viewEmployers.jsp").forward(req, resp);
    }
}
