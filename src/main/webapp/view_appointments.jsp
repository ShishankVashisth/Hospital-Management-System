<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Appointments</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background: linear-gradient(135deg, #00c6ff, #0072ff); font-family: 'Poppins', sans-serif; color:white;">
<div class="container mt-5">
    <h2 class="text-center fw-bold mb-4">📅 Appointments</h2>

    <table class="table table-bordered table-striped bg-white text-dark">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Doctor</th>
            <th>Patient</th>
            <th>Date</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<Map<String, String>> appointments = (List<Map<String, String>>) request.getAttribute("appointments");
            if (appointments != null && !appointments.isEmpty()) {
                for (Map<String, String> a : appointments) {
        %>
        <tr>
            <td><%= a.get("appointment_id") %></td>
            <td><%= a.get("doctor_name") %></td>
            <td><%= a.get("patient_name") %></td>
            <td><%= a.get("appointment_date") %></td>
        </tr>
        <%      }
        } else {
        %>
        <tr><td colspan="4" class="text-center">No Appointments Found</td></tr>
        <% } %>
        </tbody>
    </table>

    <div class="text-center">
        <a href="appointment.jsp" class="btn btn-success">➕ Book New Appointment</a>
        <a href="index.jsp" class="btn btn-light">🏠 Back to Home</a>
    </div>
</div>
</body>
</html>
