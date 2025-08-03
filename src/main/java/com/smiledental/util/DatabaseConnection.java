package com.smiledental.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;
import java.io.InputStream;

public class DatabaseConnection {
    private static final String CONFIG_FILE = "database.properties";
    private static String url;
    private static String username;
    private static String password;
    
    static {
        loadDatabaseConfig();
    }
    
    private static void loadDatabaseConfig() {
        try (InputStream input = DatabaseConnection.class.getClassLoader().getResourceAsStream(CONFIG_FILE)) {
            Properties prop = new Properties();
            if (input != null) {
                prop.load(input);
                url = prop.getProperty("db.url", "jdbc:mysql://localhost:3306/smile_dental?useSSL=false&serverTimezone=UTC");
                username = prop.getProperty("db.username", "root");
                password = prop.getProperty("db.password", "");
            } else {
                // Default configuration if properties file is not found
                url = "jdbc:mysql://localhost:3306/smile_dental?useSSL=false&serverTimezone=UTC";
                username = "root";
                password = "";
            }
        } catch (Exception e) {
            System.err.println("Error loading database configuration: " + e.getMessage());
            // Fallback to default configuration
            url = "jdbc:mysql://localhost:3306/smile_dental?useSSL=false&serverTimezone=UTC";
            username = "root";
            password = "";
        }
    }
    
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(url, username, password);
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found", e);
        }
    }
    
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException e) {
                System.err.println("Error closing database connection: " + e.getMessage());
            }
        }
    }
} 