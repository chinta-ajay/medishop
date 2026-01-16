<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Your Cart | Medishop</title>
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
            min-height: 100vh;
        }

        /* Header */
        .header {
            background-color: #007bff; /* Medishop Blue */
            color: white;
            padding: 1.5rem;
            text-align: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .header h1 {
            font-size: 1.8rem;
            margin: 0;
        }

        /* Container */
        .container {
            max-width: 900px;
            margin: 2rem auto;
            padding: 0 1rem;
        }

        /* Card Wrapper for Content */
        .cart-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border-top: 5px solid #007bff;
        }

        /* Empty State */
        .empty-cart {
            text-align: center;
            padding: 3rem;
            color: #666;
        }
        
        .empty-cart p {
            font-size: 1.2rem;
            margin-bottom: 1.5rem;
        }

        /* Table Styles */
        .table-responsive {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 600px; /* Prevents squashing on mobile */
            margin-bottom: 1.5rem;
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
        
        /* Align numbers right */
        th:nth-child(2), td:nth-child(2),
        th:nth-child(3), td:nth-child(3),
        th:nth-child(4), td:nth-child(4) {
            text-align: right;
        }
        
        /* Center the action column */
        th:last-child, td:last-child {
            text-align: center;
        }

        /* Buttons */
        .remove-btn {
            background-color: #dc3545; /* Bootstrap Red */
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 0.85rem;
            transition: background 0.2s;
        }

        .remove-btn:hover {
            background-color: #c82333;
        }

        .checkout-btn {
            background-color: #28a745; /* Success Green */
            color: white;
            padding: 12px 25px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            font-size: 1.1rem;
            font-weight: bold;
            transition: background 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .checkout-btn:hover {
            background-color: #218838;
        }

        .shop-btn {
            background-color: #6c757d; /* Gray */
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            transition: background 0.3s;
            display: inline-block;
        }

        .shop-btn:hover {
            background-color: #5a6268;
        }

        /* Footer Section (Total + Actions) */
        .cart-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 2px solid #f0f0f0;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .total-price {
            font-size: 1.4rem;
            color: #333;
        }
        
        .total-price span {
            color: #28a745;
            font-weight: bold;
        }
        
        .actions {
            display: flex;
            gap: 1rem;
        }

        /* Mobile Adjustments */
        @media (max-width: 600px) {
            .cart-footer {
                flex-direction: column;
                text-align: center;
            }
            .actions {
                width: 100%;
                flex-direction: column;
            }
            .checkout-btn, .shop-btn {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>

<body>

<div class="header">
    <h1>🛒 My Shopping Cart</h1>
</div>

<div class="container">
    <div class="cart-card">

        <c:if test="${empty cartItems}">
            <div class="empty-cart">
                <p>Your cart is currently empty.</p>
                <a href="${pageContext.request.contextPath}/user/dashboard" class="checkout-btn">
                    Browse Medicines
                </a>
            </div>
        </c:if>

        <c:if test="${not empty cartItems}">
            <div class="table-responsive">
                <table>
                    <thead>
                        <tr>
                            <th>Medicine</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Total</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${cartItems}">
                            <tr>
                                <td>
                                    <strong>${item.medicine.medicineName}</strong>
                                </td>
                                <td>₹ ${item.medicine.price}</td>
                                <td>${item.quantity}</td>
                                <td>₹ ${item.medicine.price * item.quantity}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/user/cart/remove/${item.cartItemId}">
                                        <button class="remove-btn">Remove</button>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="cart-footer">
                <div class="total-price">
                    Total: <span>₹ ${cartTotal}</span>
                </div>
                
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/user/dashboard" class="shop-btn">
                        Continue Shopping
                    </a>
                    
                    <form action="${pageContext.request.contextPath}/user/checkout" method="post" style="margin:0;">
                        <button type="submit" class="checkout-btn">
                            Proceed to Checkout &rarr;
                        </button>
                    </form>
                </div>
            </div>
        </c:if>
        
    </div>
</div>

</body>
</html>