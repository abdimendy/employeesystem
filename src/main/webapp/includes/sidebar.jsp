<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String currentPage = request.getRequestURI();
    String adminName = (String) session.getAttribute("adminName");
    if (adminName == null) adminName = "Administrator";
    String initial = adminName.length() > 0 ? adminName.substring(0, 1).toUpperCase() : "A";
%>
<aside class="sidebar" id="sidebar">
    <div class="sidebar-brand">
        <div class="brand-icon"><i class="fas fa-users-cog"></i></div>
        <div>
            <h2>EMS Pro</h2>
            <span>Employee Management</span>
        </div>
    </div>

    <nav class="sidebar-nav">
        <a href="<%= request.getContextPath() %>/employeeList.jsp"
           class="nav-item <%= currentPage.contains("employeeList") ? "active" : "" %>">
            <i class="fas fa-list"></i> All Employees
        </a>
        <a href="<%= request.getContextPath() %>/addEmployee.jsp"
           class="nav-item <%= currentPage.contains("addEmployee") ? "active" : "" %>">
            <i class="fas fa-user-plus"></i> Add Employee
        </a>
        <a href="<%= request.getContextPath() %>/departmentList.jsp"
           class="nav-item <%= currentPage.contains("departmentList") ? "active" : "" %>">
            <i class="fas fa-building"></i> Departments
        </a>
        <a href="<%= request.getContextPath() %>/dashboard.jsp"
           class="nav-item <%= currentPage.contains("dashboard") ? "active" : "" %>">
            <i class="fas fa-chart-pie"></i> Dashboard
        </a>
        <a href="<%= request.getContextPath() %>/changePassword.jsp"
           class="nav-item <%= currentPage.contains("changePassword") ? "active" : "" %>">
            <i class="fas fa-key"></i> Change Password
        </a>
    </nav>

    <div class="sidebar-footer">
        <button type="button" class="btn btn-theme-toggle" onclick="toggleTheme()" style="width:100%; margin-bottom:0.75rem;">
            <i class="fas fa-moon" id="themeIcon"></i> <span id="themeLabel">Dark Mode</span>
        </button>
        <div class="user-info">
            <div class="user-avatar"><%= initial %></div>
            <div>
                <div class="name"><%= adminName %></div>
                <div class="role">System Admin</div>
            </div>
        </div>
        <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn btn-outline sidebar-logout">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </div>
</aside>
