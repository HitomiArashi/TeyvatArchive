<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Sign In - Teyvat Archive</title>
    <link rel="stylesheet" type="text/css" href="css/login.css">
</head>
<body>

    <div class="auth-container">
        <div class="auth-header">
            <h2>Welcome Back</h2>
            <p>Sign in to continue to Teyvat Archive</p>
        </div>

        <% 
            String error = (String) request.getAttribute("errorMessage");
            if (error != null) { 
        %>
            <div class="error-message">
                <%= error %>
            </div>
        <% } %>
        
        <% 
            String success = (String) request.getAttribute("successMessage");
            if (success != null) { 
        %>
            <div class="success-message">
                <%= success %>
            </div>
        <% } %>

        <form action="login" method="POST">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" required autocomplete="off" placeholder="Enter your username">
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required placeholder="Enter your password">
            </div>

            <button type="submit" class="btn-submit">Sign In</button>
        </form>

        <div class="auth-footer">
            New to the Archive? <a href="register">Create an account</a>
        </div>
    </div>

</body>
</html>