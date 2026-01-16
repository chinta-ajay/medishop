<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Medicine</title>
    <style>
        /* Base Page Layout */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9; /* Light Grey Background */
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px; /* Prevents cutting off on small screens */
            box-sizing: border-box;
        }

        /* The Card Container */
        .edit-container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px; /* Slightly wider than login/add forms */
        }

        /* Header */
        h2 {
            text-align: center;
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 30px;
            border-bottom: 2px solid #ecf0f1;
            padding-bottom: 15px;
        }

        /* Form Layout */
        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #34495e;
        }

        /* Input Fields */
        input[type="text"],
        input[type="number"],
        input[type="date"],
        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            font-size: 15px;
            box-sizing: border-box; /* Critical for padding calculation */
            transition: border-color 0.3s;
        }

        input:focus, select:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
        }

        /* Submit Button (Primary) */
        button[type="submit"] {
            width: 100%;
            padding: 14px;
            background-color: #3498db; /* Blue for Update/Edit actions */
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
            margin-top: 10px;
        }

        button[type="submit"]:hover {
            background-color: #2980b9;
        }

        /* Back Link Styled as Button (Secondary) */
        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            text-decoration: none;
            color: #7f8c8d;
            font-size: 14px;
            font-weight: 500;
            transition: color 0.3s;
        }

        .back-link:hover {
            color: #2c3e50;
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="edit-container">
    <h2>Edit Medicine</h2>

    <form action="${pageContext.request.contextPath}/admin/medicine/edit" method="post">

        <input type="hidden" name="medicineId" value="${medicine.medicineId}" />

        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="medicineName" 
                   value="${medicine.medicineName}" required>
        </div>

        <div class="form-group">
            <label for="price">Price:</label>
            <input type="number" id="price" step="0.01" name="price" 
                   value="${medicine.price}" required>
        </div>

        <div class="form-group">
            <label for="quantity">Quantity:</label>
            <input type="number" id="quantity" name="quantity" 
                   value="${medicine.quantity}" required>
        </div>

        <div class="form-group">
            <label for="expiry">Expiry Date:</label>
            <input type="date" id="expiry" name="expiryDate" 
                   value="${medicine.expiryDate}" required>
        </div>

        <div class="form-group">
            <label for="prescription">Prescription Required:</label>
            <select id="prescription" name="prescriptionRequired">
                <option value="true" ${medicine.prescriptionRequired ? 'selected' : ''}>Yes</option>
                <option value="false" ${!medicine.prescriptionRequired ? 'selected' : ''}>No</option>
            </select>
        </div>

        <div class="form-group">
            <label for="category">Category:</label>
            <select id="category" name="categoryId">
                <c:forEach var="c" items="${categories}">
                    <option value="${c.categoryId}" 
                        ${c.categoryId == medicine.category.categoryId ? 'selected' : ''}>
                        ${c.categoryName}
                    </option>
                </c:forEach>
            </select>
        </div>

        <button type="submit">Update Medicine</button>
        
        <a href="${pageContext.request.contextPath}/admin/medicine/list" class="back-link">
            &larr; Cancel and Back to List
        </a>

    </form>
</div>

</body>
</html>