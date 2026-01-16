<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Orders | Medishop Admin</title>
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

        /* Container */
        .container {
            background: white;
            max-width: 1000px;
            margin: 0 auto;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            border-top: 5px solid #007bff;
        }

        h2 {
            color: #333;
            margin-bottom: 1.5rem;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* Table Styling */
        .table-responsive {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 700px;
            margin-top: 10px;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
            vertical-align: middle;
        }

        th {
            background-color: #f8f9fa;
            color: #444;
            font-weight: 700;
            text-transform: uppercase;
            font-size: 0.85rem;
        }

        tr:hover {
            background-color: #fafafa;
        }

        /* Status Badges */
        .status-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .status-paid {
            background-color: #d1ecf1;
            color: #0c5460;
        }

        .status-delivered {
            background-color: #d4edda;
            color: #155724;
        }

        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        
        .status-cod {
            background-color: #e2e3e5;
            color: #383d41;
        }

        /* Action Button */
        .btn-deliver {
            display: inline-block;
            background-color: #28a745; /* Green */
            color: white;
            text-decoration: none;
            padding: 8px 12px;
            border-radius: 4px;
            font-size: 0.85rem;
            font-weight: 600;
            transition: background 0.3s;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .btn-deliver:hover {
            background-color: #218838;
            transform: translateY(-1px);
        }
        
        .no-action {
            color: #999;
            font-size: 0.9rem;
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
    <h2>Customer Orders</h2>

    <c:if test="${empty orders}">
        <p style="text-align: center; color: #666; padding: 2rem;">No orders found.</p>
    </c:if>

    <c:if test="${not empty orders}">
        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer Name</th>
                        <th>Current Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${orders}">
                        <tr>
                            <td>#${o.orderId}</td>
                            <td>
                                <strong>${o.user.name}</strong>
                            </td>
                            <td>
                                <span class="status-badge status-${o.status.toLowerCase()}">
                                    ${o.status}
                                </span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${o.status == 'PAID' || o.status == 'COD'}">
                                        <a href="deliver/${o.orderId}" class="btn-deliver">
                                            &#10003; Mark Delivered
                                        </a>
                                    </c:when>
                                    <c:when test="${o.status == 'DELIVERED'}">
                                        <span class="no-action">Completed</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="no-action">--</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>

    <a href="${pageContext.request.contextPath}/admin/dashboard" class="back-link">
        &larr; Back to Dashboard
    </a>

</div>

</body>
</html>