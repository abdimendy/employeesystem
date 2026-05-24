<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/authCheck.jsp" %>
<%
    request.setAttribute("pageTitle", "Add Employee");
    request.setAttribute("breadcrumb", "Register new employee");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="includes/head.jsp"/>
    <title>Add Employee | EMS Pro</title>
</head>
<body>
<div class="app-layout">
    <jsp:include page="includes/sidebar.jsp"/>
    <main class="main-content">
        <jsp:include page="includes/header.jsp"/>
        <div class="page-content">
            <jsp:include page="includes/flash.jsp"/>
            <div class="card">
                <div class="card-header"><h2><i class="fas fa-user-plus"></i> New Employee</h2></div>
                <div class="card-body">
                    <form id="addEmployeeForm" action="<%= request.getContextPath() %>/EmployeeServlet" method="post">
                        <input type="hidden" name="action" value="add">
                        <jsp:include page="includes/employeeFields.jsp"/>
                        <div class="btn-group">
                            <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Add Employee</button>
                            <button type="button" class="btn btn-secondary" onclick="resetForm('addEmployeeForm')">Reset</button>
                            <a href="<%= request.getContextPath() %>/employeeList.jsp" class="btn btn-outline">Back</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <jsp:include page="includes/footer.jsp"/>
    </main>
</div>
<script src="<%= request.getContextPath() %>/js/validation.js"></script>
<script src="<%= request.getContextPath() %>/js/app.js"></script>
</body>
</html>
