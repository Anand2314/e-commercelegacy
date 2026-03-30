<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>FlexiShop - Supplier Registration</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            display: flex;
            background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
            justify-content: center;
            align-items: center;
        }
        body::before {
            content: '';
            position: fixed;
            width: 400px; height: 400px;
            background: radial-gradient(circle, rgba(255,152,0,0.15), transparent 70%);
            top: -80px; left: -80px;
            border-radius: 50%;
            animation: pulse 6s ease-in-out infinite;
        }
        @keyframes pulse {
            0%, 100% { transform: scale(1); opacity: 0.5; }
            50% { transform: scale(1.2); opacity: 1; }
        }
        .container {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 50px 45px;
            border-radius: 24px;
            width: 420px;
            box-shadow: 0 30px 80px rgba(0,0,0,0.5);
            z-index: 1;
        }
        .brand { text-align: center; margin-bottom: 30px; }
        .brand h1 { font-size: 30px; font-weight: 700; background: linear-gradient(135deg, #ff9800, #ff5722); -webkit-background-clip: text; -webkit-text-fill-color: transparent; letter-spacing: 2px; }
        .brand p { color: rgba(255,255,255,0.4); font-size: 13px; margin-top: 5px; }
        h2 { color: white; font-size: 22px; font-weight: 600; margin-bottom: 5px; }
        .subtitle { color: rgba(255,255,255,0.4); font-size: 13px; margin-bottom: 30px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-size: 12px; font-weight: 600; color: rgba(255,255,255,0.6); margin-bottom: 8px; text-transform: uppercase; letter-spacing: 1px; }
        input[type="text"] {
            width: 100%; padding: 13px 16px;
            border-radius: 10px;
            border: 1.5px solid rgba(255,255,255,0.1);
            background: rgba(255,255,255,0.06);
            color: white; font-size: 14px;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s;
        }
        input[type="text"]:focus {
            border-color: #ff9800; outline: none;
            background: rgba(255,255,255,0.1);
            box-shadow: 0 0 0 4px rgba(255,152,0,0.15);
        }
        input[type="text"]::placeholder { color: rgba(255,255,255,0.25); }
        input[type="submit"] {
            width: 100%; padding: 14px;
            background: linear-gradient(135deg, #ff9800, #ff5722);
            border: none; color: white;
            border-radius: 10px; cursor: pointer;
            font-size: 15px; font-weight: 600;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s; margin-top: 5px;
        }
        input[type="submit"]:hover { opacity: 0.9; transform: translateY(-2px); box-shadow: 0 8px 25px rgba(255,152,0,0.4); }
    </style>
</head>
<body>
<div class="container">
    <div class="brand">
        <h1>FlexiShop</h1>
        <p>E-Commerce Management Platform</p>
    </div>
    <h2>Supplier Registration</h2>
    <p class="subtitle">Join as a supplier and start selling</p>
    <form action="${pageContext.request.contextPath}/users/saveSupplier" method="post">
        <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="name" placeholder="Enter your name"/>
        </div>
        <div class="form-group">
            <label>Email Address</label>
            <input type="text" name="email" placeholder="you@example.com"/>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" id="password" placeholder="Create a password"/>
        </div>
        <div class="form-group">
            <label>Confirm Password</label>
            <input type="password" id="confirmPassword" placeholder="Re-enter your password"/>
        </div>
        <p id="matchError" style="color:#e94560;font-size:13px;margin-bottom:15px;text-align:center;display:none;">Passwords do not match</p>
        <c:if test="${not empty error}">
            <p style="color:#e94560;font-size:13px;margin-bottom:15px;text-align:center;">${error}</p>
        </c:if>
        <input type="submit" value="Register as Supplier →" onclick="return validatePasswords()"/>
    </form>
</div>
<script>
function validatePasswords() {
    var p = document.getElementById('password').value;
    var cp = document.getElementById('confirmPassword').value;
    if (p !== cp) {
        document.getElementById('matchError').style.display = 'block';
        return false;
    }
    return true;
}
</script>
</body>
</html>
