<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/authCheck.jsp" %>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.dao.DepartmentDAO" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.util.Map" %>
<%
    EmployeeDAO dao = new EmployeeDAO();
    DepartmentDAO deptDao = new DepartmentDAO();
    int totalEmployees = dao.countEmployees();
    BigDecimal totalSalary = dao.totalSalary();
    Map<String, Integer> byGender = dao.countByGender();
    Map<String, Integer> byPosition = dao.countByPosition();
    Map<String, Integer> byDepartment = deptDao.countEmployeesByDepartment();
    request.setAttribute("pageTitle", "Dashboard");
    request.setAttribute("breadcrumb", "Overview & analytics");

    StringBuilder genderLabels = new StringBuilder("[");
    StringBuilder genderData = new StringBuilder("[");
    boolean first = true;
    for (Map.Entry<String, Integer> e : byGender.entrySet()) {
        if (!first) { genderLabels.append(","); genderData.append(","); }
        genderLabels.append("\"").append(e.getKey()).append("\"");
        genderData.append(e.getValue());
        first = false;
    }
    genderLabels.append("]");
    genderData.append("]");

    StringBuilder posLabels = new StringBuilder("[");
    StringBuilder posData = new StringBuilder("[");
    first = true;
    for (Map.Entry<String, Integer> e : byPosition.entrySet()) {
        if (!first) { posLabels.append(","); posData.append(","); }
        posLabels.append("\"").append(e.getKey().replace("\"", "")).append("\"");
        posData.append(e.getValue());
        first = false;
    }
    posLabels.append("]");
    posData.append("]");

    StringBuilder deptLabels = new StringBuilder("[");
    StringBuilder deptData = new StringBuilder("[");
    first = true;
    for (Map.Entry<String, Integer> e : byDepartment.entrySet()) {
        if (!first) { deptLabels.append(","); deptData.append(","); }
        deptLabels.append("\"").append(e.getKey().replace("\"", "")).append("\"");
        deptData.append(e.getValue());
        first = false;
    }
    deptLabels.append("]");
    deptData.append("]");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="includes/head.jsp"/>
    <title>Dashboard | EMS Pro</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
</head>
<body>
<div class="app-layout">
    <jsp:include page="includes/sidebar.jsp"/>
    <main class="main-content">
        <jsp:include page="includes/header.jsp"/>
        <div class="page-content">
            <jsp:include page="includes/flash.jsp"/>
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon purple"><i class="fas fa-users"></i></div>
                    <div><h3><%= totalEmployees %></h3><p>Employees</p></div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon green"><i class="fas fa-dollar-sign"></i></div>
                    <div><h3>$<%= String.format("%,.0f", totalSalary) %></h3><p>Total Salary</p></div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon cyan"><i class="fas fa-building"></i></div>
                    <div><h3><%= byDepartment.size() %></h3><p>Departments</p></div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon orange"><i class="fas fa-check-circle"></i></div>
                    <div><h3>CRUD</h3><p>Full System Ready</p></div>
                </div>
            </div>
            <div class="charts-grid">
                <div class="card">
                    <div class="card-header"><h2><i class="fas fa-venus-mars"></i> Gender</h2></div>
                    <div class="card-body chart-body"><canvas id="genderChart"></canvas></div>
                </div>
                <div class="card">
                    <div class="card-header"><h2><i class="fas fa-briefcase"></i> By Position</h2></div>
                    <div class="card-body chart-body"><canvas id="posChart"></canvas></div>
                </div>
                <div class="card">
                    <div class="card-header"><h2><i class="fas fa-building"></i> By Department</h2></div>
                    <div class="card-body chart-body"><canvas id="deptChart"></canvas></div>
                </div>
            </div>
            <div class="card">
                <div class="card-header"><h2><i class="fas fa-bolt"></i> Quick Actions</h2></div>
                <div class="card-body btn-group">
                    <a href="<%= request.getContextPath() %>/addEmployee.jsp" class="btn btn-primary"><i class="fas fa-plus"></i> Add</a>
                    <a href="<%= request.getContextPath() %>/departmentList.jsp" class="btn btn-primary"><i class="fas fa-building"></i> Departments</a>
                    <a href="<%= request.getContextPath() %>/employeeList.jsp" class="btn btn-success"><i class="fas fa-list"></i> List</a>
                </div>
            </div>
        </div>
        <jsp:include page="includes/footer.jsp"/>
    </main>
</div>
<script>
(function () {
    function chartOpts(legend) {
        var t = window.getEmsChartTheme ? window.getEmsChartTheme() : { text: '#64748b', grid: '#e2e8f0', legend: '#334155' };
        var opts = {
            plugins: {
                legend: {
                    position: legend ? 'bottom' : 'top',
                    display: legend ? true : false,
                    labels: { color: t.legend, padding: 14, font: { size: 11 } }
                }
            }
        };
        if (!legend) {
            opts.scales = {
                x: { ticks: { color: t.text }, grid: { color: t.grid } },
                y: { beginAtZero: true, ticks: { stepSize: 1, color: t.text }, grid: { color: t.grid } }
            };
        }
        return opts;
    }

    var genderChart = new Chart(document.getElementById('genderChart'), {
        type: 'doughnut',
        data: { labels: <%= genderLabels %>, datasets: [{ data: <%= genderData %>, backgroundColor: ['#6366f1','#ec4899','#06b6d4'] }] },
        options: chartOpts(true)
    });
    registerEmsChart(genderChart);

    var posChart = new Chart(document.getElementById('posChart'), {
        type: 'bar',
        data: { labels: <%= posLabels %>, datasets: [{ label: 'Employees', data: <%= posData %>, backgroundColor: '#4f46e5', borderRadius: 8 }] },
        options: chartOpts(false)
    });
    registerEmsChart(posChart);

    if (document.getElementById('deptChart')) {
        var deptChart = new Chart(document.getElementById('deptChart'), {
            type: 'bar',
            data: { labels: <%= deptLabels %>, datasets: [{ label: 'Employees', data: <%= deptData %>, backgroundColor: '#06b6d4', borderRadius: 8 }] },
            options: chartOpts(false)
        });
        registerEmsChart(deptChart);
    }
})();
</script>
<script src="<%= request.getContextPath() %>/js/app.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function () {
    if (typeof refreshEmsCharts === 'function') refreshEmsCharts();
});
</script>
</body>
</html>
