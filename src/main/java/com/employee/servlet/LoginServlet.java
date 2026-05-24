package com.employee.servlet;

import com.employee.dao.AdminDAO;
import com.employee.model.Admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Handles admin login and session creation.
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || username.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        Admin admin = adminDAO.authenticate(username.trim(), password.trim());
        if (admin != null) {
            HttpSession session = request.getSession(true);
            session.setAttribute("adminUser", admin.getUsername());
            session.setAttribute("adminName", admin.getFullname());
            String front = System.getenv("FRONTEND_SUCCESS_URL");
            if (front != null && !front.trim().isEmpty()) {
                response.sendRedirect(front.trim());
                return;
            }
            response.sendRedirect(request.getContextPath() + "/employeeList.jsp");
        } else {
            request.setAttribute("error", "Invalid username or password.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}
