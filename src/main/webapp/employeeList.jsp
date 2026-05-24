<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/authCheck.jsp" %>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.model.Employee" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.employee.util.InputUtil" %>
<%@ page import="com.employee.dao.DepartmentDAO" %>
<%@ page import="com.employee.model.Department" %>
<%
    EmployeeDAO dao = new EmployeeDAO();
    List<Department> departments = new DepartmentDAO().getAllDepartments();
    int pageSize = 10;
    int currentPage = 1;
    try { currentPage = Integer.parseInt(request.getParameter("page")); } catch (Exception ignored) {}
    if (currentPage < 1) currentPage = 1;

    @SuppressWarnings("unchecked")
    List<Employee> employees = (List<Employee>) request.getAttribute("employees");
    Boolean isSearch = (Boolean) request.getAttribute("isSearch");
    String searchKeyword = (String) request.getAttribute("searchKeyword");

    int totalRecords;
    int totalPages = 1;
    if (employees == null) {
        totalRecords = dao.countEmployees();
        totalPages = Math.max(1, (int) Math.ceil((double) totalRecords / pageSize));
        if (currentPage > totalPages) currentPage = totalPages;
        employees = dao.getEmployeesPage(currentPage, pageSize);
    } else {
        totalRecords = employees.size();
        isSearch = true;
    }

    request.setAttribute("pageTitle", "Employee List");
    request.setAttribute("breadcrumb", searchKeyword != null ? "Search: " + searchKeyword : "Manage all employees");
    SimpleDateFormat dateFmt = new SimpleDateFormat("dd MMM yyyy");
    SimpleDateFormat inputDateFmt = new SimpleDateFormat("yyyy-MM-dd");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="includes/head.jsp"/>
    <title>Employee List | EMS Pro</title>
</head>
<body>
<div class="app-layout">
    <jsp:include page="includes/sidebar.jsp"/>
    <main class="main-content">
        <jsp:include page="includes/header.jsp"/>
        <div class="page-content">
            <jsp:include page="includes/flash.jsp"/>

            <div class="card employee-list-card">
                <div class="card-header list-header-pro">
                    <div class="list-header-left">
                        <h2><i class="fas fa-users"></i> Employee Directory</h2>
                        <p class="list-subtitle">Update and delete employees — all in one place</p>
                    </div>
                    <span class="record-pill"><i class="fas fa-database"></i> <%= totalRecords %> Total</span>
                </div>
                <div class="card-header list-toolbar">
                    <form class="search-bar" action="<%= request.getContextPath() %>/EmployeeServlet" method="get">
                        <input type="hidden" name="action" value="search">
                        <input type="text" name="keyword" class="form-control" placeholder="Search ID, name, email, department, position..."
                               value="<%= searchKeyword != null ? searchKeyword : "" %>">
                        <button type="submit" class="btn btn-primary"><i class="fas fa-search"></i> Search</button>
                        <a href="<%= request.getContextPath() %>/employeeList.jsp" class="btn btn-secondary"><i class="fas fa-redo"></i> Reset</a>
                        <button type="button" class="btn btn-outline" onclick="window.print()"><i class="fas fa-print"></i> Print</button>
                    </form>
                </div>

                <div class="card-body" style="padding:0;">
                    <% if (employees.isEmpty()) { %>
                    <div class="empty-state">
                        <i class="fas fa-user-slash"></i>
                        <h3>No employees found</h3>
                        <p style="color:#64748b; margin:0.75rem 0;">Database may be empty. Run <code>database/fix_employees.sql</code> in phpMyAdmin, or add a new employee.</p>
                        <a href="<%= request.getContextPath() %>/addEmployee.jsp" class="btn btn-primary"><i class="fas fa-plus"></i> Add Employee</a>
                    </div>
                    <% } else { %>
                    <div class="table-wrapper employee-table-wrap">
                        <table class="data-table employee-table-pro">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Employee</th>
                                <th>Gender</th>
                                <th>Department</th>
                                <th>Position</th>
                                <th>Salary</th>
                                <th>Joined</th>
                                <th class="col-actions-header"><span class="actions-head-label"><i class="fas fa-sliders"></i> Manage</span></th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (Employee emp : employees) {
                                String joined = emp.getDateJoined() != null ? dateFmt.format(emp.getDateJoined()) : "-";
                                String safeName = emp.getFullname().replace("'", "&#39;").replace("\"", "&quot;");
                                String initials = emp.getFullname().trim().length() > 0 ? emp.getFullname().trim().substring(0, 1).toUpperCase() : "?";
                                String gender = emp.getGender() != null ? emp.getGender() : "Male";
                                if (!"Female".equalsIgnoreCase(gender)) gender = "Male";
                                String genderClass = "Female".equalsIgnoreCase(gender) ? "female" : "male";
                                String dateJoinedAttr = emp.getDateJoined() != null ? inputDateFmt.format(emp.getDateJoined()) : "";
                                String safeAddr = InputUtil.escapeHtml(emp.getAddress());
                                String safeEmail = InputUtil.escapeHtml(emp.getEmail());
                                String safePhone = InputUtil.escapeHtml(emp.getPhone());
                                String safePosition = InputUtil.escapeHtml(emp.getPosition());
                                String deptName = emp.getDepartmentName() != null && !emp.getDepartmentName().isEmpty()
                                        ? emp.getDepartmentName() : "—";
                                String deptIdAttr = emp.getDepartmentId() != null ? String.valueOf(emp.getDepartmentId()) : "";
                            %>
                            <tr class="emp-row">
                                <td><span class="id-chip">#<%= String.format("%03d", emp.getId()) %></span></td>
                                <td>
                                    <div class="emp-cell">
                                        <div class="emp-avatar"><%= initials %></div>
                                        <div>
                                            <div class="emp-name"><%= emp.getFullname() %></div>
                                            <div class="emp-meta"><%= emp.getPosition() %> &bull; <%= emp.getEmail() %></div>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="gender-tag gender-<%= genderClass %>"><%= gender %></span></td>
                                <td><span class="position-tag"><%= deptName %></span></td>
                                <td><span class="position-tag"><%= emp.getPosition() %></span></td>
                                <td><span class="salary-pill">$<%= String.format("%,.2f", emp.getSalary()) %></span></td>
                                <td><span class="date-tag"><i class="far fa-calendar"></i> <%= joined %></span></td>
                                <td class="col-actions">
                                    <div class="action-panel">
                                        <div class="action-stickers">
                                            <button type="button" class="btn-sticker btn-sticker-edit" title="Update"
                                                    data-id="<%= emp.getId() %>"
                                                    data-fullname="<%= InputUtil.escapeHtml(emp.getFullname()) %>"
                                                    data-email="<%= safeEmail %>"
                                                    data-phone="<%= safePhone %>"
                                                    data-gender="<%= gender %>"
                                                    data-department-id="<%= deptIdAttr %>"
                                                    data-position="<%= safePosition %>"
                                                    data-salary="<%= emp.getSalary() %>"
                                                    data-address="<%= safeAddr %>"
                                                    data-date-joined="<%= dateJoinedAttr %>"
                                                    onclick="openEditFromButton(this)">
                                                <i class="fas fa-pen"></i>
                                            </button>
                                            <button type="button" class="btn-sticker btn-sticker-delete" title="Delete"
                                                    onclick="openDeleteModal(<%= emp.getId() %>, '<%= safeName %>')">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </div>
                    <% if (isSearch == null || !isSearch) { %>
                    <div class="pagination-bar">
                        <span>Page <%= currentPage %> of <%= totalPages %> (<%= totalRecords %> records)</span>
                        <div class="pagination-btns">
                            <% if (currentPage > 1) { %>
                            <a href="?page=<%= currentPage - 1 %>" class="btn btn-secondary btn-sm"><i class="fas fa-chevron-left"></i> Prev</a>
                            <% } %>
                            <% for (int p = 1; p <= totalPages; p++) { %>
                            <a href="?page=<%= p %>" class="btn btn-sm <%= p == currentPage ? "btn-primary" : "btn-outline" %>"><%= p %></a>
                            <% } %>
                            <% if (currentPage < totalPages) { %>
                            <a href="?page=<%= currentPage + 1 %>" class="btn btn-secondary btn-sm">Next <i class="fas fa-chevron-right"></i></a>
                            <% } %>
                        </div>
                    </div>
                    <% } %>
                    <% } %>
                </div>
            </div>
        </div>
        <jsp:include page="includes/footer.jsp"/>
    </main>
</div>

<div class="modal-overlay modal-pro" id="editModal">
    <div class="modal modal-pro-box">
        <div class="modal-header modal-header-pro modal-header-update">
            <div><h3><i class="fas fa-user-pen"></i> Update Employee</h3><p>Change fields then click Update to save</p></div>
            <button type="button" class="modal-close" onclick="closeEditModal()">&times;</button>
        </div>
        <form id="editModalForm" action="<%= request.getContextPath() %>/EmployeeServlet" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" id="edit_id">
            <div class="modal-body">
                <div class="form-grid">
                    <div class="form-group"><label>Full Name *</label><input type="text" name="fullname" id="edit_fullname" class="form-control" required></div>
                    <div class="form-group"><label>Email *</label><input type="email" name="email" id="edit_email" class="form-control" required></div>
                    <div class="form-group"><label>Phone *</label><input type="text" name="phone" id="edit_phone" class="form-control" required></div>
                    <div class="form-group"><label>Gender *</label>
                        <select name="gender" id="edit_gender" class="form-control" required>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                        </select>
                    </div>
                    <div class="form-group"><label>Department</label>
                        <select name="department_id" id="edit_department_id" class="form-control">
                            <option value="">— None —</option>
                            <% for (Department d : departments) { %>
                            <option value="<%= d.getId() %>"><%= d.getName() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group"><label>Position *</label><input type="text" name="position" id="edit_position" class="form-control" required></div>
                    <div class="form-group"><label>Salary *</label><input type="number" name="salary" id="edit_salary" class="form-control" step="0.01" required></div>
                    <div class="form-group"><label>Date Joined *</label><input type="date" name="date_joined" id="edit_date_joined" class="form-control" required></div>
                    <div class="form-group full-width"><label>Address *</label><textarea name="address" id="edit_address" class="form-control" rows="3" required></textarea></div>
                </div>
            </div>
            <div class="modal-footer modal-footer-pro">
                <button type="button" class="btn btn-secondary" onclick="closeEditModal()">Cancel</button>
                <button type="submit" class="btn-pro btn-edit-pro btn-modal-submit"><span class="btn-pro-icon"><i class="fas fa-save"></i></span><span class="btn-pro-text">Update</span></button>
            </div>
        </form>
    </div>
</div>

<div class="modal-overlay modal-pro delete-modal" id="deleteModal">
    <div class="modal modal-pro-box modal-delete-box">
        <div class="modal-body modal-delete-body">
            <div class="delete-icon-pro"><i class="fas fa-user-xmark"></i></div>
            <h3>Delete Employee?</h3>
            <p class="delete-msg">Remove <strong id="deleteEmployeeName"></strong> permanently?</p>
            <form id="deleteForm" action="<%= request.getContextPath() %>/EmployeeServlet" method="post" class="delete-form-pro">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="id" id="deleteEmployeeId">
                <button type="button" class="btn btn-secondary btn-lg-pro" onclick="closeDeleteModal()">Cancel</button>
                <button type="submit" class="btn-pro btn-remove-pro btn-lg-pro"><span class="btn-pro-icon"><i class="fas fa-trash"></i></span><span class="btn-pro-text">Confirm Delete</span></button>
            </form>
        </div>
    </div>
</div>

<script src="<%= request.getContextPath() %>/js/validation.js"></script>
<script src="<%= request.getContextPath() %>/js/app.js"></script>
</body>
</html>
