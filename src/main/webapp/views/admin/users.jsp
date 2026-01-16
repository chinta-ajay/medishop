<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Users | Medishop Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        /* Base Reset */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f0f4f8;
            padding: 2rem 1rem;
            min-height: 100vh;
        }

        /* Card Container */
        .container {
            background: white;
            max-width: 1000px; /* Wider for user lists */
            margin: 0 auto;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            border-top: 5px solid #007bff;
        }

        h2 {
            color: #333;
            margin-bottom: 1.5rem;
            padding-bottom: 10px;
            border-bottom: 2px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* User Count Badge (Optional visual flair) */
        .count-badge {
            background-color: #e9ecef;
            color: #555;
            font-size: 0.9rem;
            padding: 5px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        /* Table Styling */
        .table-responsive {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 600px;
            margin-top: 10px;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background-color: #f8f9fa;
            color: #444;
            font-weight: 700;
            font-size: 0.9rem;
            text-transform: uppercase;
        }

        tr:hover {
            background-color: #fafafa;
        }

        /* Role Badges */
        .role-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 0.85rem;
            font-weight: 600;
            letter-spacing: 0.5px;
        }

        .role-admin {
            background-color: #cce5ff;
            color: #004085;
        }

        .role-customer {
            background-color: #d4edda;
            color: #155724;
        }
        
        /* Empty State */
        .no-data {
            text-align: center;
            padding: 2rem;
            color: #666;
            font-style: italic;
        }

        /* Back Link */
        .back-link {
            display: inline-block;
            margin-top: 2rem;
            color: #007bff;
            text-decoration: none;
            font-weight: 600;
        }

        .back-link:hover {
            text-decoration: underline;
        }

    </style>
</head>
<body>

<div class="container">

    <h2>
        All Registered Users
        <c:if test="${not empty users}">
            <span class="count-badge">Total: ${users.size()}</span>
        </c:if>
    </h2>

    <div class="table-responsive">
        <c:choose>
            <c:when test="${not empty users}">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Full Name</th>
                            <th>Email Address</th>
                            <th>Role</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="u" items="${users}">
                            <tr>
                                <td>#${u.userId}</td>
                                <td>
                                    <strong>${u.name}</strong>
                                </td>
                                <td>${u.email}</td>
                                <td>
                                    <span class="role-badge ${u.role == 'ADMIN' ? 'role-admin' : 'role-customer'}">
                                        ${u.role}
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    No users found in the database.
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <a href="${pageContext.request.contextPath}/admin/dashboard" class="back-link">
        &larr; Back to Admin Dashboard
    </a>

</div>

</body>
</html>