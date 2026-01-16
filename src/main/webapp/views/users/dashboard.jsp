<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard | Medishop</title>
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

        /* --- HEADER SECTION --- */
        .header {
            background-color: #007bff; /* Medishop Blue */
            color: white;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 800;
            letter-spacing: 1px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* Search Bar */
        .search-container {
            flex-grow: 1;
            max-width: 500px;
            margin: 0 20px;
            position: relative;
        }

        .search-container input {
            width: 100%;
            padding: 10px 40px 10px 20px;
            border-radius: 25px;
            border: none;
            outline: none;
            font-size: 0.95rem;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .search-icon-btn {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #007bff;
            cursor: pointer;
        }

        /* Header Navigation */
        .nav-links {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .nav-item {
            color: white;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            display: flex;
            flex-direction: column;
            align-items: center;
            transition: opacity 0.2s;
        }
        
        .nav-item:hover { opacity: 0.8; }
        .nav-item i { font-size: 1.2rem; margin-bottom: 3px; }

        /* Logout Button */
        .logout-btn {
            background-color: rgba(255,255,255,0.2);
            padding: 8px 15px;
            border-radius: 5px;
        }

        /* --- FILTERS & ACTIONS BAR --- */
        .action-bar {
            background: white;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #e0e0e0;
            flex-wrap: wrap;
            gap: 15px;
        }

        .category-select {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            min-width: 200px;
            cursor: pointer;
            background-color: #f9f9f9;
        }

        .upload-rx-btn {
            background-color: #fd7e14; /* Orange for distinct action */
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: background 0.3s;
            box-shadow: 0 2px 5px rgba(253, 126, 20, 0.3);
        }

        .upload-rx-btn:hover { background-color: #e36d0e; transform: translateY(-1px); }

        /* --- MEDICINE GRID --- */
        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1rem;
        }

        .grid-header { margin-bottom: 1.5rem; color: #444; }

        .medicines-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            gap: 25px;
        }

        .medicine-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            transition: transform 0.2s, box-shadow 0.2s;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            border: 1px solid #eee;
        }

        .medicine-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            border-color: #007bff;
        }

        .med-name {
            font-size: 1.2rem;
            color: #333;
            margin-bottom: 10px;
            font-weight: 700;
        }

        .med-details {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 15px;
        }

        .med-details p { margin-bottom: 5px; }

        .price-tag {
            font-size: 1.3rem;
            color: #28a745;
            font-weight: bold;
            margin-bottom: 10px;
            display: block;
        }

        /* Badges */
        .badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: bold;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .badge-rx-req { background-color: #ffeef0; color: #dc3545; border: 1px solid #f5c6cb; }
        .badge-otc { background-color: #e6f9ed; color: #28a745; border: 1px solid #c3e6cb; }

        /* Buttons */
        .add-btn {
            width: 100%;
            padding: 12px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
            text-decoration: none; /* In case it's an <a> tag */
        }

        .add-btn:hover { background-color: #0056b3; }

        .out-stock-btn {
            width: 100%;
            padding: 12px;
            background-color: #ccc;
            color: #666;
            border: none;
            border-radius: 5px;
            font-weight: 600;
            cursor: not-allowed;
            text-align: center;
        }

        /* Mobile Adjustments */
        @media (max-width: 768px) {
            .header { flex-direction: column; gap: 15px; padding: 1rem; }
            .search-container { width: 100%; margin: 10px 0; }
            .nav-links { width: 100%; justify-content: space-around; }
            .action-bar { flex-direction: column; align-items: stretch; }
            .upload-rx-btn { justify-content: center; }
        }
    </style>
</head>

<body>

<div class="header">
    <div class="logo">
        <i class="fas fa-heartbeat"></i> Medishop
    </div>

    <div class="search-container">
        <form action="${pageContext.request.contextPath}/user/dashboard" method="get">
            <input type="text" name="keyword" placeholder="Search for medicines..." value="${param.keyword}">
            <button type="submit" class="search-icon-btn"><i class="fas fa-search"></i></button>
        </form>
    </div>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/user/cart" class="nav-item">
            <i class="fas fa-shopping-cart"></i> Cart
        </a>
        <a href="${pageContext.request.contextPath}/user/orders" class="nav-item">
            <i class="fas fa-box-open"></i> Orders
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="nav-item logout-btn">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </div>
</div>

<div class="action-bar">
    <form action="${pageContext.request.contextPath}/user/dashboard" method="get" style="margin:0;">
        <select name="categoryId" class="category-select" onchange="this.form.submit()">
            <option value="">View All Categories</option>
            <c:forEach var="c" items="${categories}">
                <option value="${c.categoryId}" <c:if test="${param.categoryId == c.categoryId}">selected</c:if>>
                    ${c.categoryName}
                </option>
            </c:forEach>
        </select>
    </form>

    <a href="${pageContext.request.contextPath}/user/upload-prescription" class="upload-rx-btn">
        <i class="fas fa-file-upload"></i> Upload Prescription
    </a>
</div>

<div class="container">
    <h3 class="grid-header">Available Medicines</h3>

    <div class="medicines-grid">
        
        <c:if test="${empty medicines}">
            <div style="grid-column: 1/-1; text-align: center; padding: 40px; color: #777;">
                <h3>No medicines found matching your criteria.</h3>
                <a href="${pageContext.request.contextPath}/user/dashboard" style="color:#007bff;">Clear Filters</a>
            </div>
        </c:if>

        <c:forEach var="m" items="${medicines}">
            <div class="medicine-card">
                <div>
                    <div class="med-name">${m.medicineName}</div>
                    
                    <c:choose>
                        <c:when test="${m.prescriptionRequired}">
                            <span class="badge badge-rx-req"><i class="fas fa-file-medical"></i> Prescription Required</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge badge-otc">No Prescription Needed</span>
                        </c:otherwise>
                    </c:choose>

                    <div class="med-details">
                        <p><strong>Expiry:</strong> ${m.expiryDate}</p>
                        <p><strong>Stock:</strong> ${m.quantity} units</p>
                    </div>
                </div>

                <div>
                    <span class="price-tag">₹ ${m.price}</span>

                    <c:choose>
                        <c:when test="${m.quantity > 0}">
                            <a href="${pageContext.request.contextPath}/user/cart/add/${m.medicineId}" class="add-btn">
                                <i class="fas fa-cart-plus"></i> Add to Cart
                            </a>
                        </c:when>
                        <c:otherwise>
                            <button class="out-stock-btn" disabled>Out of Stock</button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:forEach>

    </div>
</div>

</body>
</html>