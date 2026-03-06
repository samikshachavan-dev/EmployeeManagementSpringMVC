<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HRM PRO | Join Us</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body { background: white; font-family: 'Segoe UI', sans-serif; height: 100vh; overflow: hidden; }
        .signup-side { padding: 4rem; overflow-y: auto; height: 100vh; }
        .visual-side {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            padding: 3rem;
        }
        .form-control {
            border-radius: 10px;
            padding: 10px 15px;
            background: #f9fafb;
            border: 1px solid #e5e7eb;
        }
        .btn-signup {
            background: #00b894;
            color: white;
            padding: 12px;
            border-radius: 10px;
            font-weight: 700;
            border: none;
            margin-top: 1rem;
        }
        .feature-item { display: flex; align-items: center; gap: 15px; margin-bottom: 20px; }
    </style>
</head>
<body>

<div class="container-fluid p-0">
    <div class="row g-0">
        <div class="col-lg-6 d-none d-lg-flex visual-side">
            <div>
                <h1 class="display-4 fw-bold mb-4">Streamline your <br>HR Operations.</h1>
                <div class="feature-item">
                    <i class="bi bi-check-circle-fill text-info fs-3"></i>
                    <p class="m-0 fs-5">Manage employee lifecycle from one place.</p>
                </div>
                <div class="feature-item">
                    <i class="bi bi-check-circle-fill text-info fs-3"></i>
                    <p class="m-0 fs-5">Secure data encryption & access control.</p>
                </div>
                <div class="feature-item">
                    <i class="bi bi-check-circle-fill text-info fs-3"></i>
                    <p class="m-0 fs-5">Real-time reporting and analytics.</p>
                </div>
            </div>
        </div>

        <div class="col-lg-6 col-12 signup-side">
            <div class="mx-auto" style="max-width: 450px;">
                <div class="mb-5">
                    <h2 class="fw-bold">Create Administrator Account</h2>
                    <p class="text-muted">Start managing your team efficiently today.</p>
                </div>

                <form action="${pageContext.request.contextPath}/signup" method="post">
                    <div class="row">
                    <div class="mb-3">
                        <label class="form-label small fw-bold">Username</label>
                        <input type="text" class="form-control" name="username" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-bold">Password</label>
                        <input type="password" class="form-control" name="password" required>
                    </div>
                    <div class="mb-4">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" required>
                            <label class="form-check-label small text-muted">
                                I agree to the <a href="#">Terms & Conditions</a>
                            </label>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-signup w-100">Register Account</button>
                    
                    <div class="text-center mt-4">
                        <span class="text-muted small">Already registered? </span>
                        <a href="login.jsp" class="text-decoration-none small fw-bold">Sign In</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>