<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <title>FlexiShop - Order Detail</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Poppins', sans-serif; background: #f5f6fa; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #0f0c29, #302b63); padding: 0 30px; height: 65px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 4px 20px rgba(0,0,0,0.3); position: sticky; top: 0; z-index: 100; }
        .brand { font-size: 24px; font-weight: 700; letter-spacing: 2px; background: linear-gradient(135deg, #e94560, #6366f1); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .nav-right { display: flex; align-items: center; gap: 20px; }
        .nav-right span { color: rgba(255,255,255,0.7); font-size: 13px; }
        .nav-right strong { color: white; }
        .btn-logout { padding: 8px 20px; background: linear-gradient(135deg, #e94560, #c62a47); color: white; border-radius: 8px; text-decoration: none; font-size: 13px; font-weight: 600; }
        .content { padding: 35px 40px; max-width: 650px; margin: 0 auto; }
        .btn-back { display: inline-block; padding: 10px 20px; background: white; color: #333; border: 1.5px solid #e0e0e0; border-radius: 10px; text-decoration: none; font-size: 13px; font-weight: 600; margin-bottom: 20px; }
        .page-header h2 { font-size: 26px; font-weight: 700; color: #1a1a2e; margin-bottom: 25px; }
        .page-header h2 span { color: #e94560; }
        .card { background: white; border-radius: 16px; padding: 30px; box-shadow: 0 4px 25px rgba(0,0,0,0.07); margin-bottom: 20px; }
        .card h3 { font-size: 14px; font-weight: 600; color: #888; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 18px; padding-bottom: 10px; border-bottom: 1px solid #f0f2f5; }
        .detail-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #f9f9f9; font-size: 14px; }
        .detail-row:last-child { border-bottom: none; }
        .detail-label { color: #888; font-weight: 500; }
        .detail-value { color: #333; font-weight: 600; }
        .badge { display: inline-block; padding: 5px 14px; border-radius: 20px; font-size: 11px; font-weight: 600; }
        .badge-placed { background: linear-gradient(135deg, #cce5ff, #b8daff); color: #004085; }
        .badge-shipped { background: linear-gradient(135deg, #fff3cd, #ffeeba); color: #856404; }
        .badge-delivered { background: linear-gradient(135deg, #d4edda, #c3e6cb); color: #155724; }
        .badge-cancelled { background: linear-gradient(135deg, #f8d7da, #f5c6cb); color: #721c24; }
        .product-img { width: 80px; height: 80px; object-fit: cover; border-radius: 10px; border: 1.5px solid #e0e0e0; }
        .btn-invoice { display: inline-block; padding: 10px 22px; background: linear-gradient(135deg, #0f0c29, #302b63); color: white; border-radius: 10px; text-decoration: none; font-size: 13px; font-weight: 600; margin-top: 15px; }
        .btn-cancel { display: inline-block; padding: 10px 22px; background: linear-gradient(135deg, #e94560, #c62a47); color: white; border-radius: 10px; text-decoration: none; font-size: 13px; font-weight: 600; margin-top: 15px; margin-left: 10px; }
    </style>
</head>
<body>
<div class="navbar">
    <div class="brand">FlexiShop</div>
    <div class="nav-right">
        <span>Welcome, <strong>${sessionScope.loggedUser.name}</strong> &nbsp;|&nbsp; ${sessionScope.loggedUser.role}</span>
        <a href="${pageContext.request.contextPath}/users/logout" class="btn-logout">Logout</a>
    </div>
</div>

<div class="content">
    <a class="btn-back" href="${pageContext.request.contextPath}/orders/list">← Back to Orders</a>
    <div class="page-header">
        <h2>Order <span>#${order.id}</span></h2>
    </div>

    <div class="card">
        <h3>Order Info</h3>
        <div class="detail-row">
            <span class="detail-label">Order ID</span>
            <span class="detail-value">#${order.id}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Order Date</span>
            <span class="detail-value">${order.orderDate}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Status</span>
            <span class="detail-value">
                <c:choose>
                    <c:when test="${order.status eq 'PLACED'}"><span class="badge badge-placed">PLACED</span></c:when>
                    <c:when test="${order.status eq 'SHIPPED'}"><span class="badge badge-shipped">SHIPPED</span></c:when>
                    <c:when test="${order.status eq 'DELIVERED'}"><span class="badge badge-delivered">DELIVERED</span></c:when>
                    <c:when test="${order.status eq 'CANCELLED'}"><span class="badge badge-cancelled">CANCELLED</span></c:when>
                </c:choose>
            </span>
        </div>
    </div>

    <div class="card">
        <h3>Product Info</h3>
        <div class="detail-row">
            <span class="detail-label">Product</span>
            <span class="detail-value">${order.product.name}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Category</span>
            <span class="detail-value">${order.product.category}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Price</span>
            <span class="detail-value">₹${order.product.price}</span>
        </div>
        <c:if test="${not empty order.product.imagePath}">
            <div class="detail-row">
                <span class="detail-label">Image</span>
                <img class="product-img" src="${pageContext.request.contextPath}${order.product.imagePath}"/>
            </div>
        </c:if>
    </div>

    <div class="card">
        <h3>Customer Info</h3>
        <div class="detail-row">
            <span class="detail-label">Name</span>
            <span class="detail-value">${order.user.name}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Email</span>
            <span class="detail-value">${order.user.email}</span>
        </div>
    </div>

    <c:if test="${order.status eq 'DELIVERED'}">
        <a class="btn-invoice" href="${pageContext.request.contextPath}/orders/downloadInvoice?id=${order.id}">Download Invoice</a>
    </c:if>
    <c:if test="${order.status eq 'PLACED' && fn:toLowerCase(sessionScope.loggedUser.role) ne 'admin'}">
        <a class="btn-cancel" href="${pageContext.request.contextPath}/orders/cancel?id=${order.id}" onclick="return confirm('Cancel this order?')">Cancel Order</a>
    </c:if>
</div>
</body>
</html>
