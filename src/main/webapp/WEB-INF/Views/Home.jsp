<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Management | Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --glass-bg: rgba(255, 255, 255, 0.95);
        }

        body {
            background: #f0f2f5;
            background-image: radial-gradient(#444cf7 0.5px, #f0f2f5 0.5px);
            background-size: 20px 20px; /* Subtle dot pattern background */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
        }

        .dashboard-container {
            margin-top: 60px;
        }

        .dashboard-card {
            background: var(--glass-bg);
            border: none;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
            padding: 2.5rem;
            transition: transform 0.3s ease;
        }

        .dashboard-title {
            font-weight: 700;
            color: #2d3436;
            letter-spacing: -0.5px;
            margin-bottom: 2rem;
        }

        /* Enhanced Button Styling */
        .action-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            padding: 14px;
            font-weight: 600;
            border-radius: 12px;
            border: none;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            margin-bottom: 1rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-size: 0.9rem;
        }

        .action-btn i {
            font-size: 1.2rem;
        }

        .action-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.15);
            filter: brightness(1.1);
        }

        .action-btn:active {
            transform: translateY(0);
        }

        /* Specific Colors */
        .btn-create { background-color: #00b894; color: white; }
        .btn-update { background-color: #fdcb6e; color: #2d3436; }
        .btn-search { background-color: #0984e3; color: white; }
        .btn-delete { background-color: #d63031; color: white; }

        .footer-text {
            color: #636e72;
            font-size: 0.85rem;
            margin-top: 2rem;
        }
    </style>
</head>

<body>

<jsp:include page="Navbar.jsp" />

<div class="container dashboard-container">
    <div class="row justify-content-center">
        <div class="col-lg-5 col-md-8">

            <div class="card dashboard-card">
                <div class="text-center">
                    <div class="mb-3 text-primary">
                        <i class="bi bi-shield-lock-fill" style="font-size: 3rem;"></i>
                    </div>
                    <h2 class="dashboard-title">System Console</h2>
                </div>

                <% String contextPath = request.getContextPath(); %>

                <div class="d-grid">
                    <a href="<%= contextPath %>/add" class="btn btn-create action-btn">
                        <i class="bi bi-person-plus"></i> Add New Employee
                    </a>

                    <a href="<%= contextPath %>/update" class="btn btn-update action-btn">
                        <i class="bi bi-pencil-square"></i> Modify Records
                    </a>

                    <a href="<%= contextPath %>/search" class="btn btn-search action-btn">
                        <i class="bi bi-search"></i> Employee Directory
                    </a>

                    <a href="<%= contextPath %>/remove" class="btn btn-delete action-btn">
                        <i class="bi bi-person-x"></i> Remove Employee
                    </a>
                </div>

                <div class="text-center footer-text">
                    <p>&copy; 2026 Admin Portal • Version 2.0</p>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>