package com.example.telecom;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DB {
    private DB() {}
    public static Connection getConnection() throws SQLException {
        String url = System.getenv().getOrDefault("DB_URL", "jdbc:mysql://localhost:3306/telecom_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC");
        String user = System.getenv().getOrDefault("DB_USER", "telecom_user");
        String pass = System.getenv().getOrDefault("DB_PASSWORD", "telecom_pass");
        return DriverManager.getConnection(url, user, pass);
    }
}
