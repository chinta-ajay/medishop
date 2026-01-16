<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Prescriptions | Medishop Admin</title>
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
            max-width: 1100px;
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
        }

        /* Table Styling */
        .table-responsive {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
            margin-top: 10px;
        }

        th, td {
            padding: 15px;
            text-align: left;
            vertical-align: middle;
            border-bottom: 1px solid #eee;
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

        /* View Button */
        .view-link {
            display: inline-block;
            background-color: #17a2b8; /* Info Blue */
            color: white;
            padding: 6px 12px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 600;
            transition: background 0.2s;
        }

        .view-link:hover {
            background-color: #138496;
        }

        /* Status Badges */
        .badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
        }

        .status-pending { background-color: #ffeeba; color: #856404; } /* Yellow */
        .status-approved { background-color: #d4edda; color: #155724; } /* Green */
        .status-rejected { background-color: #f8d7da; color: #721c24; } /* Red */

        /* Action Form */
        .action-form {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        select {
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 0.9rem;
            background: white;
        }

        .btn-update {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .btn-update:hover {
            background-color: #0056b3;
        }

        /* Back Link */
        .back-link {
            display: inline-block;
            margin-top: 2rem;
            color: #007bff;
            text-decoration: none;
            font-weight: 600;
        }
        
        .back-link:hover { text-decoration: underline; }

    </style>
</head>
<body>

<div class="container">
    <h2>Manage Prescriptions</h2>

    <c:if test="${empty prescriptions}">
        <p style="color:#666; text-align:center;">No prescriptions found.</p>
    </c:if>

    <c:if test="${not empty prescriptions}">
        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User ID</th>
                        <th>File</th>
                        <th>Current Status</th>
                        <th>Update Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${prescriptions}">
                        <tr>
                            <td>#${p.prescriptionId}</td>
                            <td>User #${p.user.userId}</td>
                            
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/prescriptions/view/${p.prescriptionId}"
                                   target="_blank" 
                                   class="view-link">
                                   View Document
                                </a>
                            </td>

                            <td>
                                <span class="badge status-${p.status.toLowerCase()}">
                                    ${p.status}
                                </span>
                            </td>

                            <td>
                                <form action="${pageContext.request.contextPath}/admin/prescriptions/update"
                                      method="post" 
                                      class="action-form">
                                    
                                    <input type="hidden" name="prescriptionId" value="${p.prescriptionId}" />
                                    
                                    <select name="status">
                                        <option value="" disabled selected>Change Status</option>
                                        <option value="APPROVED">Approve</option>
                                        <option value="REJECTED">Reject</option>
                                    </select>
                                    
                                    <button type="submit" class="btn-update">Update</button>
                                </form>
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