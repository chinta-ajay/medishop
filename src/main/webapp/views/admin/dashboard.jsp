<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | Medishop</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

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
            background-color: #343a40; /* Dark sidebar-style color for Admin */
            color: white;
            padding: 1.5rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .header h2 {
            font-size: 1.5rem;
            margin: 0;
        }

        .admin-badge {
            background-color: #007bff;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: bold;
            text-transform: uppercase;
        }

        /* Main Container */
        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1rem;
        }

        /* --- STATS SECTION --- */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 3rem;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            border-left: 5px solid transparent;
            display: flex;
            flex-direction: column;
            transition: transform 0.2s;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        /* Specific Colors for Stats */
        .stat-users { border-left-color: #17a2b8; }
        .stat-orders { border-left-color: #ffc107; }
        .stat-revenue { border-left-color: #28a745; }

        .stat-card h3 {
            color: #666;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .stat-card h1 {
            color: #333;
            font-size: 2.5rem;
            margin: 0;
        }

        /* --- MENU/CARDS SECTION --- */
        h3.section-title {
            color: #444;
            margin-bottom: 1.5rem;
            font-size: 1.2rem;
            border-bottom: 2px solid #ddd;
            padding-bottom: 10px;
        }

        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 20px;
            list-style: none; /* Remove bullet points */
        }

        .dashboard-cards li {
            height: 100%;
        }

        .dashboard-cards a {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            background: white;
            padding: 30px;
            border-radius: 10px;
            text-decoration: none;
            color: #555;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            height: 100%;
            border: 1px solid #eee;
        }

        /* Hover Effects */
        .dashboard-cards a:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        /* Icon Styling */
        .dashboard-cards i {
            font-size: 2.5rem;
            margin-bottom: 15px;
            transition: color 0.3s;
        }

        .dashboard-cards span {
            font-weight: 600;
            font-size: 1.1rem;
        }

        /* Individual Card Colors on Hover */
        /* Manage (Blue) */
        .card-manage:hover { border-bottom: 5px solid #007bff; }
        .card-manage:hover i { color: #007bff; }

        /* Add (Green) */
        .card-add:hover { border-bottom: 5px solid #28a745; }
        .card-add:hover i { color: #28a745; }

        /* Users (Purple) */
        .card-users:hover { border-bottom: 5px solid #6f42c1; }
        .card-users:hover i { color: #6f42c1; }

        /* Prescriptions (Teal) */
        .card-prescription:hover { border-bottom: 5px solid #20c997; }
        .card-prescription:hover i { color: #20c997; }

        /* Logout (Red) */
        .card-logout:hover { border-bottom: 5px solid #dc3545; }
        .card-logout:hover i { color: #dc3545; }

        /* Mobile Adjustments */
        @media (max-width: 600px) {
            .header {
                flex-direction: column;
                gap: 10px;
            }
            .stats-grid {
                grid-template-columns: 1fr; /* Stack stats on mobile */
            }
        }
    </style>
</head>

<body>

<div class="header">
    <h2>Medishop Admin</h2>
    <span class="admin-badge">Administrator</span>
</div>

<div class="container">

    <h3 class="section-title">Overview</h3>
    
    <div class="stats-grid">
        <div class="stat-card stat-users">
            <h3>Total Users</h3>
            <h1>${totalUsers}</h1>
        </div>

        <div class="stat-card stat-orders">
            <h3>Total Orders</h3>
            <h1>${totalOrders}</h1>
        </div>

        <div class="stat-card stat-revenue">
            <h3>Total Revenue</h3>
            <h1>₹ ${totalRevenue}</h1>
        </div>
    </div>

    <h3 class="section-title">Quick Actions</h3>

    <ul class="dashboard-cards">
        
        <li>
            <a href="${pageContext.request.contextPath}/admin/medicine/list" class="card-manage">
                <i class="fas fa-pills"></i>
                <span>Manage Medicines</span>
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/admin/medicine/add" class="card-add">
                <i class="fas fa-plus-circle"></i>
                <span>Add Medicine</span>
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/admin/users" class="card-users">
                <i class="fas fa-users"></i>
                <span>View Users</span>
            </a>
        </li>
        
        <li>
            <a href="${pageContext.request.contextPath}/admin/orders" class="card-manage" style="border-bottom-color: #fd7e14;">
                <i class="fas fa-shipping-fast"></i>
                <span>Manage Orders</span>
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/admin/prescriptions" class="card-prescription">
                <i class="fas fa-file-medical"></i>
                <span>Prescriptions</span>
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/logout" class="card-logout">
                <i class="fas fa-sign-out-alt"></i>
                <span>Logout</span>
            </a>
        </li>

    </ul>

</div>

</body>
</html>