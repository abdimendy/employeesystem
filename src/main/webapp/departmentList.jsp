<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/authCheck.jsp" %>

<%@ page import="com.employee.dao.DepartmentDAO" %>

<%@ page import="com.employee.model.Department" %>

<%@ page import="java.util.List" %>

<%@ page import="com.employee.util.InputUtil" %>

<%

    List<Department> departments = new DepartmentDAO().getAllDepartments();

    request.setAttribute("pageTitle", "Departments");

    request.setAttribute("breadcrumb", "Manage company departments");

%>

<!DOCTYPE html>

<html lang="en">

<head>

    <jsp:include page="includes/head.jsp"/>

    <title>Departments | EMS Pro</title>

</head>

<body>

<div class="app-layout">

    <jsp:include page="includes/sidebar.jsp"/>

    <main class="main-content">

        <jsp:include page="includes/header.jsp"/>

        <div class="page-content">

            <jsp:include page="includes/flash.jsp"/>



            <div class="card">

                <div class="card-header list-header-pro">

                    <div class="list-header-left">

                        <h2><i class="fas fa-building"></i> Departments</h2>

                        <p class="list-subtitle">Add, update, and remove departments</p>

                    </div>

                    <button type="button" class="btn btn-primary" onclick="openAddDeptModal()">

                        <i class="fas fa-plus"></i> Add Department

                    </button>

                </div>

                <div class="card-body" style="padding:0;">

                    <% if (departments.isEmpty()) { %>

                    <div class="empty-state">

                        <i class="fas fa-building"></i>

                        <h3>No departments yet</h3>

                        <p style="color:#64748b;">Run <code>database/upgrade_departments.sql</code> in phpMyAdmin, or add your first department.</p>

                        <button type="button" class="btn btn-primary" onclick="openAddDeptModal()"><i class="fas fa-plus"></i> Add Department</button>

                    </div>

                    <% } else { %>

                    <div class="table-wrapper">

                        <table class="data-table employee-table-pro">

                            <thead>

                            <tr>

                                <th>ID</th>

                                <th>Name</th>

                                <th>Description</th>

                                <th>Employees</th>

                                <th class="col-actions-header">Actions</th>

                            </tr>

                            </thead>

                            <tbody>

                            <% for (Department dept : departments) {

                                String safeName = InputUtil.escapeHtml(dept.getName());

                                String safeDesc = InputUtil.escapeHtml(dept.getDescription() != null ? dept.getDescription() : "");

                            %>

                            <tr>

                                <td><span class="id-chip">#<%= String.format("%02d", dept.getId()) %></span></td>

                                <td><span class="position-tag"><%= dept.getName() %></span></td>

                                <td><%= safeDesc.isEmpty() ? "—" : safeDesc %></td>

                                <td><span class="record-pill" style="font-size:0.85rem;"><%= dept.getEmployeeCount() %></span></td>

                                <td class="col-actions">

                                    <div class="action-stickers">

                                        <button type="button" class="btn-sticker btn-sticker-edit" title="Edit"

                                                data-id="<%= dept.getId() %>"

                                                data-name="<%= safeName %>"

                                                data-description="<%= safeDesc %>"

                                                onclick="openEditDeptFromButton(this)">

                                            <i class="fas fa-pen"></i>

                                        </button>

                                        <button type="button" class="btn-sticker btn-sticker-delete" title="Delete"

                                                onclick="openDeleteDeptModal(<%= dept.getId() %>, '<%= safeName.replace("'", "&#39;") %>', <%= dept.getEmployeeCount() %>)">

                                            <i class="fas fa-trash"></i>

                                        </button>

                                    </div>

                                </td>

                            </tr>

                            <% } %>

                            </tbody>

                        </table>

                    </div>

                    <% } %>

                </div>

            </div>

        </div>

        <jsp:include page="includes/footer.jsp"/>

    </main>

</div>



<div class="modal-overlay modal-pro" id="deptFormModal">

    <div class="modal modal-pro-box">

        <div class="modal-header modal-header-pro modal-header-update">

            <div><h3 id="deptModalTitle"><i class="fas fa-building"></i> Add Department</h3><p id="deptModalSubtitle">Create a new department</p></div>

            <button type="button" class="modal-close" onclick="closeDeptFormModal()">&times;</button>

        </div>

        <form id="deptForm" action="<%= request.getContextPath() %>/DepartmentServlet" method="post">

            <input type="hidden" name="action" id="dept_action" value="add">

            <input type="hidden" name="id" id="dept_id" value="">

            <div class="modal-body">

                <div class="form-group">

                    <label>Department Name <span class="required">*</span></label>

                    <input type="text" name="name" id="dept_name" class="form-control" required maxlength="100">

                </div>

                <div class="form-group">

                    <label>Description</label>

                    <textarea name="description" id="dept_description" class="form-control" rows="3" maxlength="500"></textarea>

                </div>

            </div>

            <div class="modal-footer modal-footer-pro">

                <button type="button" class="btn btn-secondary" onclick="closeDeptFormModal()">Cancel</button>

                <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Save</button>

            </div>

        </form>

    </div>

</div>



<div class="modal-overlay modal-pro delete-modal" id="deleteDeptModal">

    <div class="modal modal-pro-box modal-delete-box">

        <div class="modal-body modal-delete-body">

            <div class="delete-icon-pro"><i class="fas fa-building-circle-xmark"></i></div>

            <h3>Delete Department?</h3>

            <p class="delete-msg">Remove <strong id="deleteDeptName"></strong>?</p>

            <p id="deleteDeptWarn" style="color:#dc2626; display:none;">Cannot delete: employees are assigned to this department.</p>

            <form id="deleteDeptForm" action="<%= request.getContextPath() %>/DepartmentServlet" method="post" class="delete-form-pro">

                <input type="hidden" name="action" value="delete">

                <input type="hidden" name="id" id="deleteDeptId">

                <button type="button" class="btn btn-secondary btn-lg-pro" onclick="closeDeleteDeptModal()">Cancel</button>

                <button type="submit" id="deleteDeptSubmit" class="btn-pro btn-remove-pro btn-lg-pro">

                    <span class="btn-pro-icon"><i class="fas fa-trash"></i></span><span class="btn-pro-text">Confirm Delete</span>

                </button>

            </form>

        </div>

    </div>

</div>



<script src="<%= request.getContextPath() %>/js/app.js"></script>

<script>

function openAddDeptModal() {

    document.getElementById('dept_action').value = 'add';

    document.getElementById('dept_id').value = '';

    document.getElementById('dept_name').value = '';

    document.getElementById('dept_description').value = '';

    document.getElementById('deptModalTitle').innerHTML = '<i class="fas fa-building"></i> Add Department';

    document.getElementById('deptModalSubtitle').textContent = 'Create a new department';

    document.getElementById('deptFormModal').classList.add('active');

    document.body.style.overflow = 'hidden';

}

function openEditDeptFromButton(btn) {

    document.getElementById('dept_action').value = 'update';

    document.getElementById('dept_id').value = btn.dataset.id;

    document.getElementById('dept_name').value = btn.dataset.name || '';

    document.getElementById('dept_description').value = btn.dataset.description || '';

    document.getElementById('deptModalTitle').innerHTML = '<i class="fas fa-pen"></i> Update Department';

    document.getElementById('deptModalSubtitle').textContent = 'Edit department details';

    document.getElementById('deptFormModal').classList.add('active');

    document.body.style.overflow = 'hidden';

}

function closeDeptFormModal() {

    document.getElementById('deptFormModal').classList.remove('active');

    document.body.style.overflow = '';

}

function openDeleteDeptModal(id, name, empCount) {

    document.getElementById('deleteDeptId').value = id;

    document.getElementById('deleteDeptName').textContent = name;

    const warn = document.getElementById('deleteDeptWarn');

    const submit = document.getElementById('deleteDeptSubmit');

    if (empCount > 0) {

        warn.style.display = 'block';

        submit.disabled = true;

        submit.style.opacity = '0.5';

    } else {

        warn.style.display = 'none';

        submit.disabled = false;

        submit.style.opacity = '1';

    }

    document.getElementById('deleteDeptModal').classList.add('active');

    document.body.style.overflow = 'hidden';

}

function closeDeleteDeptModal() {

    document.getElementById('deleteDeptModal').classList.remove('active');

    document.body.style.overflow = '';

}

</script>

</body>

</html>

