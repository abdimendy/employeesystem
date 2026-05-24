package com.employee.servlet;

import com.employee.dao.AdminDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/ChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        String username = (String) session.getAttribute("adminUser");
        String oldPass = request.getParameter("old_password");
        String newPass = request.getParameter("new_password");
        String confirm = request.getParameter("confirm_password");

        if (newPass == null || newPass.length() < 6) {
            session.setAttribute("flashType", "error");
            session.setAttribute("flashMessage", "New password must be at least 6 characters.");
            response.sendRedirect("changePassword.jsp");
            return;
        }

        if (!newPass.equals(confirm)) {
            session.setAttribute("flashType", "error");
            session.setAttribute("flashMessage", "New passwords do not match.");
            response.sendRedirect("changePassword.jsp");
            return;
        }

        boolean ok = adminDAO.changePassword(username, oldPass, newPass);
        if (ok) {
            session.setAttribute("flashType", "success");
            session.setAttribute("flashMessage", "Password updated successfully!");
        } else {
            session.setAttribute("flashType", "error");
            session.setAttribute("flashMessage", "Current password is incorrect.");
        }
        response.sendRedirect("changePassword.jsp");
    }
}
