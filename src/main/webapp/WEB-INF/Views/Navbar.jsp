<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
    .custom-navbar {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(10px);
        box-shadow: 0 2px 15px rgba(0,0,0,0.05);
        padding: 0.8rem 0;
    }

    .nav-brand-text {
        font-weight: 800;
        letter-spacing: -0.5px;
        color: #2563eb !important;
    }

    .nav-link-custom {
        font-weight: 600;
        color: #4b5563 !important;
        margin: 0 10px;
        transition: color 0.2s;
    }

    .nav-link-custom:hover, .nav-link-custom.active {
        color: #2563eb !important;
    }

    /* Auth Buttons */
    .btn-login {
        font-weight: 600;
        color: #2563eb !important;
        border: 2px solid transparent;
        padding: 8px 20px;
        border-radius: 10px;
        transition: all 0.3s;
    }

    .btn-login:hover {
        background: rgba(37, 99, 235, 0.05);
        border-color: #2563eb;
    }

    .btn-signup {
        background-color: #2563eb;
        color: white !important;
        font-weight: 600;
        padding: 8px 24px;
        border-radius: 10px;
        box-shadow: 0 4px 6px rgba(37, 99, 235, 0.2);
        transition: all 0.3s;
        border: none;
        margin-left: 10px;
    }

    .btn-signup:hover {
        background-color: #1e40af;
        transform: translateY(-2px);
        box-shadow: 0 6px 12px rgba(37, 99, 235, 0.3);
    }
</style>

<nav class="navbar navbar-expand-lg sticky-top custom-navbar">
    <div class="container">
        <a class="navbar-brand nav-brand-text d-flex align-items-center" href="${pageContext.request.contextPath}/">
            <div class="bg-primary text-white rounded-3 p-1 me-2 d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;">
                <i class="bi bi-people-fill" style="font-size: 1.2rem;"></i>
            </div>
            HRM PRO
        </a>
        
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link nav-link-custom active" href="${pageContext.request.contextPath}/">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-custom" href="${pageContext.request.contextPath}/add">Manage</a>
                </li>
            </ul>

            <div class="d-flex align-items-center">
                <a href="${pageContext.request.contextPath}/login" class="nav-link btn-login">
                    Log in
                </a>
                <a href="${pageContext.request.contextPath}/signup" class="nav-link btn-signup">
                    Sign up
                </a>
            </div>
        </div>
    </div>
</nav>