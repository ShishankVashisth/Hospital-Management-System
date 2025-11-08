package com.hospital.hospitalmanagement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

@WebServlet("/testdb")
public class DBTestServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try (Connection conn = DBconnection.getConnection()) {
            if (conn != null) {
                out.println("<h2 style='color:green;'>✅ Database connection successful!</h2>");
            } else {
                out.println("<h2 style='color:red;'>❌ Failed to connect to database.</h2>");
            }
        } catch (Exception e) {
            out.println("<h2 style='color:red;'>❌ Error: " + e.getMessage() + "</h2>");
            e.printStackTrace(out);
        }
    }
}

