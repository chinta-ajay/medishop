<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Medicine List</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        /* Base Page Layout */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 40px;
            display: flex;
            justify-content: center;
        }

        /* Container for the Table */
        .table-container {
            width: 100%;
            max-width: 1000px; /* Limits width on very large screens */
            background-color: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        /* Heading */
        h2 {
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* The Table Styling */
        .styled-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 15px;
            text-align: left;
        }

        /* Header Row */
        .styled-table th {
            background-color: #3498db; /* Consistent Blue Theme */
            color: #ffffff;
            padding: 15px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Body Rows */
        .styled-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #dddddd;
            color: #555;
        }

        /* Zebra Striping */
        .styled-table tbody tr:nth-of-type(even) {
            background-color: #f9f9f9;
        }

        /* Hover Effect */
        .styled-table tbody tr:hover {
            background-color: #f1f1f1;
        }

        /* Last row bottom border */
        .styled-table tbody tr:last-of-type {
            border-bottom: 2px solid #3498db;
        }

        /* Action Buttons Styling */
        .action-btn {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 13px;
            font-weight: bold;
            transition: background-color 0.3s;
            display: inline-block;
            margin-right: 5px;
        }

        .btn-edit {
            background-color: #e6f7ff;
            color: #007bff;
            border: 1px solid #b3e0ff;
        }
        .btn-edit:hover {
            background-color: #007bff;
            color: white;
            border-color: #007bff;
        }

        .btn-delete {
            background-color: #fff1f0;
            color: #ff4d4f;
            border: 1px solid #ffa39e;
        }
        .btn-delete:hover {
            background-color: #ff4d4f;
            color: white;
            border-color: #ff4d4f;
        }

        /* Navigation Button (Back) */
        .nav-link {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #7f8c8d;
            font-weight: 500;
        }
        .nav-link:hover {
            color: #2c3e50;
            text-decoration: underline;
        }
        
        .add-new-btn {
            background-color: #27ae60;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
        }
        .add-new-btn:hover {
             background-color: #219150;
        }

    </style>
</head>
<body>

<div class="table-container">
    <h2>
        Manage Medicines
        <a href="${pageContext.request.contextPath}/admin/medicine/add" class="add-new-btn">
            <i class="fas fa-plus"></i> Add New
        </a>
    </h2>

    <table class="styled-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Price</th>
                <th>Stock</th>
                <th>Category</th>
                <th style="width: 150px;">Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="m" items="${medicines}">
                <tr>
                    <td>${m.medicineId}</td>
                    <td><strong>${m.medicineName}</strong></td>
                    <td>$${m.price}</td>
                    
                    <td style="color: ${m.quantity < 10 ? 'red' : 'inherit'}; font-weight: ${m.quantity < 10 ? 'bold' : 'normal'};">
                        ${m.quantity}
                    </td>
                    
                    <td><span style="background: #eee; padding: 4px 8px; border-radius: 10px; font-size: 12px;">${m.category.categoryName}</span></td>
                    
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/medicine/edit/${m.medicineId}" class="action-btn btn-edit" title="Edit">
                            <i class="fas fa-edit"></i> Edit
                        </a> 
                        
                        <a href="${pageContext.request.contextPath}/admin/medicine/delete/${m.medicineId}" 
                           class="action-btn btn-delete" 
                           title="Delete"
                           onclick="return confirm('Are you sure you want to delete this medicine?');">
                            <i class="fas fa-trash-alt"></i>
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <div style="text-align: center;">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-link">
            &larr; Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>