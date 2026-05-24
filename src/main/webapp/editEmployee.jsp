<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/authCheck.jsp" %>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.model.Employee" %>
<%
    int id = 0;
    try { id = Integer.parseInt(request.getParameter("id")); } catch (Exception ignored) {}
    Employee emp = new EmployeeDAO().getEmployeeById(id);
    if (emp == null) {
        session.setAttribute("flashType", "error");
        session.setAttribute("flashMessage", "Employee not found.");
        response.sendRedirect(request.getContextPath() + "/employeeList.jsp");
        return;
    }
    request.setAttribute("empForm", emp);
    request.setAttribute("pageTitle", "Edit Employee");
    request.setAttribute("breadcrumb", "Update #" + emp.getId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="includes/head.jsp"/>
    <title>Edit Employee | EMS Pro</title>
</head>
<body>
<div class="app-layout">
    <jsp:include page="includes/sidebar.jsp"/>
    <main class="main-content">
        <jsp:include page="includes/header.jsp"/>
        <div class="page-content">
            <jsp:include page="includes/flash.jsp"/>
            <div class="card">
                <div class="card-header"><h2><i class="fas fa-user-pen"></i> Edit #<%= emp.getId() %></h2></div>
                <div class="card-body">
                    <form id="editEmployeeForm" action="<%= request.getContextPath() %>/EmployeeServlet" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="<%= emp.getId() %>">
                        <jsp:include page="includes/employeeFields.jsp"/>
                        <div class="btn-group">
                            <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Update</button>
                            <a href="<%= request.getContextPath() %>/employeeList.jsp" class="btn btn-secondary">Back</a>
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
