<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment | Medishop</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        /* Card Container */
        .container {
            background: white;
            padding: 2.5rem;
            width: 100%;
            max-width: 450px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            border-top: 5px solid #007bff;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 1.5rem;
            font-size: 1.6rem;
        }

        /* Payment Option Cards (Radio Buttons) */
        .payment-option {
            display: flex;
            align-items: center;
            padding: 15px;
            margin-bottom: 1rem;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .payment-option:hover {
            border-color: #007bff;
            background-color: #f0f8ff;
        }

        /* The actual radio circle */
        input[type="radio"] {
            margin-right: 15px;
            transform: scale(1.2); /* Make the radio circle slightly larger */
            accent-color: #007bff; /* Turns the native radio blue */
            cursor: pointer;
        }

        .option-text {
            font-weight: 600;
            color: #444;
            font-size: 1rem;
        }

        /* Submit Button */
        button {
            width: 100%;
            background-color: #007bff;
            color: white;
            border: none;
            padding: 14px;
            font-size: 1.1rem;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 1rem;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #0056b3;
        }

        /* Order Summary Hint (Optional styling if you add text later) */
        .summary {
            text-align: center;
            margin-bottom: 1.5rem;
            color: #666;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Choose Payment Method</h2>
    
    <div class="summary">
        Payment for Order ID: #${order.orderId}
    </div>

    <form action="${pageContext.request.contextPath}/user/pay" method="post">

        <input type="hidden" name="orderId" value="${order.orderId}"/>

        <label class="payment-option">
            <input type="radio" name="paymentMethod" value="COD" required>
            <span class="option-text">Cash On Delivery (COD)</span>
        </label>

        <label class="payment-option">
            <input type="radio" name="paymentMethod" value="ONLINE">
            <span class="option-text">Online Payment</span>
        </label>

        <button type="submit">Pay Now</button>
    </form>

</div>

</body>
</html>