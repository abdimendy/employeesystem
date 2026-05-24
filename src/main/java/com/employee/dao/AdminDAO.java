package com.employee.dao;

import com.employee.database.DBConnection;
import com.employee.model.Admin;
import com.employee.util.PasswordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminDAO {

    public Admin findByUsername(String username) {
        String sql = "SELECT * FROM admin WHERE username = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Admin authenticate(String username, String password) {
        Admin admin = findByUsername(username);
        if (admin == null) return null;
        if (PasswordUtil.verifyPassword(password, admin.getPassword())) {
            if (!PasswordUtil.isHashed(admin.getPassword())) {
                updatePasswordHash(username, PasswordUtil.hashPassword(password));
            }
            return admin;
        }
        return null;
    }

    public boolean changePassword(String username, String oldPassword, String newPassword) {
        Admin admin = findByUsername(username);
        if (admin == null || !PasswordUtil.verifyPassword(oldPassword, admin.getPassword())) {
            return false;
        }
        return updatePasswordHash(username, PasswordUtil.hashPassword(newPassword));
    }

    private boolean updatePasswordHash(String username, String hashed) {
        String sql = "UPDATE admin SET password = ? WHERE username = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, hashed);
            ps.setString(2, username);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private Admin mapRow(ResultSet rs) throws Exception {
        Admin admin = new Admin();
        admin.setId(rs.getInt("id"));
        admin.setUsername(rs.getString("username"));
        admin.setPassword(rs.getString("password"));
        admin.setFullname(rs.getString("fullname"));
        return admin;
    }
}
