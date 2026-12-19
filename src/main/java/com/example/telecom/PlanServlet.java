package com.example.telecom;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/plans")
public class PlanServlet extends HttpServlet {
    public record Plan(int id, String name, int dataGb, int validity, double price, String description) {}
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Plan> plans = new ArrayList<>();
        try (Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement("SELECT * FROM plans ORDER BY price"); ResultSet rs=ps.executeQuery()) {
            while(rs.next()) plans.add(new Plan(rs.getInt("id"),rs.getString("name"),rs.getInt("data_gb"),rs.getInt("validity_days"),rs.getDouble("price"),rs.getString("description")));
        } catch(SQLException e){ throw new ServletException("Unable to load plans.",e); }
        req.setAttribute("plans",plans); req.getRequestDispatcher("/WEB-INF/plans.jsp").forward(req,resp);
    }
}
