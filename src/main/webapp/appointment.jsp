<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hospital.hospitalmanagement.DBconnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background: linear-gradient(135deg, #00c6ff, #0072ff); font-family: 'Poppins', sans-serif; color:white;">
<div class="container mt-5">
    <h2 class="text-center fw-bold mb-4">📅 Book Appointment</h2>

    <form action="addAppointment" method="post" class="card p-4 mx-auto" style="max-width: 600px; border-radius: 15px;">
        <div class="mb-3">
            <label class="form-label text-dark">Select Doctor</label>
            <select name="doctor_id" class="form-select" required>
                <option value="">Select Doctor</option>
                <%
                    try (Connection con = DBconnection.getConnection()) {
                        Statement st = con.createStatement();
                        ResultSet rs = st.executeQuery("SELECT doctor_id, name FROM doctors_detail");
                        while (rs.next()) {
                %>
                <option value="<%= rs.getInt("doctor_id") %>"><%= rs.getString("name") %></option>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label text-dark">Select Patient</label>
            <select name="patient_id" class="form-select" required>
                <option value="">Select Patient</option>
                <%
                    try (Connection con = DBconnection.getConnection()) {
                        Statement st = con.createStatement();
                        ResultSet rs = st.executeQuery("SELECT patient_id, name FROM patients");
                        while (rs.next()) {
                %>
                <option value="<%= rs.getInt("patient_id") %>"><%= rs.getString("name") %></option>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label text-dark">Appointment Date</label>
            <input type="date" name="appointment_date" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-danger w-100">Book Appointment</button>
        <a href="index.jsp" class="btn btn-light mt-3 w-100">🏠 Back to Home</a>
    </form>
</div>
</body>
</html>
