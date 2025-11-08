<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Patient</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background: linear-gradient(135deg, #00c6ff, #0072ff); font-family: 'Poppins', sans-serif; color:white;">
<div class="container mt-5">
    <h2 class="text-center fw-bold mb-4">🧑‍🤝‍🧑 Add New Patient</h2>

    <form action="addPatient" method="post" class="card p-4 mx-auto" style="max-width: 600px; border-radius: 15px;">
        <div class="mb-3">
            <label class="form-label text-dark">Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label text-dark">Age</label>
            <input type="number" name="age" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label text-dark">Gender</label>
            <select name="gender" class="form-select" required>
                <option value="">Select</option>
                <option>Male</option>
                <option>Female</option>
                <option>Other</option>
            </select>
        </div>
        <div class="mb-3">
            <label class="form-label text-dark">Disease</label>
            <input type="text" name="disease" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-primary w-100">Add Patient</button>
        <a href="index.jsp" class="btn btn-light mt-3 w-100">🏠 Back to Home</a>
    </form>
</div>
</body>
</html>
