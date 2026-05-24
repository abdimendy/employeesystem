package com.employee.servlet;

import com.employee.dao.EmployeeDAO;
import com.employee.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;

@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {

    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("employeeList.jsp");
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
                response.sendRedirect("employeeList.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            handleDelete(request, response);
            return;
        }
        if ("search".equals(action)) {
            handleSearch(request, response);
            return;
        }
        response.sendRedirect("employeeList.jsp");
    }

    private void handleAdd(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Employee employee = buildEmployeeFromRequest(request, 0);
        boolean success = employeeDAO.addEmployee(employee);
        setFlash(request, success ? "success" : "error",
                success ? "Employee added successfully!" : "Failed to add employee. Email may already exist.");
        response.sendRedirect("employeeList.jsp");
    }

    private void handleUpdate(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = parseInt(request.getParameter("id"), 0);
        if (id <= 0) {
            setFlash(request, "error", "Invalid employee. Please try again.");
            response.sendRedirect("employeeList.jsp");
            return;
        }
        Employee employee = buildEmployeeFromRequest(request, id);
        if (employee.getDateJoined() == null) {
            setFlash(request, "error", "Date joined is required.");
            response.sendRedirect("employeeList.jsp");
            return;
        }
        boolean success = employeeDAO.updateEmployee(employee);
        setFlash(request, success ? "success" : "error",
                success ? "Employee updated successfully!" : "Failed to update employee.");
        response.sendRedirect("employeeList.jsp");
    }

    private void handleDelete(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = parseInt(request.getParameter("id"), 0);
        boolean success = employeeDAO.deleteEmployee(id);
        setFlash(request, success ? "success" : "error",
                success ? "Employee deleted successfully!" : "Failed to delete employee.");
        response.sendRedirect("employeeList.jsp");
    }

    private void handleSearch(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword == null || keyword.trim().isEmpty()) {
            response.sendRedirect("employeeList.jsp");
            return;
        }
        request.setAttribute("employees", employeeDAO.searchEmployees(keyword));
        request.setAttribute("searchKeyword", keyword.trim());
        request.setAttribute("isSearch", true);
        request.getRequestDispatcher("employeeList.jsp").forward(request, response);
    }

    private Employee buildEmployeeFromRequest(HttpServletRequest request, int id) {
        Employee employee = new Employee();
        employee.setId(id);
        employee.setFullname(trim(request.getParameter("fullname")));
        employee.setEmail(trim(request.getParameter("email")));
        employee.setPhone(trim(request.getParameter("phone")));
        String gender = trim(request.getParameter("gender"));
        employee.setGender("Female".equalsIgnoreCase(gender) ? "Female" : "Male");
        try {
            String deptStr = trim(request.getParameter("department_id"));
            if (!deptStr.isEmpty()) {
                employee.setDepartmentId(Integer.parseInt(deptStr));
            }
        } catch (Exception ignored) {
        }
        employee.setPosition(trim(request.getParameter("position")));
        try {
            String salaryStr = trim(request.getParameter("salary"));
            employee.setSalary(salaryStr.isEmpty() ? BigDecimal.ZERO : new BigDecimal(salaryStr));
        } catch (Exception e) {
            employee.setSalary(BigDecimal.ZERO);
        }
        employee.setAddress(trim(request.getParameter("address")));
        try {
            String dateStr = trim(request.getParameter("date_joined"));
            if (!dateStr.isEmpty()) {
                employee.setDateJoined(Date.valueOf(dateStr));
            }
        } catch (Exception ignored) {
        }
        return employee;
    }

    private String trim(String s) {
        return s == null ? "" : s.trim();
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
