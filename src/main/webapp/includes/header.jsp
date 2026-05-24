<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String pageTitle = (String) request.getAttribute("pageTitle");
    String breadcrumb = (String) request.getAttribute("breadcrumb");
    if (pageTitle == null) pageTitle = "Employee Management";
    if (breadcrumb == null) breadcrumb = "Home";
%>
<header class="topbar">
    <div style="display:flex; align-items:center; gap:1rem;">
        <button type="button" class="mobile-toggle" onclick="toggleSidebar()" aria-label="Toggle menu">
            <i class="fas fa-bars"></i>
        </button>
        <div>
            <h1><%= pageTitle %></h1>
            <div class="breadcrumb"><%= breadcrumb %></div>
        </div>
    </div>
    <div class="topbar-actions">
        <a href="<%= request.getContextPath() %>/addEmployee.jsp" class="btn btn-primary btn-sm">
            <i class="fas fa-plus"></i> Add Employee
        </a>
    </div>
</header>
