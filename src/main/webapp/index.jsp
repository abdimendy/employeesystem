<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session != null && session.getAttribute("adminUser") != null) {
        response.sendRedirect(request.getContextPath() + "/employeeList.jsp");
        return;
    }
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="includes/head.jsp"/>
    <title>Login | EMS Pro v2.0</title>
</head>
<body>
<div class="login-page">
    <div class="login-orbs" aria-hidden="true">
        <span class="orb orb-1"></span>
        <span class="orb orb-2"></span>
        <span class="orb orb-3"></span>
    </div>
    <button type="button" class="btn-theme-toggle" onclick="toggleTheme()" aria-label="Toggle dark mode">
        <i class="fas fa-moon" id="themeIcon"></i> <span id="themeLabel">Dark Mode</span>
    </button>
    <div class="login-card">
        <div class="login-logo">
            <div class="icon"><i class="fas fa-building"></i></div>
            <h1>Employee Management</h1>
            <p>Sign in to manage your workforce</p>
        </div>

        <% if (error != null) { %>
        <div class="alert alert-error" style="margin-bottom:1.25rem;">
            <i class="fas fa-exclamation-circle"></i>
            <span><%= error %></span>
        </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/LoginServlet" method="post" id="loginForm">
            <div class="form-group login-field">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" class="form-control"
                       placeholder="Enter username" required autocomplete="username">
            </div>
            <div class="form-group login-field">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Enter password" required autocomplete="current-password">
            </div>
            <button type="submit" class="btn btn-primary login-submit">
                <i class="fas fa-sign-in-alt"></i> Sign In
            </button>
        </form>

        <p class="login-demo">
            Demo: <strong>admin</strong> / <strong>admin123</strong>
        </p>
    </div>
</div>
</body>
</html>
