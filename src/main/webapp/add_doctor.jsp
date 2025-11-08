<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Doctor - Hospital Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #74ebd5, #ACB6E5);
            font-family: 'Poppins', sans-serif;
        }
        .container {
            margin-top: 80px;
            max-width: 600px;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2C3E50;
        }
        button {
            width: 100%;
            background-color: #2C3E50;
            color: white;
            border: none;
            padding: 10px;
            border-radius: 10px;
            font-size: 16px;
        }
        button:hover {
            background-color: #1ABC9C;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Add Doctor Details</h2>
    <form action="addDoctor" method="post">
        <div class="mb-3">
            <label class="form-label">Doctor Name</label>
            <input type="text" class="form-control" name="name" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Specialization</label>
            <input type="text" class="form-control" name="specialization" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Experience (Years)</label>
            <input type="number" class="form-control" name="experience" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Contact</label>
            <input type="text" class="form-control" name="contact" required>
        </div>

        <button type="submit">Add Doctor</button>
    </form>

    <div class="text-center mt-3">
        <a href="index.jsp">🏠 Back to Home</a>
    </div>
</div>

</body>
</html>
