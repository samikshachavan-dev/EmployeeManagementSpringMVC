<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Management | Add Employee</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <style>
        :root {
            --glass-bg: rgba(255, 255, 255, 0.95);
            --primary-blue: #2563eb;
        }

        body {
            background: #f0f2f5;
            background-image: radial-gradient(#444cf7 0.5px, #f0f2f5 0.5px);
            background-size: 20px 20px;
            font-family: 'Segoe UI', Roboto, sans-serif;
            min-height: 100vh;
        }

        .form-container {
            margin-top: 50px;
            margin-bottom: 50px;
        }

        .form-card {
            background: var(--glass-bg);
            border: none;
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
            padding: 2.5rem;
        }

        .form-title {
            font-weight: 800;
            color: #1f2937;
            letter-spacing: -1px;
        }

        /* Styling Labels and Inputs */
        .form-label {
            font-weight: 600;
            color: #4b5563;
            margin-left: 5px;
            font-size: 0.9rem;
        }

        .form-control {
            border-radius: 12px;
            padding: 12px 15px;
            border: 2px solid #e5e7eb;
            transition: all 0.3s ease;
            background-color: #f9fafb;
        }

        .form-control:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
            background-color: #ffffff;
        }

        /* Submit Button */
        .btn-submit {
            background-color: #00b894; /* Matches the 'Create' button color */
            color: white;
            padding: 14px;
            border-radius: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            border: none;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .btn-submit:hover {
            background-color: #00a383;
            transform: translateY(-3px);
            box-shadow: 0 8px 15px rgba(0,184,148,0.3);
            color: white;
        }

        .back-link {
            text-decoration: none;
            color: #6b7280;
            font-weight: 500;
            transition: color 0.2s;
        }

        .back-link:hover {
            color: var(--primary-blue);
        }
    </style>
</head>

<body>

<jsp:include page="Navbar.jsp" />

<div class="container form-container">
    <div class="row justify-content-center">
        <div class="col-lg-5 col-md-8">

            <div class="card form-card">
                <div class="mb-4">
                    <a href="<% request.getContextPath();%>/" class="back-link">
                        <i class="bi bi-arrow-left"></i> Back to Dashboard
                    </a>
                </div>

                <div class="text-center mb-4">
                    <div class="text-success mb-2">
                        <i class="bi bi-person-plus-fill" style="font-size: 2.5rem;"></i>
                    </div>
                    <h2 class="form-title">Add New Employee</h2>
                    <p class="text-muted">Enter details to register a new staff member</p>
                </div>

                <% String contextPath = request.getContextPath(); %>
                <form action="<%= contextPath %>/add" method="post">
                    
                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <input type="text" name="name" class="form-control" placeholder="e.g. John Doe" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="john@company.com" required>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Contact</label>
                            <input type="text" name="contact" class="form-control" placeholder="+1 234..." required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Salary</label>
                            <input type="number" name="salary" class="form-control" placeholder="0.00" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Designation</label>
                        <input type="text" name="designation" class="form-control" placeholder="e.g. Senior Developer" required>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-submit">
                            <i class="bi bi-check-circle-fill me-2"></i> Save Employee
                        </button>
                    </div>
                </form>

            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>