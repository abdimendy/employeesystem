<%@ page isErrorPage="true" contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="includes/head.jsp"/>
    <title>Error | EMS Pro</title>
</head>
<body class="login-page">
<div class="login-card" style="text-align:center;">
    <div class="login-logo">
        <div class="icon" style="background:linear-gradient(135deg,#ef4444,#dc2626);"><i class="fas fa-exclamation-triangle"></i></div>
        <h1>Something went wrong</h1>
        <p style="color:#64748b; margin:1rem 0;">An unexpected error occurred. Please try again.</p>
    </div>
    <a href="<%= request.getContextPath() %>/index.jsp" class="btn btn-primary" style="width:100%;">Back to Login</a>
</div>
</body>
</html>
