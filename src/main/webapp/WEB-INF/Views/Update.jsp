<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.employee.pojo.EmployeePOJO" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>HRM PRO | Update Employee</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <style>
        body {
            background: #f0f2f5;
            background-image: radial-gradient(#0984e3 0.2px, #f0f2f5 0.2px);
            background-size: 20px 20px;
            font-family: 'Segoe UI', sans-serif;
        }

        .main-card {
            background: rgba(255,255,255,0.95);
            border-radius: 24px;
            padding: 2.5rem;
            margin-top: 50px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .input-id-box {
            border-radius: 12px;
            padding: 12px;
            font-weight: 600;
        }

        .btn-edit {
            background: #0984e3;
            color: #fff;
            border-radius: 10px;
            font-weight: 600;
        }

        .btn-edit:hover {
            background: #0652dd;
        }

        .table-container {
            border-radius: 15px;
            overflow: hidden;
        }
    </style>
</head>
<body>

<jsp:include page="Navbar.jsp" />

<%
    List<EmployeePOJO> employees =
        (List<EmployeePOJO>) request.getAttribute("employees");
%>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-xl-10">

            <div class="card main-card">

                <div class="row mb-4 align-items-center">
                    <div class="col-md-7">
                        <h2 class="fw-bold">Update Employee</h2>
                        <p class="text-muted">Enter Employee ID to edit details</p>
                    </div>

                    <div class="col-md-5">
                        <form action="<%=request.getContextPath()%>/update" method="get">
                            <div class="input-group">
                                <input type="number" name="id" class="form-control input-id-box" placeholder="Employee ID" required>
                                <button class="btn btn-edit" type="submit">
                                    <i class="bi bi-pencil-square"></i> Edit
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="table-container bg-white">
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
                                <td>#<%= emp.getId() %></td>
                                <td><%= emp.getName() %></td>
                                <td><%= emp.getDesignation() %></td>
                                <td><%= emp.getEmail() %></td>
                                <td>₹<%= emp.getSalary() %></td>
                                <td class="text-center">
                                    <a href="editEmployee.jsp?id=<%=emp.getId()%>" class="btn btn-sm btn-edit">
                                        <i class="bi bi-pencil"></i>
                                    </a>
                                </td>
                            </tr>
                        <%
                                }
                            } else {
                        %>
                            <tr>
                                <td colspan="6" class="text-center text-muted py-4">
                                    No employee records found.
                                </td>
                            </tr>
                        <%
                            }
                        %>

                        </tbody>
                    </table>
                </div>

            </div>
        </div>
    </div>
</div>

</body>
</html>
