<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background: linear-gradient(135deg, #00c6ff, #0072ff); font-family: 'Poppins', sans-serif; color:white;">

<div class="container text-center mt-5">
    <h1 class="fw-bold mb-5">🏥 Hospital Management Dashboard</h1>

    <div class="d-flex flex-wrap justify-content-center gap-4">
        <a href="add_doctor.jsp" class="btn btn-info btn-lg">➕ Add Doctor</a>
        <a href="viewDoctors" class="btn btn-primary btn-lg">👨‍⚕️ View Doctors</a>
        <a href="add_patient.jsp" class="btn btn-success btn-lg">➕ Add Patient</a>
        <a href="viewPatients" class="btn btn-warning btn-lg">🧑‍🤝‍🧑 View Patients</a>
        <a href="appointment.jsp" class="btn btn-danger btn-lg">📅 Appointments</a>
        <a href="viewAppointments" class="btn btn-secondary btn-lg">📖 View Appointments</a>
    </div>
</div>

</body>
</html>
