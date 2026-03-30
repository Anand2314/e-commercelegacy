<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <title>FlexiShop - Orders</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Poppins', sans-serif; background: #f5f6fa; min-height: 100vh; }
        .navbar { background: linear-gradient(135deg, #0f0c29, #302b63); padding: 0 30px; height: 65px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 4px 20px rgba(0,0,0,0.3); position: sticky; top: 0; z-index: 100; }
        .brand { font-size: 24px; font-weight: 700; letter-spacing: 2px; background: linear-gradient(135deg, #e94560, #6366f1); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .nav-right { display: flex; align-items: center; gap: 20px; }
        .nav-right span { color: rgba(255,255,255,0.7); font-size: 13px; }
        .nav-right strong { color: white; }
        .btn-logout { padding: 8px 20px; background: linear-gradient(135deg, #e94560, #c62a47); color: white; border-radius: 8px; text-decoration: none; font-size: 13px; font-weight: 600; transition: all 0.3s; }
        .btn-logout:hover { transform: translateY(-1px); box-shadow: 0 5px 15px rgba(233,69,96,0.4); }
        .content { padding: 35px 40px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .page-header h2 { font-size: 26px; font-weight: 700; color: #1a1a2e; }
        .page-header h2 span { color: #e94560; }
        .btn { display: inline-flex; align-items: center; gap: 6px; padding: 10px 20px; border-radius: 10px; text-decoration: none; font-size: 13px; font-weight: 600; font-family: 'Poppins', sans-serif; transition: all 0.3s; cursor: pointer; border: none; }
        .btn-back { background: white; color: #333; border: 1.5px solid #e0e0e0; box-shadow: 0 2px 8px rgba(0,0,0,0.05); }
        .btn-back:hover { background: #f0f2f5; }
        .btn-ship { background: linear-gradient(135deg, #6366f1, #4f46e5); color: white; padding: 6px 14px; border-radius: 7px; font-size: 12px; font-weight: 600; text-decoration: none; transition: all 0.3s; }
        .btn-ship:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(99,102,241,0.4); }
        .btn-deliver { background: linear-gradient(135deg, #28a745, #20c997); color: white; padding: 6px 14px; border-radius: 7px; font-size: 12px; font-weight: 600; text-decoration: none; transition: all 0.3s; }
        .btn-deliver:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(40,167,69,0.4); }
        .table-wrapper { background: white; border-radius: 16px; overflow: hidden; box-shadow: 0 4px 25px rgba(0,0,0,0.07); }
        table { width: 100%; border-collapse: collapse; }
        thead tr { background: linear-gradient(135deg, #0f0c29, #302b63); }
        th { padding: 16px 18px; text-align: center; font-size: 12px; font-weight: 600; color: rgba(255,255,255,0.85); text-transform: uppercase; letter-spacing: 1px; }
        td { padding: 15px 18px; text-align: center; border-bottom: 1px solid #f0f2f5; font-size: 13px; color: #555; }
        tbody tr:last-child td { border-bottom: none; }
        tbody tr:hover td { background: #fafbff; }
        .badge { display: inline-block; padding: 5px 14px; border-radius: 20px; font-size: 11px; font-weight: 600; letter-spacing: 0.5px; }
        .badge-placed { background: linear-gradient(135deg, #cce5ff, #b8daff); color: #004085; }
        .badge-shipped { background: linear-gradient(135deg, #fff3cd, #ffeeba); color: #856404; }
        .badge-delivered { background: linear-gradient(135deg, #d4edda, #c3e6cb); color: #155724; }
        .badge-cancelled { background: linear-gradient(135deg, #f8d7da, #f5c6cb); color: #721c24; }
        .btn-invoice { background: linear-gradient(135deg, #0f0c29, #302b63); color: white; padding: 6px 14px; border-radius: 7px; font-size: 12px; font-weight: 600; text-decoration: none; transition: all 0.3s; display: inline-block; }
        .btn-invoice:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(15,12,41,0.4); }
        .completed-text { color: #aaa; font-size: 12px; font-style: italic; }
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
    <div class="page-header">
        <h2>Order <span>Management</span></h2>
        <div style="display:flex; gap:10px;">
            <c:if test="${fn:toLowerCase(sessionScope.loggedUser.role) eq 'admin'}">
                <a class="btn btn-back" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            </c:if>
            <a class="btn btn-back" href="${pageContext.request.contextPath}/products/list">Back to Products</a>
        </div>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>Order ID</th>
                    <c:if test="${fn:toLowerCase(sessionScope.loggedUser.role) eq 'admin'}"><th>Customer</th></c:if>
                    <th>Product</th>
                    <th>Order Date</th>
                    <th>Status</th>
                    <th>Action</th>
                    <th>Invoice</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="order" items="${orders}">
                    <tr>
                        <td><strong>#${order.id}</strong></td>
                        <c:if test="${fn:toLowerCase(sessionScope.loggedUser.role) eq 'admin'}">
                            <td><strong>${order.user.name}</strong></td>
                        </c:if>
                        <td>${order.product.name}</td>
                        <td>${order.orderDate}</td>
                        <td>
                            <c:choose>
                                <c:when test="${order.status eq 'PLACED'}"><span class="badge badge-placed">PLACED</span></c:when>
                                <c:when test="${order.status eq 'SHIPPED'}"><span class="badge badge-shipped">SHIPPED</span></c:when>
                                <c:when test="${order.status eq 'DELIVERED'}"><span class="badge badge-delivered">DELIVERED</span></c:when>
                                <c:when test="${order.status eq 'CANCELLED'}"><span class="badge badge-cancelled">CANCELLED</span></c:when>
                                <c:otherwise><span class="badge">${order.status}</span></c:otherwise>
                            </c:choose>
                        </td>
                        <c:if test="${fn:toLowerCase(sessionScope.loggedUser.role) eq 'admin'}">
                            <td>
                                <c:if test="${order.status eq 'PLACED'}">
                                    <a class="btn-ship" href="${pageContext.request.contextPath}/orders/updateStatus?id=${order.id}&status=SHIPPED">Mark Shipped</a>
                                </c:if>
                                <c:if test="${order.status eq 'SHIPPED'}">
                                    <a class="btn-deliver" href="${pageContext.request.contextPath}/orders/updateStatus?id=${order.id}&status=DELIVERED">Mark Delivered</a>
                                </c:if>
                                <c:if test="${order.status eq 'DELIVERED' || order.status eq 'CANCELLED'}">
                                    <span class="completed-text">Completed</span>
                                </c:if>
                                <a style="margin-left:6px;" class="btn-invoice" href="${pageContext.request.contextPath}/orders/detail?id=${order.id}">Details</a>
                            </td>
                        </c:if>
                        <c:if test="${fn:toLowerCase(sessionScope.loggedUser.role) ne 'admin'}">
                            <td>
                                <c:if test="${order.status eq 'PLACED'}">
                                    <a class="btn-ship" href="${pageContext.request.contextPath}/orders/cancel?id=${order.id}" onclick="return confirm('Cancel this order?')">Cancel</a>
                                </c:if>
                                <c:if test="${order.status ne 'PLACED'}">
                                    <span class="completed-text">—</span>
                                </c:if>
                                <a style="margin-left:6px;" class="btn-invoice" href="${pageContext.request.contextPath}/orders/detail?id=${order.id}">Details</a>
                            </td>
                        </c:if>
                        <td>
                            <c:if test="${order.status eq 'DELIVERED'}">
                                <a class="btn-invoice" href="${pageContext.request.contextPath}/orders/downloadInvoice?id=${order.id}" target="_blank">Download Invoice</a>
                            </c:if>
                            <c:if test="${order.status ne 'DELIVERED'}">
                                <span style="color:#ccc; font-size:12px;">Not available</span>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
