<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Register | Medishop</title>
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
            color: #333;
            /* Flex centering for the page */
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px; /* Padding to prevent edges touching on mobile */
        }

        /* Card Container */
        .container {
            background: white;
            padding: 2.5rem;
            width: 100%;
            max-width: 500px; /* Slightly wider than login for better field spacing */
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            border-top: 5px solid #007bff; /* Medishop Blue */
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 1.5rem;
            font-size: 1.8rem;
        }

        /* Form Layout */
        form {
            display: flex;
            flex-direction: column;
            gap: 1rem; /* consistent spacing between fields */
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        label {
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: #555;
            font-size: 0.9rem;
        }

        input, select, textarea {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
            width: 100%;
            transition: border-color 0.3s;
            background-color: #fff;
        }

        /* Focus State */
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.1);
        }

        textarea {
            resize: vertical; /* Allows user to resize height only */
            min-height: 80px;
        }

        /* Submit Button */
        button {
            margin-top: 1rem;
            padding: 12px;
            background-color: #007bff; /* Medishop Blue */
            color: white;
            border: none;
            font-size: 1rem;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #0056b3;
        }

        /* Footer Link */
        .link {
            text-align: center;
            margin-top: 1.5rem;
            font-size: 0.9rem;
            color: #666;
        }

        .link a {
            color: #007bff;
            text-decoration: none;
            font-weight: 600;
        }

        .link a:hover {
            text-decoration: underline;
        }

        /* Responsive adjustments */
        @media (max-width: 480px) {
            .container {
                padding: 1.5rem;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Create Account</h2>

    <form action="${pageContext.request.contextPath}/register" method="post">

        <div class="form-group">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" placeholder="John Doe" required>
        </div>

        <div class="form-group">
            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" placeholder="john@example.com" required>
        </div>

        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Create a strong password" required>
        </div>

        <div class="form-group">
            <label for="role">Register As</label>
            <select id="role" name="role" required>
                <option value="">-- Select Role --</option>
                <option value="CUSTOMER">Customer</option>
                <option value="ADMIN">Admin</option>
            </select>
        </div>

        <div class="form-group">
            <label for="phone">Phone Number</label>
            <input type="tel" id="phone" name="phone" placeholder="9876543210" required>
        </div>

        <div class="form-group">
            <label for="address">Shipping Address</label>
            <textarea id="address" name="address" rows="3" placeholder="Enter full address" required></textarea>
        </div>

        <button type="submit">Register Now</button>
    </form>

    <div class="link">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">Login</a>
    </div>
</div>

</body>
</html>