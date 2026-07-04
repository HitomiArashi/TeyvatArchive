<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Sign In - Teyvat Archive</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #121212; color: #e0e0e0; margin: 0; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .login-card { background: #1f1f1f; border: 2px solid #2c2c2c; border-radius: 8px; padding: 40px; width: 320px; box-shadow: 0 4px 15px rgba(0,0,0,0.5); }
        h2 { color: #f39c12; margin-top: 0; text-align: center; margin-bottom: 25px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; color: #bdc3c7; font-size: 14px; }
        input[type="text"], input[type="password"] { width: 100%; padding: 10px; background: #141414; border: 1px solid #2c2c2c; border-radius: 4px; color: #fff; box-sizing: border-box; font-size: 14px; }
        input[type="text"]:focus, input[type="password"]:focus { border-color: #f39c12; outline: none; }
        .btn-submit { background: #f39c12; color: #121212; border: none; padding: 12px; font-weight: bold; width: 100%; border-radius: 4px; cursor: pointer; font-size: 15px; margin-top: 10px; transition: 0.2s; }
        .btn-submit:hover { background: #e67e22; }
        .error-banner { background: #c0392b; color: white; padding: 10px; border-radius: 4px; font-size: 13px; text-align: center; margin-bottom: 20px; }
        .back-link { display: block; text-align: center; margin-top: 20px; color: #3498db; text-decoration: none; font-size: 13px; }
        .back-link:hover { text-decoration: underline; }
    </style>
</head>
<body>

    <div class="login-card">
        <h2>Archive Access</h2>

        <% 
            String errorMsg = (String) request.getAttribute("error");
            if (errorMsg != null) { 
        %>
            <div class="error-banner">
                ❌ <%= errorMsg %>
            </div>
        <% } %>

        <form action="login" method="POST">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" placeholder="Enter traveler handle..." required />
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter password..." required />
            </div>

            <button type="submit" class="btn-submit">Authenticate</button>
        </form>

        <a href="home" class="back-link">← Back to Dashboard</a>
    </div>

</body>
</html>