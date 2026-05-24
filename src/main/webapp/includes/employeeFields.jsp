<%@ page import="com.employee.model.Employee" %>
<%@ page import="com.employee.dao.DepartmentDAO" %>
<%@ page import="com.employee.model.Department" %>
<%@ page import="java.util.List" %>
<%
    Employee empField = (Employee) request.getAttribute("empForm");
    if (empField == null) empField = new Employee();
    String genderVal = empField.getGender() != null && !"—".equals(empField.getGender()) ? empField.getGender() : "Male";
    List<Department> deptList = new DepartmentDAO().getAllDepartments();
    Integer selectedDeptId = empField.getDepartmentId();
%>
<div class="form-grid">
    <div class="form-group">
        <label>Full Name <span class="required">*</span></label>
        <input type="text" name="fullname" class="form-control" value="<%= empField.getFullname() != null ? empField.getFullname() : "" %>" required>
        <span class="error-text"></span>
    </div>
    <div class="form-group">
        <label>Email <span class="required">*</span></label>
        <input type="email" name="email" class="form-control" value="<%= empField.getEmail() != null ? empField.getEmail() : "" %>" required>
        <span class="error-text"></span>
    </div>
    <div class="form-group">
        <label>Phone <span class="required">*</span></label>
        <input type="text" name="phone" class="form-control" value="<%= empField.getPhone() != null ? empField.getPhone() : "" %>" required>
        <span class="error-text"></span>
    </div>
    <div class="form-group">
        <label>Gender <span class="required">*</span></label>
        <select name="gender" class="form-control" required>
            <option value="Male" <%= "Male".equals(genderVal) ? "selected" : "" %>>Male</option>
            <option value="Female" <%= "Female".equals(genderVal) ? "selected" : "" %>>Female</option>
        </select>
    </div>
    <div class="form-group">
        <label>Department</label>
        <select name="department_id" class="form-control">
            <option value="">— None —</option>
            <% for (Department d : deptList) { %>
            <option value="<%= d.getId() %>" <%= selectedDeptId != null && selectedDeptId == d.getId() ? "selected" : "" %>><%= d.getName() %></option>
            <% } %>
        </select>
    </div>
    <div class="form-group">
        <label>Position <span class="required">*</span></label>
        <input type="text" name="position" class="form-control" value="<%= empField.getPosition() != null ? empField.getPosition() : "" %>" required>
        <span class="error-text"></span>
    </div>
    <div class="form-group">
        <label>Salary ($) <span class="required">*</span></label>
        <input type="number" name="salary" class="form-control" step="0.01" min="0"
               value="<%= empField.getSalary() != null ? empField.getSalary() : "" %>" required>
        <span class="error-text"></span>
    </div>
    <div class="form-group">
        <label>Date Joined <span class="required">*</span></label>
        <input type="date" name="date_joined" class="form-control"
               value="<%= empField.getDateJoined() != null ? empField.getDateJoined() : "" %>" required>
        <span class="error-text"></span>
    </div>
    <div class="form-group full-width">
        <label>Address <span class="required">*</span></label>
        <textarea name="address" class="form-control" rows="3" required><%= empField.getAddress() != null ? empField.getAddress() : "" %></textarea>
        <span class="error-text"></span>
    </div>
</div>
