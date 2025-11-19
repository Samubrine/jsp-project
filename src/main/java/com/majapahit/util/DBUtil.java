package com.majapahit.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * Database utility class for managing PostgreSQL connections
 */
public class DBUtil {
    private static String DB_URL;
    private static String DB_USER;
    private static String DB_PASSWORD;
    
    static {
        loadDatabaseProperties();
    }
    
    /**
     * Load database configuration from properties file
     */
    private static void loadDatabaseProperties() {
        Properties props = new Properties();
        try (InputStream input = DBUtil.class.getClassLoader().getResourceAsStream("database.properties")) {
            if (input == null) {
                System.err.println("Unable to find database.properties");
                // Default values for local development
                DB_URL = "jdbc:postgresql://localhost:5432/majapahit_db";
                DB_USER = "postgres";
                DB_PASSWORD = "postgres";
                return;
            }
            props.load(input);
            DB_URL = props.getProperty("db.url");
            DB_USER = props.getProperty("db.username");
            DB_PASSWORD = props.getProperty("db.password");
            
            // Load PostgreSQL JDBC driver
            Class.forName("org.postgresql.Driver");
            
        } catch (IOException | ClassNotFoundException e) {
            e.printStackTrace();
            // Fallback to default values
            DB_URL = "jdbc:postgresql://localhost:5432/majapahit_db";
            DB_USER = "postgres";
            DB_PASSWORD = "postgres";
        }
    }
    
    /**
     * Get a database connection
     * @return Connection object
     * @throws SQLException if connection fails
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }
    
    /**
     * Close database connection
     * @param conn Connection to close
     */
    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    /**
     * Test database connection
     * @return true if connection successful, false otherwise
     */
    public static boolean testConnection() {
        try (Connection conn = getConnection()) {
            return conn != null && !conn.isClosed();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
