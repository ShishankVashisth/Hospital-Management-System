package com.hospital.hospitalmanagement;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/addAppointment")
public class AppointmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int doctorId = Integer.parseInt(request.getParameter("doctor_id"));
        int patientId = Integer.parseInt(request.getParameter("patient_id"));
        String date = request.getParameter("appointment_date");

        try (Connection con = DBconnection.getConnection()) {
            String query = "INSERT INTO appointments(doctor_id, patient_id, appointment_date) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, doctorId);
            ps.setInt(2, patientId);
            ps.setString(3, date);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("index.jsp");
    }
}
