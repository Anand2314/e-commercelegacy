<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <title>FlexiShop - My Products</title>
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
        .page-header { margin-bottom: 30px; }
        .page-header h2 { font-size: 26px; font-weight: 700; color: #1a1a2e; }
        .page-header h2 span { color: #ff9800; }
        .toolbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; flex-wrap: wrap; gap: 12px; }
        .search-form { display: flex; gap: 0; box-shadow: 0 4px 15px rgba(0,0,0,0.08); border-radius: 10px; overflow: hidden; }
        input[type="text"] { padding: 11px 18px; width: 280px; border: none; background: white; font-size: 14px; font-family: 'Poppins', sans-serif; outline: none; color: #333; }
        input[type="submit"] { padding: 11px 22px; background: linear-gradient(135deg, #0f0c29, #302b63); border: none; color: white; cursor: pointer; font-size: 14px; font-weight: 600; font-family: 'Poppins', sans-serif; }
        .btn { display: inline-flex; align-items: center; gap: 6px; padding: 10px 20px; border-radius: 10px; text-decoration: none; font-size: 13px; font-weight: 600; font-family: 'Poppins', sans-serif; transition: all 0.3s; cursor: pointer; border: none; }
        .btn-orange { background: linear-gradient(135deg, #ff9800, #ff5722); color: white; box-shadow: 0 4px 15px rgba(255,152,0,0.3); }
        .btn-orange:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(255,152,0,0.4); }
        .btn-yellow { background: linear-gradient(135deg, #ffc107, #ff9800); color: white; }
        .btn-yellow:hover { transform: translateY(-1px); }
        .btn-sm { padding: 6px 12px; font-size: 12px; border-radius: 7px; }
        .table-wrapper { background: white; border-radius: 16px; overflow: hidden; box-shadow: 0 4px 25px rgba(0,0,0,0.07); }
        table { width: 100%; border-collapse: collapse; }
        thead tr { background: linear-gradient(135deg, #0f0c29, #302b63); }
        th { padding: 16px 18px; text-align: center; font-size: 12px; font-weight: 600; color: rgba(255,255,255,0.85); text-transform: uppercase; letter-spacing: 1px; }
        td { padding: 15px 18px; text-align: center; border-bottom: 1px solid #f0f2f5; font-size: 13px; color: #555; }
        tbody tr:last-child td { border-bottom: none; }
        tbody tr:hover td { background: #fafbff; }
        .badge { display: inline-block; padding: 5px 12px; border-radius: 20px; font-size: 11px; font-weight: 600; }
        .badge-approved { background: linear-gradient(135deg, #d4edda, #c3e6cb); color: #155724; }
        .badge-pending { background: linear-gradient(135deg, #fff3cd, #ffeeba); color: #856404; }
        .action-cell { display: flex; justify-content: center; gap: 6px; }
        .pagination { display: flex; justify-content: center; align-items: center; gap: 12px; margin-top: 30px; }
        .pagination a { padding: 9px 20px; background: white; border: 1.5px solid #e0e0e0; border-radius: 10px; text-decoration: none; color: #333; font-weight: 600; font-size: 13px; transition: all 0.3s; }
        .pagination a:hover { background: linear-gradient(135deg, #0f0c29, #302b63); color: white; border-color: transparent; }
        .page-info { color: #888; font-size: 13px; font-weight: 500; }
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
        <h2>My <span>Products</span></h2>
    </div>
    <div class="toolbar">
        <form class="search-form" action="${pageContext.request.contextPath}/products/search" method="get">
            <input type="text" name="keyword" placeholder="Search products..."/>
            <input type="submit" value="Search"/>
        </form>
        <div style="display:flex;align-items:center;gap:10px;">
            <form method="get" action="${pageContext.request.contextPath}/products/list" style="display:flex;gap:0;box-shadow:0 4px 15px rgba(0,0,0,0.08);border-radius:10px;overflow:hidden;">
                <select name="category" onchange="this.form.submit()" style="padding:11px 16px;border:none;background:white;font-size:14px;font-family:'Poppins',sans-serif;color:#333;outline:none;cursor:pointer;">
                    <option value="">All Categories</option>
                    <c:forEach var="cat" items="${categories}">
                        <option value="${cat}" ${cat == selectedCategory ? 'selected' : ''}>${cat}</option>
                    </c:forEach>
                </select>
            </form>
            <c:if test="${fn:toLowerCase(sessionScope.loggedUser.role) eq 'supplier'}">
                <a class="btn btn-orange" href="${pageContext.request.contextPath}/products/add">+ Add Product</a>
            </c:if>
        </div>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr><th>ID</th><th>Image</th><th>Name</th><th>Price</th><th>Description</th><th>Category</th><th>Stock</th><th>Action</th><th>Status</th></tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${products}">
                    <tr>
                        <td><strong>#${product.id}</strong></td>
                        <td><c:choose><c:when test="${not empty product.imagePath}"><img src="${pageContext.request.contextPath}${product.imagePath}" style="width:50px;height:50px;object-fit:cover;border-radius:8px;"/></c:when><c:otherwise><span style="color:#ccc;font-size:12px;">No image</span></c:otherwise></c:choose></td>
                        <td><strong>${product.name}</strong></td>
                        <td>₹${product.price}</td>
                        <td>${product.description}</td>
                        <td><span style="background:#f0f2f5;padding:4px 10px;border-radius:6px;font-size:12px;">${product.category}</span></td>
                        <td><strong>${product.stock}</strong></td>
                        <td>
                            <div class="action-cell">
                                <a class="btn btn-yellow btn-sm" href="${pageContext.request.contextPath}/products/edit?id=${product.id}">Edit</a>
                            </div>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${product.status.equalsIgnoreCase('approved')}"><span class="badge badge-approved">approved</span></c:when>
                                <c:otherwise><span class="badge badge-pending">pending</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="pagination">
        <a href="${pageContext.request.contextPath}/products/list?page=${currentPage - 1}" ${currentPage == 1 ? "style='pointer-events:none;opacity:0.4;'" : ""}>Previous</a>
        <span class="page-info">Page ${currentPage}</span>
        <c:if test="${products.size() == 5}">
            <a href="${pageContext.request.contextPath}/products/list?page=${currentPage + 1}">Next</a>
        </c:if>
    </div>
</div>
</body>
</html>
