<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>FlexiShop - Register Admin</title>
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
        .content { padding: 35px 40px; display: flex; justify-content: center; }
        .form-card {
            background: white; border-radius: 16px;
            padding: 40px 45px; width: 460px;
            box-shadow: 0 4px 25px rgba(0,0,0,0.07);
        }
        .form-card h2 { font-size: 22px; font-weight: 700; color: #1a1a2e; margin-bottom: 5px; }
        .form-card h2 span { color: #e94560; }
        .subtitle { color: #888; font-size: 13px; margin-bottom: 30px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-size: 12px; font-weight: 600; color: #555; margin-bottom: 7px; text-transform: uppercase; letter-spacing: 0.5px; }
        input[type="text"], input[type="password"] {
            width: 100%; padding: 12px 15px;
            border-radius: 10px; border: 1.5px solid #e0e0e0;
            font-size: 14px; font-family: 'Poppins', sans-serif;
            color: #333; transition: all 0.3s;
        }
        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #e94560; outline: none;
            box-shadow: 0 0 0 3px rgba(233,69,96,0.1);
        }
        input[type="submit"] {
            width: 100%; padding: 13px;
            background: linear-gradient(135deg, #e94560, #6366f1);
            border: none; color: white; border-radius: 10px;
            cursor: pointer; font-size: 15px; font-weight: 600;
            font-family: 'Poppins', sans-serif; transition: all 0.3s; margin-top: 5px;
        }
        input[type="submit"]:hover { opacity: 0.9; transform: translateY(-2px); box-shadow: 0 8px 25px rgba(233,69,96,0.3); }
        .error { color: #e94560; font-size: 13px; background: rgba(233,69,96,0.08); padding: 10px; border-radius: 8px; margin-bottom: 15px; }
        .back-link { display: block; text-align: center; margin-top: 20px; color: #888; font-size: 13px; text-decoration: none; }
        .back-link:hover { color: #1a1a2e; }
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
    <div class="form-card">
        <h2>Register <span>Admin</span></h2>
        <p class="subtitle">Create a new admin account</p>

        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/saveAdmin" method="post">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" placeholder="Enter admin name"/>
            </div>
            <div class="form-group">
                <label>Email Address</label>
                <input type="text" name="email" placeholder="Enter email"/>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter password"/>
            </div>
            <input type="submit" value="Create Admin"/>
        </form>

        <a class="back-link" href="${pageContext.request.contextPath}/admin/dashboard">Back to Dashboard</a>
    </div>
</div>

</body>
</html>
