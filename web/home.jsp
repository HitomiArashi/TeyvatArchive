<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Home - Teyvat Archive</title>
    <link rel="stylesheet" type="text/css" href="css/layout.css">
    
    <style>
        .welcome-banner {
            background: linear-gradient(135deg, #2c3e50, #34495e);
            padding: 40px;
            border-radius: 12px;
            margin-bottom: 40px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.3);
        }
        .welcome-banner h2 {
            margin: 0 0 10px 0;
            color: #f1c40f;
            font-size: 32px;
        }
        .section-title {
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
            margin-bottom: 20px;
            color: #ecf0f1;
        }
    </style>
</head>
<body>

    <jsp:include page="sidebar.jsp" />

    <div class="main-container">
        
        <jsp:include page="topbar.jsp" />
        
        <div class="main-content">
            <% 
                String displayType = request.getParameter("type");
                if ("account".equals(displayType)) { 
            %>
                <jsp:include page="manageAccount.jsp" />
            <% } else { %>
                <div class="welcome-banner">
                    <h2>Welcome to the Teyvat Archive</h2>
                    <p>Your ultimate database for Characters, Weapons, Artifacts, and Enemies.</p>
                </div>

                <div class="latest-updates">
                    <h3 class="section-title">✨ Latest Added Characters (Version 4.6)</h3>
                    <div style="padding: 20px; background-color: #1e1e1e; border-radius: 8px; color: #7f8c8d;">
                        [Data from Backend will be loaded here...]
                    </div>
                </div>
            <% } %>
        </div>
        
    </div>

</body>
</html>