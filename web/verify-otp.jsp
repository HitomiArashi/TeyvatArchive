<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Verify OTP - Teyvat Archive</title>
    <link rel="stylesheet" type="text/css" href="css/verify-otp.css">
</head>
<body>

    <div class="auth-container">
        <div class="auth-header">
            <h2>Email Verification</h2>
            <p>We've sent a 6-digit verification code to your email address. Please enter it below.</p>
        </div>

        <% 
            String error = (String) request.getAttribute("errorMessage");
            if (error != null) { 
        %>
            <div class="error-message">
                <%= error %>
            </div>
        <% } %>

        <form action="verify-otp" method="POST">
            <input type="text" name="otpCode" class="otp-input" 
                   required maxlength="6" pattern="\d{6}" 
                   placeholder="------" autocomplete="off">
                   
            <button type="submit" class="btn-submit">Verify Account</button>
        </form>

        <div class="auth-footer">
            <a href="register">Cancel Registration</a>
        </div>
    </div>

</body>
</html>