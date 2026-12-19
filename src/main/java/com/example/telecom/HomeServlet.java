package com.example.telecom;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("")
public class HomeServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try (Connection c = DB.getConnection(); Statement s = c.createStatement()) {
            for (String table : new String[]{"customers","plans","subscriptions"}) {
                try (ResultSet rs = s.executeQuery("SELECT COUNT(*) FROM " + table)) {
                    rs.next(); req.setAttribute(table + "Count", rs.getInt(1));
                }
            }
        } catch (SQLException e) { throw new ServletException("Database connection failed. See README.", e); }
        req.getRequestDispatcher("/WEB-INF/home.jsp").forward(req, resp);
    }
}
