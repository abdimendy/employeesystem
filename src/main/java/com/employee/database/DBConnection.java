package com.employee.database;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * JDBC connection helper. Reads settings from db.properties on the classpath.
 */
public final class DBConnection {

    private static final Properties PROPS = new Properties();

    static {
        try (InputStream in = DBConnection.class.getClassLoader()
                .getResourceAsStream("db.properties")) {
            if (in != null) {
                PROPS.load(in);
            } else {
                PROPS.setProperty("db.url", "jdbc:mysql://localhost:3306/employee_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC");
                PROPS.setProperty("db.username", "root");
                PROPS.setProperty("db.password", "");
                PROPS.setProperty("db.driver", "com.mysql.cj.jdbc.Driver");
            }
            Class.forName(PROPS.getProperty("db.driver", "com.mysql.cj.jdbc.Driver"));
        } catch (IOException | ClassNotFoundException e) {
            throw new ExceptionInInitializerError("Failed to load database configuration: " + e.getMessage());
        }
    }

    private DBConnection() {
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
                getConfig("db.url", "DB_URL"),
                getConfig("db.username", "DB_USER"),
                getConfig("db.password", "DB_PASSWORD")
        );
    }

    private static String getConfig(String propKey, String envKey) {
        String env = System.getenv(envKey);
        if (env != null && !env.trim().isEmpty()) {
            return env.trim();
        }
        return PROPS.getProperty(propKey);
    }
}
