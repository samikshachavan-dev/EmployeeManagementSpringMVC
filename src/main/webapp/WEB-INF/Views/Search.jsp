<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.employee.pojo.EmployeePOJO" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Management | Search Directory</title>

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

        .search-container { margin-top: 60px; margin-bottom: 50px; }

        .glass-card {
            background: var(--glass-bg);
            border: none;
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
            padding: 2.5rem;
        }

        /* Search Bar Enhancement */
        .search-input-group {
            position: relative;
            margin-bottom: 2rem;
        }

        .search-input-group i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            z-index: 10;
        }

        .form-control-search {
            border-radius: 15px;
            padding: 15px 15px 15px 50px;
            border: 2px solid #e2e8f0;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }

        .form-control-search:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
        }

        /* Result Card styling */
        .result-item {
            border-left: 5px solid var(--primary-blue);
            background: #f8fafc;
            border-radius: 12px;
            padding: 20px;
            margin-top: 20px;
        }

        .data-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            font-weight: 700;
            color: #64748b;
            margin-bottom: 2px;
        }

        .data-value {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 12px;
        }

        .salary-badge {
            background: #dcfce7;
            color: #166534;
            padding: 5px 12px;
            border-radius: 8px;
            font-weight: 700;
        }

        .btn-search-action {
            background: var(--primary-blue);
            color: white;
            border-radius: 12px;
            padding: 12px 25px;
            font-weight: 600;
            border: none;
            transition: 0.3s;
        }

        .btn-search-action:hover {
            background: #1e40af;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<jsp:include page="Navbar.jsp" />

<div class="container search-container">
    <div class="row justify-content-center">
        <div class="col-lg-7 col-md-10">
            
            <div class="card glass-card">
                <div class="text-center mb-4">
                    <h2 class="fw-bold text-dark"><i class="bi bi-search me-2"></i>Find Employee</h2>
                    <p class="text-muted">Enter the unique ID to retrieve record details</p>
                </div>

                <% String contextPath = request.getContextPath(); %>
                
                <form action="<%= contextPath %>/search" method="post">
                    <div class="d-flex gap-2">
                        <div class="search-input-group flex-grow-1">
                            <i class="bi bi-hash"></i>
                            <input type="number" name="id" class="form-control form-control-search" placeholder="Employee ID (e.g. 101)" required>
                        </div>
                        <div style="height: 58px;">
                            <button type="submit" class="btn btn-search-action h-100">
                                Search
                            </button>
                        </div>
                    </div>
                </form>

                <% 
                    EmployeePOJO emp = (EmployeePOJO) request.getAttribute("emp"); 
                    String msg = (String) request.getAttribute("msg");
                %>

                <% if(msg != null) { %>
                    <div class="alert alert-danger border-0 rounded-4 d-flex align-items-center" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>
                        <div><%= msg %></div>
                    </div>
                <% } %>

                <% if(emp != null) { %>
                    <div class="result-item shadow-sm">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="data-label">Full Name</div>
                                <div class="data-value fs-5"><%= emp.getName() %></div>
                                
                                <div class="data-label">Designation</div>
                                <div class="data-value"><%= emp.getDesignation() %></div>
                            </div>
                            <div class="col-md-6">
                                <div class="data-label">Email Address</div>
                                <div class="data-value text-primary"><%= emp.getEmail() %></div>
                                
                                <div class="data-label">Contact Number</div>
                                <div class="data-value"><%= emp.getContact() %></div>
                            </div>
                            <hr class="my-2 opacity-10">
                            <div class="col-12 d-flex justify-content-between align-items-center mt-2">
                                <div>
                                    <span class="data-label d-block">Employee ID: <b>#<%= emp.getId() %></b></span>
                                </div>
                                <div>
                                    <span class="data-label me-2">Monthly Salary</span>
                                    <span class="salary-badge">$<%= emp.getSalary() %></span>
                                </div>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>

            <div class="text-center mt-4">
                <a href="<%= contextPath %>/home" class="text-decoration-none text-muted fw-bold">
                    <i class="bi bi-house-door"></i> Back to Dashboard
                </a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>