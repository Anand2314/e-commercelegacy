<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>FlexiShop - User List</title>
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
        .btn-green { background: linear-gradient(135deg, #28a745, #20c997); color: white; box-shadow: 0 4px 15px rgba(40,167,69,0.3); }
        .btn-green:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(40,167,69,0.4); }
        .btn-yellow { background: linear-gradient(135deg, #ffc107, #ff9800); color: white; }
        .btn-yellow:hover { transform: translateY(-1px); }
        .btn-red { background: linear-gradient(135deg, #e94560, #c62a47); color: white; }
        .btn-red:hover { transform: translateY(-1px); }
        .btn-sm { padding: 6px 12px; font-size: 12px; border-radius: 7px; }
        .table-wrapper { background: white; border-radius: 16px; overflow: hidden; box-shadow: 0 4px 25px rgba(0,0,0,0.07); }
        table { width: 100%; border-collapse: collapse; }
        thead tr { background: linear-gradient(135deg, #0f0c29, #302b63); }
        th { padding: 16px 18px; text-align: center; font-size: 12px; font-weight: 600; color: rgba(255,255,255,0.85); text-transform: uppercase; letter-spacing: 1px; }
        td { padding: 15px 18px; text-align: center; border-bottom: 1px solid #f0f2f5; font-size: 13px; color: #555; }
        tbody tr:last-child td { border-bottom: none; }
        tbody tr:hover td { background: #fafbff; }
        .action-cell { display: flex; justify-content: center; gap: 6px; }
        .badge-user { display: inline-block; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 600; background: linear-gradient(135deg, #cce5ff, #b8daff); color: #004085; }
        .badge-admin { display: inline-block; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 600; background: linear-gradient(135deg, #e94560, #c62a47); color: white; }
        .badge-supplier { display: inline-block; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 600; background: linear-gradient(135deg, #fff3cd, #ffeeba); color: #856404; }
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
        <h2>User <span>Management</span></h2>
        <div style="display:flex; gap:10px;">
            <a class="btn btn-back" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            <a class="btn btn-green" href="${pageContext.request.contextPath}/products/list">Products</a>
        </div>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${users}">
                    <tr>
                        <td><strong>#${user.id}</strong></td>
                        <td><strong>${user.name}</strong></td>
                        <td>${user.email}</td>
                        <td>
                            <c:choose>
                                <c:when test="${user.role eq 'ADMIN'}"><span class="badge-admin">ADMIN</span></c:when>
                                <c:when test="${user.role eq 'SUPPLIER'}"><span class="badge-supplier">SUPPLIER</span></c:when>
                                <c:otherwise><span class="badge-user">USER</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <div class="action-cell">
                                <a class="btn btn-yellow btn-sm" href="${pageContext.request.contextPath}/users/edit?id=${user.id}">Edit</a>
                                <c:if test="${sessionScope.loggedUser.role == 'ADMIN'}">
                                    <a class="btn btn-red btn-sm" href="${pageContext.request.contextPath}/users/delete?id=${user.id}">Delete</a>
                                </c:if>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
$(document).ready(function() {
    $('.btn-red').click(function(e) {
        e.preventDefault();
        var href = $(this).attr('href');
        if (confirm('Are you sure you want to delete this user?')) {
            window.location.href = href;
        }
    });
});
</script>
</body>
</html>
