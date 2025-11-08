package com.hospital.hospitalmanagement;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/viewPatients")
public class ViewPatientsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("✅ ViewPatientsServlet triggered!"); // Debug log

        List<Map<String, String>> patients = new ArrayList<>();

        try (Connection con = DBconnection.getConnection()) {
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM patients");

            while (rs.next()) {
                Map<String, String> p = new HashMap<>();
                p.put("name", rs.getString("name"));
                p.put("age", rs.getString("age"));
                p.put("gender", rs.getString("gender"));
                p.put("disease", rs.getString("disease"));
                patients.add(p);
            }

            request.setAttribute("patients", patients);
            RequestDispatcher rd = request.getRequestDispatcher("view_patients.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("❌ Error: " + e.getMessage());
        }
    }
}
