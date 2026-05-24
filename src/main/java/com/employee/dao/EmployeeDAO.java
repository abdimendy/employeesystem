package com.employee.dao;

import com.employee.database.DBConnection;
import com.employee.model.Employee;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Employee DAO — always reads with SELECT * (works with any schema).
 */
public class EmployeeDAO {

    private static Boolean hasGenderColumn;
    private static Boolean hasDepartmentColumn;

    private boolean hasGenderColumn() {
        if (hasGenderColumn != null) {
            return hasGenderColumn;
        }
        try (Connection conn = DBConnection.getConnection()) {
            DatabaseMetaData meta = conn.getMetaData();
            try (ResultSet rs = meta.getColumns(null, null, "employees", "gender")) {
                hasGenderColumn = rs.next();
            }
        } catch (SQLException e) {
            hasGenderColumn = false;
        }
        return hasGenderColumn;
    }

    private boolean hasDepartmentColumn() {
        if (hasDepartmentColumn != null) {
            return hasDepartmentColumn;
        }
        try (Connection conn = DBConnection.getConnection()) {
            DatabaseMetaData meta = conn.getMetaData();
            try (ResultSet rs = meta.getColumns(null, null, "employees", "department_id")) {
                hasDepartmentColumn = rs.next();
            }
        } catch (SQLException e) {
            hasDepartmentColumn = false;
        }
        return hasDepartmentColumn;
    }

    private String employeeSelectSql() {
        if (hasDepartmentColumn()) {
            return "SELECT e.*, d.name AS department_name FROM employees e "
                    + "LEFT JOIN departments d ON e.department_id = d.id";
        }
        return "SELECT * FROM employees";
    }

    private Employee mapRow(ResultSet rs) throws SQLException {
        Employee employee = new Employee();
        employee.setId(rs.getInt("id"));
        employee.setFullname(rs.getString("fullname"));
        employee.setEmail(rs.getString("email"));
        employee.setPhone(rs.getString("phone"));
        try {
            employee.setGender(rs.getString("gender"));
        } catch (SQLException e) {
            employee.setGender("Male");
        }
        try {
            int deptId = rs.getInt("department_id");
            if (!rs.wasNull()) {
                employee.setDepartmentId(deptId);
            }
        } catch (SQLException ignored) {
        }
        try {
            employee.setDepartmentName(rs.getString("department_name"));
        } catch (SQLException ignored) {
        }
        employee.setPosition(rs.getString("position"));
        employee.setSalary(rs.getBigDecimal("salary"));
        employee.setAddress(rs.getString("address"));
        employee.setDateJoined(rs.getDate("date_joined"));
        try {
            employee.setCreatedAt(rs.getTimestamp("created_at"));
            employee.setUpdatedAt(rs.getTimestamp("updated_at"));
        } catch (SQLException ignored) {
        }
        return employee;
    }

    public boolean addEmployee(Employee employee) {
        if (hasGenderColumn() && hasDepartmentColumn()) {
            String sql = "INSERT INTO employees (fullname, email, phone, gender, department_id, position, salary, address, date_joined) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                bindWithGenderAndDepartment(ps, employee);
                return ps.executeUpdate() > 0;
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        if (hasGenderColumn()) {
            String sql = "INSERT INTO employees (fullname, email, phone, gender, position, salary, address, date_joined) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                bindWithGender(ps, employee);
                return ps.executeUpdate() > 0;
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        String sql = "INSERT INTO employees (fullname, email, phone, position, salary, address, date_joined) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            bindBasic(ps, employee);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Employee> getEmployeesPage(int page, int pageSize) {
        return queryList(employeeSelectSql() + " ORDER BY e.id DESC LIMIT ? OFFSET ?",
                pageSize, (page - 1) * pageSize);
    }

    public List<Employee> getAllEmployees() {
        String order = hasDepartmentColumn() ? " ORDER BY e.id DESC" : " ORDER BY id DESC";
        return queryList(employeeSelectSql() + order, -1, -1);
    }

    public Employee getEmployeeById(int id) {
        String sql = hasDepartmentColumn()
                ? employeeSelectSql() + " WHERE e.id = ?"
                : "SELECT * FROM employees WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Employee> searchEmployees(String keyword) {
        String pattern = "%" + keyword.trim() + "%";
        String sql;
        int n;
        if (hasDepartmentColumn()) {
            sql = employeeSelectSql() + " WHERE CAST(e.id AS CHAR) LIKE ? OR e.fullname LIKE ? "
                    + "OR e.email LIKE ? OR e.phone LIKE ? OR e.position LIKE ? OR e.gender LIKE ? "
                    + "OR d.name LIKE ? ORDER BY e.id DESC";
            n = 7;
        } else if (hasGenderColumn()) {
            sql = "SELECT * FROM employees WHERE CAST(id AS CHAR) LIKE ? OR fullname LIKE ? "
                    + "OR email LIKE ? OR phone LIKE ? OR position LIKE ? OR gender LIKE ? ORDER BY id DESC";
            n = 6;
        } else {
            sql = "SELECT * FROM employees WHERE CAST(id AS CHAR) LIKE ? OR fullname LIKE ? "
                    + "OR email LIKE ? OR phone LIKE ? OR position LIKE ? ORDER BY id DESC";
            n = 5;
        }
        List<Employee> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            for (int i = 1; i <= n; i++) {
                ps.setString(i, pattern);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateEmployee(Employee employee) {
        if (hasGenderColumn() && hasDepartmentColumn()) {
            String sql = "UPDATE employees SET fullname=?, email=?, phone=?, gender=?, department_id=?, position=?, "
                    + "salary=?, address=?, date_joined=? WHERE id=?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                bindWithGenderAndDepartment(ps, employee);
                ps.setInt(10, employee.getId());
                return ps.executeUpdate() > 0;
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        if (hasGenderColumn()) {
            String sql = "UPDATE employees SET fullname=?, email=?, phone=?, gender=?, position=?, "
                    + "salary=?, address=?, date_joined=? WHERE id=?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                bindWithGender(ps, employee);
                ps.setInt(9, employee.getId());
                return ps.executeUpdate() > 0;
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        String sql = "UPDATE employees SET fullname=?, email=?, phone=?, position=?, "
                + "salary=?, address=?, date_joined=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            bindBasic(ps, employee);
            ps.setInt(8, employee.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteEmployee(int id) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("DELETE FROM employees WHERE id = ?")) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int countEmployees() {
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM employees")) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public BigDecimal totalSalary() {
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery("SELECT COALESCE(SUM(salary), 0) FROM employees")) {
            if (rs.next()) {
                return rs.getBigDecimal(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    public Map<String, Integer> countByGender() {
        Map<String, Integer> map = new LinkedHashMap<>();
        if (!hasGenderColumn()) {
            int total = countEmployees();
            if (total > 0) {
                map.put("Male", total);
            }
            return map;
        }
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(
                     "SELECT gender, COUNT(*) AS cnt FROM employees GROUP BY gender")) {
            while (rs.next()) {
                String g = rs.getString("gender");
                if ("Male".equalsIgnoreCase(g) || "Female".equalsIgnoreCase(g)) {
                    map.put(g, rs.getInt("cnt"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return map;
    }

    public Map<String, Integer> countByPosition() {
        Map<String, Integer> map = new LinkedHashMap<>();
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(
                     "SELECT position, COUNT(*) AS cnt FROM employees GROUP BY position")) {
            while (rs.next()) {
                map.put(rs.getString("position"), rs.getInt("cnt"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return map;
    }

    private void bindBasic(PreparedStatement ps, Employee e) throws SQLException {
        ps.setString(1, e.getFullname());
        ps.setString(2, e.getEmail());
        ps.setString(3, e.getPhone());
        ps.setString(4, e.getPosition());
        ps.setBigDecimal(5, e.getSalary());
        ps.setString(6, e.getAddress());
        ps.setDate(7, e.getDateJoined());
    }

    private void bindWithGender(PreparedStatement ps, Employee e) throws SQLException {
        ps.setString(1, e.getFullname());
        ps.setString(2, e.getEmail());
        ps.setString(3, e.getPhone());
        String g = e.getGender();
        if (!"Female".equalsIgnoreCase(g)) {
            g = "Male";
        }
        ps.setString(4, g);
        ps.setString(5, e.getPosition());
        ps.setBigDecimal(6, e.getSalary());
        ps.setString(7, e.getAddress());
        ps.setDate(8, e.getDateJoined());
    }

    private void bindWithGenderAndDepartment(PreparedStatement ps, Employee e) throws SQLException {
        ps.setString(1, e.getFullname());
        ps.setString(2, e.getEmail());
        ps.setString(3, e.getPhone());
        String g = e.getGender();
        if (!"Female".equalsIgnoreCase(g)) {
            g = "Male";
        }
        ps.setString(4, g);
        if (e.getDepartmentId() != null && e.getDepartmentId() > 0) {
            ps.setInt(5, e.getDepartmentId());
        } else {
            ps.setNull(5, java.sql.Types.INTEGER);
        }
        ps.setString(6, e.getPosition());
        ps.setBigDecimal(7, e.getSalary());
        ps.setString(8, e.getAddress());
        ps.setDate(9, e.getDateJoined());
    }

    private List<Employee> queryList(String sql, int limit, int offset) {
        List<Employee> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (limit > 0) {
                ps.setInt(1, limit);
                ps.setInt(2, offset);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
