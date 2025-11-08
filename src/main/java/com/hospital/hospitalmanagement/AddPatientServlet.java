package com.hospital.hospitalmanagement;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/addPatient")
public class AddPatientServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String age = request.getParameter("age");
        String gender = request.getParameter("gender");
        String disease = request.getParameter("disease");

        try (Connection con = DBconnection.getConnection()) {
            // ✅ Ensure you are using correct database table and column names
            String sql = "INSERT INTO patients (name, age, gender, disease) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setInt(2, Integer.parseInt(age));
            ps.setString(3, gender);
            ps.setString(4, disease);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                System.out.println("✅ Patient added successfully to database!");
            } else {
                System.out.println("⚠️ Failed to add patient!");
            }

            // ✅ Redirect to viewPatients page
            response.sendRedirect("viewPatients");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("❌ Error: " + e.getMessage());
        }
    }
}
