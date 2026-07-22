<%@page pageEncoding="UTF-8"%>
<div class="topbar">
    <div class="topbar-search">
        <input type="text" placeholder="Search Characters, Weapons...">
    </div>
    
    <div class="topbar-actions">
        <div class="lang-switch" title="Change Language">
            🌐 English ▼
        </div>
        
        <div class="auth-section">
            <% 
                model.Account user = (model.Account) session.getAttribute("currentUser");
                if (user != null) { 
            %>
                <span class="user-greeting">Hi, <strong><%= user.getUsername() %></strong></span>
                <a href="logout" class="logout-btn">Sign Out</a>
            <% } else { %>
                <a href="login" class="login-btn">Log In</a>
                <a href="register" class="signup-btn">Sign Up</a>
            <% } %>
        </div>
    </div>
</div>