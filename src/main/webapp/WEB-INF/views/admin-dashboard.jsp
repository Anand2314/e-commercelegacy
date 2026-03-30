<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>FlexiShop - Admin Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Poppins', sans-serif; background: #f5f6fa; min-height: 100vh; }

        .navbar {
            background: linear-gradient(135deg, #0f0c29, #302b63);
            padding: 0 30px;
            height: 65px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 20px rgba(0,0,0,0.3);
            position: sticky; top: 0; z-index: 100;
        }
        .brand { font-size: 24px; font-weight: 700; letter-spacing: 2px; background: linear-gradient(135deg, #e94560, #6366f1); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .nav-right { display: flex; align-items: center; gap: 20px; }
        .nav-right span { color: rgba(255,255,255,0.7); font-size: 13px; }
        .nav-right strong { color: white; }
        .btn-logout { padding: 8px 20px; background: linear-gradient(135deg, #e94560, #c62a47); color: white; border-radius: 8px; text-decoration: none; font-size: 13px; font-weight: 600; transition: all 0.3s; }
        .btn-logout:hover { transform: translateY(-1px); box-shadow: 0 5px 15px rgba(233,69,96,0.4); }

        .content { padding: 35px 40px; }

        .page-header { margin-bottom: 35px; }
        .page-header h2 { font-size: 26px; font-weight: 700; color: #1a1a2e; }
        .page-header h2 span { color: #e94560; }
        .page-header p { color: #888; font-size: 13px; margin-top: 5px; }

        .card-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 35px;
        }

        .card {
            background: white;
            padding: 25px 20px;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
            text-align: center;
            border-top: 4px solid transparent;
            transition: all 0.3s;
        }
        .card:hover { transform: translateY(-4px); box-shadow: 0 8px 30px rgba(0,0,0,0.1); }
        .card-1 { border-top-color: #6366f1; }
        .card-2 { border-top-color: #28a745; }
        .card-3 { border-top-color: #ff9800; }
        .card-4 { border-top-color: #e94560; }

        .card-icon {
            width: 50px; height: 50px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            margin: 0 auto 15px auto;
            font-size: 20px; font-weight: 700; color: white;
        }
        .icon-1 { background: linear-gradient(135deg, #6366f1, #4f46e5); }
        .icon-2 { background: linear-gradient(135deg, #28a745, #20c997); }
        .icon-3 { background: linear-gradient(135deg, #ff9800, #ff5722); }
        .icon-4 { background: linear-gradient(135deg, #e94560, #c62a47); }

        .card h3 { font-size: 13px; color: #888; font-weight: 500; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 10px; }
        .card p { font-size: 36px; font-weight: 700; color: #1a1a2e; }

        .section-title { font-size: 16px; font-weight: 600; color: #1a1a2e; margin-bottom: 15px; }

        .actions { display: flex; gap: 15px; flex-wrap: wrap; }
        .action-btn {
            display: inline-block;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s;
        }
        .action-btn-1 { background: linear-gradient(135deg, #28a745, #20c997); color: white; box-shadow: 0 4px 15px rgba(40,167,69,0.3); }
        .action-btn-1:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(40,167,69,0.4); }
        .action-btn-2 { background: linear-gradient(135deg, #6366f1, #4f46e5); color: white; box-shadow: 0 4px 15px rgba(99,102,241,0.3); }
        .action-btn-2:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(99,102,241,0.4); }
        .action-btn-3 { background: linear-gradient(135deg, #0f0c29, #302b63); color: white; box-shadow: 0 4px 15px rgba(15,12,41,0.3); }
        .action-btn-3:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(15,12,41,0.4); }
        .action-btn-4 { background: linear-gradient(135deg, #28a745, #20c997); color: white; box-shadow: 0 4px 15px rgba(40,167,69,0.3); }
        .action-btn-4:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(40,167,69,0.4); }
        .action-btn-5 { background: linear-gradient(135deg, #ff9800, #ff5722); color: white; box-shadow: 0 4px 15px rgba(255,152,0,0.3); }
        .action-btn-5:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(255,152,0,0.4); }
        .charts { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-top: 35px; }
        .chart-card { background: white; border-radius: 16px; padding: 25px; box-shadow: 0 4px 20px rgba(0,0,0,0.06); }
        .chart-card h4 { font-size: 14px; font-weight: 600; color: #1a1a2e; margin-bottom: 20px; }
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
        <h2>Admin <span>Dashboard</span></h2>
        <p>Overview of your FlexiShop platform</p>
    </div>

    <div class="card-container">
        <div class="card card-1">
            <div class="card-icon icon-1">U</div>
            <h3>Total Users</h3>
            <p>${totalUsers}</p>
        </div>
        <div class="card card-2">
            <div class="card-icon icon-2">P</div>
            <h3>Total Products</h3>
            <p>${totalProducts}</p>
        </div>
        <div class="card card-3">
            <div class="card-icon icon-3">!</div>
            <h3>Pending Products</h3>
            <p>${pendingProducts}</p>
        </div>
        <div class="card card-4">
            <div class="card-icon icon-4">O</div>
            <h3>Total Orders</h3>
            <p>${totalOrders}</p>
        </div>
    </div>

    <div class="section-title">Quick Actions</div>
    <div class="actions">
        <a class="action-btn action-btn-1" href="${pageContext.request.contextPath}/products/list">Manage Products</a>
        <a class="action-btn action-btn-2" href="${pageContext.request.contextPath}/orders/list">View Orders</a>
        <a class="action-btn action-btn-3" href="${pageContext.request.contextPath}/users/allUsers">Manage Users</a>
        <a class="action-btn action-btn-4" href="${pageContext.request.contextPath}/admin/exportOrders">Export Orders CSV</a>
        <a class="action-btn action-btn-5" href="${pageContext.request.contextPath}/admin/exportUsers">Export Users CSV</a>
        <a class="action-btn action-btn-2" href="${pageContext.request.contextPath}/admin/registerAdmin">Register Admin</a>
    </div>

    <div class="charts">
        <div class="chart-card">
            <h4>Orders by Status</h4>
            <canvas id="orderChart"></canvas>
        </div>
        <div class="chart-card">
            <h4>Products by Category</h4>
            <canvas id="categoryChart"></canvas>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    var orderLabels = [<c:forEach var="entry" items="${orderStatusMap}">'${entry.key}',</c:forEach>];
    var orderData = [<c:forEach var="entry" items="${orderStatusMap}">${entry.value},</c:forEach>];

    new Chart(document.getElementById('orderChart'), {
        type: 'doughnut',
        data: {
            labels: orderLabels,
            datasets: [{
                data: orderData,
                backgroundColor: ['#6366f1','#ff9800','#28a745','#e94560']
            }]
        },
        options: { plugins: { legend: { position: 'bottom' } } }
    });

    var catLabels = [<c:forEach var="entry" items="${categoryMap}">'${entry.key}',</c:forEach>];
    var catData = [<c:forEach var="entry" items="${categoryMap}">${entry.value},</c:forEach>];

    new Chart(document.getElementById('categoryChart'), {
        type: 'bar',
        data: {
            labels: catLabels,
            datasets: [{
                label: 'Products',
                data: catData,
                backgroundColor: '#6366f1',
                borderRadius: 6
            }]
        },
        options: { plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, ticks: { stepSize: 1 } } } }
    });
</script>
</body>
</html>
