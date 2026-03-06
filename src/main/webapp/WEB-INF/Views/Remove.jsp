<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.employee.pojo.EmployeePOJO" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HRM PRO | Remove Staff</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <style>
        :root {
            --glass-bg: rgba(255,255,255,0.95);
            --danger-red: #d63031;
        }

        body {
            background: #f0f2f5;
            background-image: radial-gradient(#d63031 0.2px, #f0f2f5 0.2px);
            background-size: 20px 20px;
            min-height: 100vh;
            font-family: 'Segoe UI', sans-serif;
        }

        .main-card {
            background: var(--glass-bg);
            border-radius: 24px;
            padding: 2.5rem;
            margin: 50px auto;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .input-id-box {
            border-radius: 12px;
            border: 2px solid #e2e8f0;
            padding: 12px 15px;
            font-weight: 600;
        }

        .table-container {
            border-radius: 15px;
            overflow: hidden;
            border: 1px solid #e2e8f0;
        }

        .id-badge {
            background: #f1f5f9;
            padding: 4px 8px;
            border-radius: 6px;
            font-weight: bold;
            font-family: monospace;
        }

        .salary-text {
            color: #166534;
            font-weight: 600;
        }

        .btn-remove {
            background-color: var(--danger-red);
            color: white;
            border-radius: 10px;
            font-weight: 600;
            padding: 10px 25px;
            border: none;
        }
    </style>
</head>

<body>

<jsp:include page="Navbar.jsp" />

<%
    List<EmployeePOJO> employees =
        (List<EmployeePOJO>) request.getAttribute("employees");

    String msg = (String) request.getAttribute("msg");
    String ctx = request.getContextPath();
%>

<div class="container">
    <div class="card main-card col-lg-10 mx-auto">

        <div class="row align-items-center mb-4">
            <div class="col-md-7">
                <h2 class="fw-bold">Remove Employee</h2>
                <p class="text-muted">Enter employee ID to permanently delete record.</p>
            </div>

            <div class="col-md-5">
                <form action="<%= ctx %>/remove" method="post">
                    <div class="input-group">
                        <input type="number" name="id" class="form-control input-id-box" placeholder="Employee ID" required>
                        <button class="btn btn-remove"
                                onclick="return confirm('Are you sure you want to delete this employee?')">
                            <i class="bi bi-trash3"></i> Remove
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <% if (msg != null) { %>
            <div class="alert <%= msg.toLowerCase().contains("success") ? "alert-success" : "alert-danger" %>">
                <%= msg %>
            </div>
        <% } %>

        <div class="table-container bg-white mt-4">
            <table class="table mb-0">
                <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Designation</th>
                        <th>Email</th>
                        <th>Salary</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    if (employees != null && !employees.isEmpty()) {
                        for (EmployeePOJO emp : employees) {
                %>
                    <tr>
                        <td><span class="id-badge">#<%= emp.getId() %></span></td>
                        <td class="fw-bold"><%= emp.getName() %></td>
                        <td><%= emp.getDesignation() %></td>
                        <td><%= emp.getEmail() %></td>
                        <td class="salary-text">$<%= emp.getSalary() %></td>
                        <td class="text-center">
                            <form action="<%= ctx %>/remove" method="post">
                                <input type="hidden" name="id" value="<%= emp.getId() %>">
                                <button class="btn btn-sm text-danger"
                                        onclick="return confirm('Delete <%= emp.getName() %>?')">
                                    <i class="bi bi-x-circle-fill"></i>
                                </button>
                            </form>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="6" class="text-center text-muted py-4">
                            No employees found.
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>

        <div class="mt-4">
            <a href="<%= ctx %>/home" class="text-muted fw-bold text-decoration-none">
                ← Back to Dashboard
            </a>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
