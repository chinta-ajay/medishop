<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout | Medishop</title>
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
            max-width: 800px;
            margin: 0 auto;
            padding: 2.5rem;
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

        /* Table Styling */
        .table-wrapper {
            overflow-x: auto;
            margin-bottom: 2rem;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 500px; /* Ensures table doesn't squash on mobile */
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background-color: #f8f9fa;
            color: #555;
            font-weight: 700;
        }

        /* Align numeric columns to the right for better readability */
        th:nth-child(2), td:nth-child(2),
        th:nth-child(3), td:nth-child(3),
        th:nth-child(4), td:nth-child(4) {
            text-align: right;
        }

        /* Total Section */
        .total-section {
            background-color: #f8f9fa;
            padding: 1.5rem;
            border-radius: 8px;
            text-align: right;
            margin-bottom: 2rem;
        }

        .total-section h3 {
            color: #333;
            font-size: 1.4rem;
            margin: 0;
        }

        .total-amount {
            color: #28a745; /* Green for money */
            font-weight: bold;
        }

        /* Button Styling */
        button {
            width: 100%;
            background-color: #28a745; /* Success Green */
            color: white;
            border: none;
            padding: 15px;
            font-size: 1.1rem;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            box-shadow: 0 4px 6px rgba(40, 167, 69, 0.2);
        }

        button:hover {
            background-color: #218838;
        }

        /* Link Styling */
        .nav-link {
            display: block;
            text-align: center;
            margin-top: 1.5rem;
            color: #007bff;
            text-decoration: none;
            font-weight: 600;
        }

        .nav-link:hover {
            text-decoration: underline;
        }

    </style>
</head>
<body>

<div class="container">
    <h2>Order Summary</h2>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>Medicine</th>
                    <th>Price</th>
                    <th>Qty</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${cartItems}">
                    <tr>
                        <td>${item.medicine.medicineName}</td>
                        <td>₹ ${item.medicine.price}</td>
                        <td>${item.quantity}</td>
                        <td>₹ ${item.medicine.price * item.quantity}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="total-section">
        <h3>Total Payable: <span class="total-amount">₹ ${totalAmount}</span></h3>
    </div>

    <form action="${pageContext.request.contextPath}/user/place-order" method="post">
        <button type="submit">Confirm & Place Order</button>
    </form>

    <a href="${pageContext.request.contextPath}/user/orders" class="nav-link">
        View Past Orders
    </a>
</div>

</body>
</html>