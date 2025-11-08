<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Doctors List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background: linear-gradient(135deg, #00c6ff, #0072ff); font-family: 'Poppins', sans-serif; color:white;">
<div class="container mt-5">
    <h2 class="text-center fw-bold mb-4">👨‍⚕️ List of Doctors</h2>

    <table class="table table-bordered table-striped bg-white text-dark">
        <thead class="table-dark">
        <tr>
            <th>Name</th>
            <th>Specialization</th>
            <th>Experience (Years)</th>
            <th>Contact</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<Map<String, String>> doctors = (List<Map<String, String>>) request.getAttribute("doctors");
            if (doctors != null && !doctors.isEmpty()) {
                for (Map<String, String> doc : doctors) {
        %>
        <tr>
            <td><%= doc.get("name") %></td>
            <td><%= doc.get("specialization") %></td>
            <td><%= doc.get("experience") %></td>
            <td><%= doc.get("contact") %></td>
        </tr>
        <%      }
        } else {
        %>
        <tr>
            <td colspan="4" class="text-center">No Doctors Found</td>
        </tr>
        <% } %>
        </tbody>
    </table>

    <div class="text-center">
        <a href="add_doctor.jsp" class="btn btn-info">➕ Add Doctor</a>
        <a href="index.jsp" class="btn btn-light">🏠 Back to Home</a>
    </div>
</div>
</body>
</html>
