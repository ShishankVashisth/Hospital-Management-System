package com.hospital.hospitalmanagement;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/viewAppointments")
public class ViewAppointmentsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, String>> appointments = new ArrayList<>();

        try (Connection con = DBconnection.getConnection()) {
            String query = "SELECT a.appointment_id, d.name AS doctor_name, " +
                    "p.name AS patient_name, a.appointment_date " +
                    "FROM appointments a " +
                    "JOIN doctors_detail d ON a.doctor_id = d.doctor_id " +
                    "JOIN patients p ON a.patient_id = p.patient_id";

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(query);

            while (rs.next()) {
                Map<String, String> appt = new HashMap<>();
                appt.put("appointment_id", rs.getString("appointment_id"));
                appt.put("doctor_name", rs.getString("doctor_name"));
                appt.put("patient_name", rs.getString("patient_name"));
                appt.put("appointment_date", rs.getString("appointment_date"));
                appointments.add(appt);
            }

            request.setAttribute("appointments", appointments);
            RequestDispatcher rd = request.getRequestDispatcher("view_appointments.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
