package com.hospital.hospitalmanagement;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/viewDoctors")
public class ViewDoctorsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            // Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to DB
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/hospitaldb", // <-- change if your DB name differs
                    "root",
                    "Setu@123"
            );

            // Correct query
            String query = "SELECT * FROM doctors_detail";
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(query);

            out.println("<html><head>");
            out.println("<title>View Doctors</title>");
            out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
            out.println("</head><body class='bg-light'>");

            out.println("<div class='container mt-5'>");
            out.println("<h2 class='text-center mb-4'>👨‍⚕️ Doctors List</h2>");
            out.println("<table class='table table-bordered table-striped'>");
            out.println("<thead class='table-dark'><tr>");
            out.println("<th>ID</th><th>Name</th><th>Specialization</th><th>Experience</th><th>Contact</th>");
            out.println("</tr></thead><tbody>");

            boolean hasData = false;
            while (rs.next()) {
                hasData = true;
                out.println("<tr>");
                out.println("<td>" + rs.getInt("doctor_id") + "</td>");
                out.println("<td>" + rs.getString("name") + "</td>");
                out.println("<td>" + rs.getString("specialization") + "</td>");
                out.println("<td>" + rs.getInt("experience") + "</td>");
                out.println("<td>" + rs.getString("contact") + "</td>");
                out.println("</tr>");
            }

            if (!hasData) {
                out.println("<tr><td colspan='5' class='text-center text-muted'>No doctors found</td></tr>");
            }

            out.println("</tbody></table>");
            out.println("<div class='text-center mt-4'><a href='index.jsp' class='btn btn-primary'>🏠 Back to Home</a></div>");
            out.println("</div></body></html>");

            con.close();

        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
            e.printStackTrace(out);
        }
    }
}
