<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patients List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background: linear-gradient(135deg, #00c6ff, #0072ff); font-family: 'Poppins', sans-serif; color:white;">
<div class="container mt-5">
    <h2 class="text-center fw-bold mb-4">🧑‍🤝‍🧑 List of Patients</h2>

    <table class="table table-bordered table-striped bg-white text-dark">
        <thead class="table-dark">
        <tr>
            <th>Name</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Disease</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<Map<String, String>> patients = (List<Map<String, String>>) request.getAttribute("patients");
            if (patients != null && !patients.isEmpty()) {
                for (Map<String, String> p : patients) {
        %>
        <tr>
            <td><%= p.get("name") %></td>
            <td><%= p.get("age") %></td>
            <td><%= p.get("gender") %></td>
            <td><%= p.get("disease") %></td>
        </tr>
        <%      }
        } else {
        %>
        <tr>
            <td colspan="4" class="text-center">No Patients Found</td>
        </tr>
        <% } %>
        </tbody>
    </table>

    <div class="text-center">
        <a href="add_patient.jsp" class="btn btn-success">➕ Add Patient</a>
        <a href="index.jsp" class="btn btn-light">🏠 Back to Home</a>
    </div>
</div>
</body>
</html>
