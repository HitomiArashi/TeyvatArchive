<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Sign Up - Teyvat Archive</title>
    <link rel="stylesheet" type="text/css" href="css/register.css">
</head>
<body>

    <div class="auth-container">
        <div class="auth-header">
            <h2>Join the Archive</h2>
            <p>Create a new viewer account</p>
        </div>

        <% 
            String error = (String) request.getAttribute("errorMessage");
            if (error != null) { 
        %>
            <div class="error-message">
                <%= error %>
            </div>
        <% } %>

        <form action="register" method="POST">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" required autocomplete="off" placeholder="Enter a unique username">
            </div>
            
            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" required autocomplete="off" placeholder="e.g., traveler@teyvat.com">
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required placeholder="Create a strong password">
            </div>

            <div class="form-group">
                <label>Confirm Password</label>
                <input type="password" name="rePassword" required placeholder="Type password again">
            </div>

            <button type="submit" class="btn-submit">Sign Up</button>
        </form>

        <div class="auth-footer">
            Already have an account? <a href="login">Sign In here</a>
        </div>
    </div>

</body>
</html>