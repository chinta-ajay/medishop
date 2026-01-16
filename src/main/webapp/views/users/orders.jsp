<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders | Medishop</title>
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

        /* Main Container */
        .container {
            background: white;
            max-width: 900px; /* Wider for tables */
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
        }

        /* Empty State Styling */
        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            color: #666;
        }

        .empty-state p {
            font-size: 1.2rem;
            margin-bottom: 1rem;
        }

        .shop-btn {
            display: inline-block;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 5px;
            font-weight: 600;
            transition: background 0.3s;
        }

        .shop-btn:hover {
            background-color: #0056b3;
        }

        /* Table Styling */
        .table-responsive {
            overflow-x: auto; /* Allows horizontal scroll on mobile */
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            min-width: 600px; /* Ensures columns don't squish too much */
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
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
        }

        tr:hover {
            background-color: #fafafa; /* Highlight row on hover */
        }

        /* Status Badge Logic */
        .status {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            background-color: #e9ecef;
            color: #495057;
        }
        
        /* Back Link */
        .back-link {
            display: block;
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

    <h2>My Orders</h2>

    <c:if test="${empty orders}">
        <div class="empty-state">
            <p>You haven't placed any orders yet.</p>
            <a href="${pageContext.request.contextPath}/user/home" class="shop-btn">
                Start Shopping
            </a>
        </div>
    </c:if>

    <c:if test="${not empty orders}">
        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Total Amount</th>
                        <th>Current Status</th>
                        <th>Date</th> </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${orders}">
                        <tr>
                            <td>#${o.orderId}</td>
                            <td style="color: #28a745; font-weight: bold;">
                                ₹ ${o.totalAmount}
                            </td>
                            <td>
                                <span class="status">${o.status}</span>
                            </td>
                            <td>
                                --/--/----
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>

    <a href="${pageContext.request.contextPath}/user/dashboard" class="back-link">
        &larr; Back to Dashboard
    </a>

</div>

</body>
</html>