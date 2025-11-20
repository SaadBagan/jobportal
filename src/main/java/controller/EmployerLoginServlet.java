package controller;

import dao.UserDao;
import entity.User;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/EmployerLoginServlet")
public class EmployerLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDao dao = new UserDao();
        User emp = dao.findByEmailAndPassword(email, password);

        if (emp != null && "EMPLOYER".equals(emp.getRole())) {
            HttpSession session = req.getSession();
            session.setAttribute("employer", emp);
            resp.sendRedirect("employer/employerDashboard.jsp");
        } else {
            resp.sendRedirect("employer/employerLogin.jsp?error=1");
        }
    }
}
