package com.example.telecom;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/customers")
public class CustomerServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Customer> customers = new ArrayList<>();
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT id,first_name,last_name,phone,email,city,status FROM customers ORDER BY id DESC");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) customers.add(new Customer(rs.getInt("id"), rs.getString("first_name"), rs.getString("last_name"),
                    rs.getString("phone"), rs.getString("email"), rs.getString("city"), rs.getString("status")));
        } catch (SQLException e) { throw new ServletException("Unable to load customers. Check database configuration.", e); }
        req.setAttribute("customers", customers);
        req.getRequestDispatcher("/WEB-INF/customers.jsp").forward(req, resp);
    }

    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        try (Connection c = DB.getConnection()) {
            if ("delete".equals(action)) {
                try (PreparedStatement ps = c.prepareStatement("DELETE FROM customers WHERE id=?")) {
                    ps.setInt(1, Integer.parseInt(req.getParameter("id"))); ps.executeUpdate();
                }
            } else {
                String first = req.getParameter("firstName"), last = req.getParameter("lastName");
                String phone = req.getParameter("phone"), email = req.getParameter("email"), city = req.getParameter("city");
                if (first == null || first.isBlank() || last == null || last.isBlank() || phone == null || phone.isBlank())
                    throw new ServletException("First name, last name and phone are required.");
                try (PreparedStatement ps = c.prepareStatement(
                    "INSERT INTO customers(first_name,last_name,phone,email,city,status) VALUES(?,?,?,?,?,'ACTIVE')")) {
                    ps.setString(1, first.trim()); ps.setString(2, last.trim()); ps.setString(3, phone.trim());
                    ps.setString(4, email); ps.setString(5, city); ps.executeUpdate();
                }
            }
        } catch (SQLException | NumberFormatException e) { throw new ServletException("Unable to save customer.", e); }
        resp.sendRedirect(req.getContextPath() + "/customers");
    }
}
