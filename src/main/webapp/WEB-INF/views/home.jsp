<html>
<head>
    <title>FlexiShop - Welcome</title>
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
            overflow: hidden;
        }
        body::before {
            content: '';
            position: fixed;
            width: 500px; height: 500px;
            background: radial-gradient(circle, rgba(233,69,96,0.15), transparent 70%);
            top: -100px; left: -100px;
            border-radius: 50%;
            animation: pulse 6s ease-in-out infinite;
        }
        body::after {
            content: '';
            position: fixed;
            width: 400px; height: 400px;
            background: radial-gradient(circle, rgba(99,102,241,0.15), transparent 70%);
            bottom: -100px; right: -100px;
            border-radius: 50%;
            animation: pulse 8s ease-in-out infinite reverse;
        }
        @keyframes pulse {
            0%, 100% { transform: scale(1); opacity: 0.5; }
            50% { transform: scale(1.2); opacity: 1; }
        }
        .wrapper {
            display: flex;
            width: 820px;
            min-height: 500px;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 30px 80px rgba(0,0,0,0.6);
            z-index: 1;
        }
        .left-panel {
            flex: 1;
            background: linear-gradient(135deg, #e94560, #6366f1);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 50px 40px;
            text-align: center;
        }
        .left-panel .logo { font-size: 42px; font-weight: 700; color: white; letter-spacing: 3px; margin-bottom: 15px; }
        .left-panel .tagline { color: rgba(255,255,255,0.85); font-size: 15px; font-weight: 300; line-height: 1.7; }
        .left-panel .circles { margin-top: 40px; display: flex; gap: 10px; justify-content: center; }
        .left-panel .circles span { width: 10px; height: 10px; border-radius: 50%; background: rgba(255,255,255,0.4); }
        .left-panel .circles span:nth-child(2) { background: white; }
        .right-panel {
            flex: 1;
            background: rgba(255,255,255,0.04);
            backdrop-filter: blur(20px);
            border-left: 1px solid rgba(255,255,255,0.08);
            padding: 50px 45px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        h2 { color: white; font-size: 24px; font-weight: 600; margin-bottom: 8px; }
        .subtitle { color: rgba(255,255,255,0.45); font-size: 13px; margin-bottom: 30px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-size: 12px; font-weight: 600; color: rgba(255,255,255,0.6); margin-bottom: 8px; text-transform: uppercase; letter-spacing: 1px; }
        input[type="text"], input[type="password"] {
            width: 100%; padding: 13px 16px;
            border-radius: 10px;
            border: 1.5px solid rgba(255,255,255,0.1);
            background: rgba(255,255,255,0.06);
            color: white; font-size: 14px;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s;
        }
        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #e94560; outline: none;
            background: rgba(255,255,255,0.1);
            box-shadow: 0 0 0 4px rgba(233,69,96,0.15);
        }
        input[type="text"]::placeholder, input[type="password"]::placeholder { color: rgba(255,255,255,0.25); }
        .login-btn {
            width: 100%; padding: 14px;
            background: linear-gradient(135deg, #e94560, #6366f1);
            border: none; color: white;
            border-radius: 10px; cursor: pointer;
            font-size: 15px; font-weight: 600;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s; margin-top: 5px;
        }
        .login-btn:hover { opacity: 0.9; transform: translateY(-2px); box-shadow: 0 8px 25px rgba(233,69,96,0.4); }
        .link-btn {
            display: block; margin-top: 18px;
            text-align: center;
            color: rgba(255,255,255,0.5);
            font-size: 13px; cursor: pointer;
            transition: color 0.3s;
        }
        .link-btn:hover { color: white; }
        .btn {
            display: block; padding: 14px;
            margin: 10px 0; text-decoration: none;
            border-radius: 10px; color: white;
            font-weight: 600; font-size: 14px;
            text-align: center;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s;
        }
        .user-btn { background: linear-gradient(135deg, #28a745, #20c997); }
        .user-btn:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(40,167,69,0.4); }
        .supplier-btn { background: linear-gradient(135deg, #ff9800, #ff5722); }
        .supplier-btn:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(255,152,0,0.4); }
        .back-btn {
            margin-top: 15px; text-align: center;
            color: rgba(255,255,255,0.4); cursor: pointer;
            font-size: 13px; transition: color 0.3s;
        }
        .back-btn:hover { color: white; }
    </style>
</head>
<body>
<div class="wrapper">
    <div class="left-panel">
        <div class="logo">FlexiShop</div>
        <div class="tagline">Your complete e-commerce<br/>management platform.<br/>Manage products, orders<br/>and suppliers with ease.</div>
        <div class="circles"><span></span><span></span><span></span></div>
    </div>
    <div class="right-panel">

        <!-- LOGIN SECTION -->
        <div id="loginSection">
            <h2>Welcome Back</h2>
            <p class="subtitle">Sign in to your account to continue</p>
            <form action="${pageContext.request.contextPath}/users/login" method="post">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="text" name="email" placeholder="you@example.com"/>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter your password"/>
                </div>
                <input class="login-btn" type="submit" value="Sign In"/>
            </form>
            <a class="link-btn">Don't have an account? Click here to Register</a>
        </div>

        <!-- REGISTER OPTIONS -->
        <div id="registerSection" style="display:none;">
            <h2>Create Account</h2>
            <p class="subtitle">Choose your account type to get started</p>
            <a class="btn user-btn" href="${pageContext.request.contextPath}/users/registerUser">Register as User</a>
            <a class="btn supplier-btn" href="${pageContext.request.contextPath}/users/registerSupplier">Register as Supplier</a>
            <div class="back-btn">Back to Login</div>
        </div>

    </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
    $(document).ready(function() {
        $(".link-btn").click(function() {
            $("#loginSection").fadeOut(200, function() {
                $("#registerSection").fadeIn(200);
            });
        });
        $(".back-btn").click(function() {
            $("#registerSection").fadeOut(200, function() {
                $("#loginSection").fadeIn(200);
            });
        });
    });
</script>
</body>
</html>
