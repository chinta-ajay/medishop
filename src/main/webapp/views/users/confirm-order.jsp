<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Confirm Order | Medishop</title>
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

        /* Main Card */
        .container {
            background: white;
            padding: 2.5rem;
            width: 100%;
            max-width: 500px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            border-top: 5px solid #007bff;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 0.5rem;
        }

        p.subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 2rem;
            font-size: 0.95rem;
        }

        /* Payment Option Cards */
        .payment-group {
            display: flex;
            flex-direction: column;
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .payment-option {
            display: flex;
            align-items: center;
            padding: 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            position: relative;
        }

        /* Hover & Checked States */
        .payment-option:hover {
            border-color: #007bff;
            background-color: #f0f8ff;
        }

        /* When the radio inside is checked, style the parent label (requires JS or :has selector, 
           but simplified here for standard CSS support) */
        input[type="radio"]:checked + span {
            color: #007bff;
            font-weight: 700;
        }

        input[type="radio"] {
            margin-right: 15px;
            transform: scale(1.2);
            accent-color: #007bff;
            cursor: pointer;
        }

        span.label-text {
            font-size: 1rem;
            color: #444;
            font-weight: 500;
        }

        /* Submit Button */
        button {
            width: 100%;
            background-color: #28a745; /* Green for "Final Action" */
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
            transform: translateY(-1px);
        }

        /* Cancel Link */
        .cancel-link {
            display: block;
            text-align: center;
            margin-top: 1.5rem;
            color: #dc3545;
            text-decoration: none;
            font-size: 0.9rem;
        }
        
        .cancel-link:hover {
            text-decoration: underline;
        }

    </style>
</head>
<body>

<div class="container">
    <h2>Confirm Order</h2>
    <p class="subtitle">Please select a payment method to complete your purchase.</p>

    <form action="${pageContext.request.contextPath}/user/place-order" method="post">

        <div class="payment-group">
            <label class="payment-option">
                <input type="radio" name="paymentMethod" value="COD" required>
                <span class="label-text">Cash On Delivery (COD)</span>
            </label>

            <label class="payment-option">
                <input type="radio" name="paymentMethod" value="ONLINE" required>
                <span class="label-text">Online Payment</span>
            </label>
        </div>

        <button type="submit">Pay & Place Order</button>
    </form>

    <a href="${pageContext.request.contextPath}/user/cart" class="cancel-link">
        Cancel and return to Cart
    </a>
</div>

</body>
</html>