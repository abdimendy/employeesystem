package com.employee.servlet;

import com.employee.dao.DepartmentDAO;
import com.employee.model.Department;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/DepartmentServlet")
public class DepartmentServlet extends HttpServlet {

    private final DepartmentDAO departmentDAO = new DepartmentDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("departmentList.jsp");
            return;
        }

        switch (action) {
            case "add":
                handleAdd(request, response);
                break;
            case "update":
                handleUpdate(request, response);
                break;
            case "delete":
                handleDelete(request, response);
                break;
            default:
                response.sendRedirect("departmentList.jsp");
        }
    }

    private void handleAdd(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Department dept = buildFromRequest(request, 0);
        if (dept.getName().isEmpty()) {
            setFlash(request, "error", "Department name is required.");
            response.sendRedirect("departmentList.jsp");
            return;
        }
        boolean success = departmentDAO.addDepartment(dept);
        setFlash(request, success ? "success" : "error",
                success ? "Department added successfully!" : "Failed to add department. Name may already exist.");
        response.sendRedirect("departmentList.jsp");
    }

    private void handleUpdate(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = parseInt(request.getParameter("id"), 0);
        if (id <= 0) {
            setFlash(request, "error", "Invalid department.");
            response.sendRedirect("departmentList.jsp");
            return;
        }
        Department dept = buildFromRequest(request, id);
        if (dept.getName().isEmpty()) {
            setFlash(request, "error", "Department name is required.");
            response.sendRedirect("departmentList.jsp");
            return;
        }
        boolean success = departmentDAO.updateDepartment(dept);
        setFlash(request, success ? "success" : "error",
                success ? "Department updated successfully!" : "Failed to update department.");
        response.sendRedirect("departmentList.jsp");
    }

    private void handleDelete(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = parseInt(request.getParameter("id"), 0);
        if (id <= 0) {
            setFlash(request, "error", "Invalid department.");
            response.sendRedirect("departmentList.jsp");
            return;
        }
        if (departmentDAO.countEmployeesInDepartment(id) > 0) {
            setFlash(request, "error", "Cannot delete: employees are assigned to this department.");
            response.sendRedirect("departmentList.jsp");
            return;
        }
        boolean success = departmentDAO.deleteDepartment(id);
        setFlash(request, success ? "success" : "error",
                success ? "Department deleted successfully!" : "Failed to delete department.");
        response.sendRedirect("departmentList.jsp");
    }

    private Department buildFromRequest(HttpServletRequest request, int id) {
        Department dept = new Department();
        dept.setId(id);
        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        dept.setName(name == null ? "" : name.trim());
        dept.setDescription(desc == null ? "" : desc.trim());
        return dept;
    }

    private int parseInt(String value, int defaultValue) {
        try {
            return Integer.parseInt(value);
        } catch (Exception e) {
            return defaultValue;
        }
    }

    private boolean isLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("adminUser") != null;
    }

    private void setFlash(HttpServletRequest request, String type, String message) {
        HttpSession session = request.getSession();
        session.setAttribute("flashType", type);
        session.setAttribute("flashMessage", message);
    }
}
