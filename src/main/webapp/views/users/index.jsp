<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Medishop | User Home</title>
    
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        /* Reset and Base Styles */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f4f8; /* Light gray-blue background */
            color: #333;
            line-height: 1.6;
        }

        /* Header Styles */
        .header {
            background-color: #007bff; /* Medical Blue */
            color: white;
            padding: 2rem 1rem;
            text-align: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .header h1 {
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }

        .header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        /* Container Layout */
        .container {
            max-width: 1000px;
            margin: 3rem auto;
            padding: 0 1rem;
            text-align: center;
        }

        .container h2 {
            color: #2c3e50;
            margin-bottom: 0.5rem;
        }

        .container > p {
            color: #666;
            margin-bottom: 2.5rem;
        }

        /* Card System */
        .cards {
            display: flex;
            justify-content: center;
            gap: 2rem;
            flex-wrap: wrap; /* Allows stacking on small screens */
        }

        .card {
            background: white;
            padding: 2.5rem;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            width: 300px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border-top: 5px solid transparent;
        }

        /* Specific border colors for visual distinction */
        .card:first-child { border-top-color: #007bff; } /* Login Blue */
        .card:last-child { border-top-color: #28a745; }  /* Register Green */

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 15px rgba(0,0,0,0.1);
        }

        .card h3 {
            margin-bottom: 1rem;
            font-size: 1.5rem;
            color: #333;
        }

        .card p {
            color: #666;
            margin-bottom: 1.5rem;
        }

        /* Button/Link Styles */
        .card a {
            display: inline-block;
            text-decoration: none;
            padding: 10px 25px;
            border-radius: 5px;
            font-weight: 600;
            transition: background-color 0.2s;
            width: 100%; /* Full width button */
        }

        /* Login Button Style */
        .card:nth-child(1) a {
            background-color: #007bff;
            color: white;
        }
        .card:nth-child(1) a:hover {
            background-color: #0056b3;
        }

        /* Register Button Style */
        .card:nth-child(2) a {
            background-color: #28a745; /* Success Green */
            color: white;
        }
        .card:nth-child(2) a:hover {
            background-color: #218838;
        }

    </style>
</head>

<body>

<div class="header">
    <h1>Medishop</h1>
    <p>Online Medical Shopping System</p>
</div>

<div class="container">

    <h2>Welcome User</h2>
    <p>Please login to your dashboard or create a new account to get started.</p>

    <div class="cards">

        <div class="card">
            <h3>Login</h3>
            <p>Already have an account?</p>
            <a href="${pageContext.request.contextPath}/login">
                Login Now
            </a>
        </div>

        <div class="card">
            <h3>Register</h3>
            <p>New to Medishop?</p>
            <a href="${pageContext.request.contextPath}/register">
                Create Account
            </a>
        </div>

    </div>

</div>

</body>
</html>