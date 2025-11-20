package controller;

import dao.UserDao;
import entity.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDao dao = new UserDao();
        User admin = dao.findByEmailAndPassword(email, password);

        if (admin != null && "ADMIN".equals(admin.getRole())) {
            HttpSession session = req.getSession();
            session.setAttribute("admin", admin);
            resp.sendRedirect("admin/adminDashboard.jsp");
        } else {
            resp.sendRedirect("admin/adminLogin.jsp?error=1");
        }
    }
}
