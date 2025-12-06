<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Manager - Enroll New Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(135deg, #f0f2f5 0%, #e0e4eb 100%);
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar {
            background: rgba(30, 144, 255, 0.95); /* Dodger Blue */
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }
        .navbar-brand, .nav-link {
            color: #ffffff !important;
            font-weight: 500;
        }
        .hero-section {
            background: url('https://source.unsplash.com/featured/?university,education') no-repeat center center;
            background-size: cover;
            color: #ffffff;
            padding: 100px 0;
            text-align: center;
            position: relative;
        }
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 128, 0.7); /* Navy overlay */
            z-index: 1;
        }
        .hero-section .container {
            position: relative;
            z-index: 2;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.5);
        }
        .form-card {
            background: #ffffff;
            border: 1px solid #dee2e6;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            padding: 30px;
            animation: fadeIn 1s ease-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .btn-custom {
            background-color: #1e90ff; /* Dodger Blue */
            border-color: #1e90ff;
            color: #ffffff;
            transition: background-color 0.3s ease, transform 0.3s ease;
        }
        .btn-custom:hover {
            background-color: #0056b3; /* Darker blue */
            border-color: #0056b3;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(30, 144, 255, 0.4);
        }
        .footer {
            background-color: #343a40; /* Dark Grey */
            color: #ffffff;
            text-align: center;
            padding: 20px 0;
            margin-top: auto;
        }
        .form-control, .form-select {
            border-radius: 8px;
        }
        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border-color: #c3e6cb;
            font-weight: 500;
        }
        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
            border-color: #f5c6cb;
            font-weight: 500;
        }
        .text-primary-custom {
            color: #1e90ff !important;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#"><i class="fas fa-user-graduate"></i> Student Manager</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-home"></i> Home</a></li>
                    <li class="nav-item"><a class="nav-link active" href="#"><i class="fas fa-user-plus"></i> Enroll Student</a></li>
                    <li class="nav-item"><a class="nav-link" href="viewStudents.jsp"><i class="fas fa-list"></i> View Students</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="hero-section">
        <div class="container">
            <h1 class="display-4 fw-bold"><i class="fas fa-pencil-alt"></i> New Student Enrollment</h1>
            <p class="lead">Enter the details of the student to register them in the system.</p>
        </div>
    </section>

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-7">
                <div class="form-card">
                    <h2 class="text-center mb-4 text-primary-custom"><i class="fas fa-id-card"></i> Student Information</h2>
                    <form action="AddStudentServlet" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="name" class="form-label"><i class="fas fa-user"></i> Full Name</label>
                                <input type="text" class="form-control" id="name" name="name" placeholder="John Doe" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="rollNumber" class="form-label"><i class="fas fa-hashtag"></i> Roll Number</label>
                                <input type="text" class="form-control" id="rollNumber" name="rollNumber" placeholder="S1001" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label for="course" class="form-label"><i class="fas fa-book"></i> Course</label>
                            <input type="text" class="form-control" id="course" name="course" placeholder="e.g., Computer Science" required>
                        </div>
                        <div class="mb-3">
                            <label for="email" class="form-label"><i class="fas fa-envelope"></i> Email Address</label>
                            <input type="email" class="form-control" id="email" name="email" placeholder="john.doe@university.edu">
                        </div>
                        <div class="mb-3">
                            <label for="address" class="form-label"><i class="fas fa-map-marker-alt"></i> Address</label>
                            <textarea class="form-control" id="address" name="address" rows="3" placeholder="Street, City, Postal Code"></textarea>
                        </div>
                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-custom btn-lg px-5"><i class="fas fa-paper-plane"></i> Enroll Student</button>
                        </div>
                    </form>
                    
                    <% 
                        // Scriptlet to check for insertion status from the Servlet
                        String status = (String) request.getAttribute("status");
                        if ("success".equals(status)) { 
                    %>
                         <div class="alert alert-success mt-3">
                             <i class="fas fa-check-circle"></i> **Success!** Student enrolled successfully!
                         </div>
                    <% } else if ("failed".equals(status)) { %>
                         <div class="alert alert-danger mt-3">
                             <i class="fas fa-exclamation-triangle"></i> **Error!** Failed to enroll student. Check server logs for details.
                         </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 Student Manager <i class="fas fa-graduation-cap"></i> All rights reserved</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>