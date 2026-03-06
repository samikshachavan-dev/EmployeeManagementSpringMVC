<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HRM PRO | Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: #f0f2f5;
            background-image: radial-gradient(#444cf7 0.5px, #f0f2f5 0.5px);
            background-size: 20px 20px;
            height: 100vh;
            display: flex;
            align-items: center;
        }
        .login-card {
            background: rgba(255, 255, 255, 0.95);
            border: none;
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
            padding: 3rem;
        }
        .form-control {
            border-radius: 12px;
            padding: 12px 15px;
            border: 2px solid #eef2f6;
            background: #f8fafc;
        }
        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
        }
        .btn-login {
            background: #2563eb;
            color: white;
            padding: 12px;
            border-radius: 12px;
            font-weight: 700;
            border: none;
            transition: 0.3s;
        }
        .btn-login:hover {
            background: #1e40af;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card login-card">
                <div class="text-center mb-4">
                    <div class="bg-primary text-white rounded-3 p-2 d-inline-block mb-3">
                        <i class="bi bi-shield-lock" style="font-size: 2rem;"></i>
                    </div>
                    <h2 class="fw-bold">Welcome Back</h2>
                    <p class="text-muted">Enter your credentials to access the portal</p>
                </div>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-bold">Username</label>
                        <input type="text" name="username" class="form-control" placeholder="admin@hrmpro.com" required>
                    </div>
                    <div class="mb-4">
                        <div class="d-flex justify-content-between">
                            <label class="form-label fw-bold">Password</label>
                            <a href="#" class="text-decoration-none small">Forgot?</a>
                        </div>
                        <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                    </div>
                    <button type="submit" class="btn btn-login w-100 mb-3">Login to Dashboard</button>
                    
                    <div class="text-center">
                        <span class="text-muted small">Don't have an account? </span>
                        <a href="${pageContext.request.contextPath}/signup" class="text-decoration-none small fw-bold">Create Account</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>