<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>FlexiShop - My Profile</title>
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
        .content { padding: 35px 40px; max-width: 600px; margin: 0 auto; }
        .page-header { margin-bottom: 30px; }
        .page-header h2 { font-size: 26px; font-weight: 700; color: #1a1a2e; }
        .page-header h2 span { color: #e94560; }
        .card { background: white; border-radius: 16px; padding: 35px; box-shadow: 0 4px 25px rgba(0,0,0,0.07); margin-bottom: 25px; }
        .card h3 { font-size: 16px; font-weight: 600; color: #1a1a2e; margin-bottom: 20px; padding-bottom: 12px; border-bottom: 1px solid #f0f2f5; }
        .form-group { margin-bottom: 18px; }
        label { display: block; font-size: 12px; font-weight: 600; color: #888; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 1px; }
        input[type="text"], input[type="password"] { width: 100%; padding: 11px 14px; border-radius: 10px; border: 1.5px solid #e0e0e0; font-size: 14px; font-family: 'Poppins', sans-serif; color: #333; transition: all 0.3s; }
        input[type="text"]:focus, input[type="password"]:focus { border-color: #6366f1; outline: none; box-shadow: 0 0 0 4px rgba(99,102,241,0.1); }
        input[type="text"]:read-only { background: #f5f6fa; color: #888; cursor: not-allowed; }
        .btn-submit { padding: 12px 28px; background: linear-gradient(135deg, #6366f1, #4f46e5); color: white; border: none; border-radius: 10px; font-size: 14px; font-weight: 600; font-family: 'Poppins', sans-serif; cursor: pointer; transition: all 0.3s; }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(99,102,241,0.4); }
        .btn-back { display: inline-block; padding: 10px 20px; background: white; color: #333; border: 1.5px solid #e0e0e0; border-radius: 10px; text-decoration: none; font-size: 13px; font-weight: 600; margin-bottom: 20px; }
        .alert-success { background: #d4edda; color: #155724; padding: 12px 16px; border-radius: 10px; font-size: 13px; margin-bottom: 20px; }
        .alert-error { background: #f8d7da; color: #721c24; padding: 12px 16px; border-radius: 10px; font-size: 13px; margin-bottom: 20px; }
        .badge { display: inline-block; padding: 4px 14px; border-radius: 20px; font-size: 12px; font-weight: 600; background: linear-gradient(135deg, #6366f1, #4f46e5); color: white; margin-left: 10px; vertical-align: middle; }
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
    <a class="btn-back" href="${pageContext.request.contextPath}/products/list">← Back</a>
    <div class="page-header">
        <h2>My <span>Profile</span> <span class="badge">${user.role}</span></h2>
    </div>

    <c:if test="${not empty success}">
        <div class="alert-success">${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert-error">${error}</div>
    </c:if>

    <div class="card">
        <h3>Profile Details</h3>
        <form action="${pageContext.request.contextPath}/users/profile/update" method="post">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" value="${user.name}" required/>
            </div>
            <div class="form-group">
                <label>Email Address</label>
                <input type="text" value="${user.email}" readonly/>
            </div>
            <div class="form-group">
                <label>Current Password</label>
                <input type="password" name="currentPassword" placeholder="Enter current password" required/>
            </div>
            <div class="form-group">
                <label>New Password <span style="color:#aaa;font-size:11px;">(leave blank to keep current)</span></label>
                <input type="password" name="newPassword" placeholder="Enter new password"/>
            </div>
            <button type="submit" class="btn-submit">Update Profile</button>
        </form>
    </div>
</div>
</body>
</html>
