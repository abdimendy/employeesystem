<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/authCheck.jsp" %>
<%
    request.setAttribute("pageTitle", "Change Password");
    request.setAttribute("breadcrumb", "Security settings");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="includes/head.jsp"/>
    <title>Change Password | EMS Pro</title>
</head>
<body>
<div class="app-layout">
    <jsp:include page="includes/sidebar.jsp"/>
    <main class="main-content">
        <jsp:include page="includes/header.jsp"/>
        <div class="page-content">
            <jsp:include page="includes/flash.jsp"/>
            <div class="card" style="max-width:520px;">
                <div class="card-header"><h2><i class="fas fa-key"></i> Change Password</h2></div>
                <div class="card-body">
                    <form action="<%= request.getContextPath() %>/ChangePasswordServlet" method="post">
                        <div class="form-group" style="margin-bottom:1rem;">
                            <label>Current Password</label>
                            <input type="password" name="old_password" class="form-control" required>
                        </div>
                        <div class="form-group" style="margin-bottom:1rem;">
                            <label>New Password (min 6 chars)</label>
                            <input type="password" name="new_password" class="form-control" minlength="6" required>
                        </div>
                        <div class="form-group" style="margin-bottom:1.5rem;">
                            <label>Confirm New Password</label>
                            <input type="password" name="confirm_password" class="form-control" required>
                        </div>
                        <button type="submit" class="btn btn-primary"><i class="fas fa-lock"></i> Update Password</button>
                    </form>
                </div>
            </div>
        </div>
        <jsp:include page="includes/footer.jsp"/>
    </main>
</div>
<script src="<%= request.getContextPath() %>/js/app.js"></script>
</body>
</html>
