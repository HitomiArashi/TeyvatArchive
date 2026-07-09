<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Character"%>
<%@page import="model.Constellation"%>
<%@page import="model.Account"%>
<%
    // Lấy thông tin session để giữ trạng thái sidebar
    Account currentUser = (Account) session.getAttribute("user");
    String activeType = "character"; 
    boolean isMod = false;
    if (currentUser != null && ("Modernator".equals(currentUser.getRole()) || "Admin".equals(currentUser.getRole()))) {
        isMod = true;
    }
    
    // Nhận đối tượng nhân vật từ DetailServlet chuyển sang
    Character c = (Character) request.getAttribute("chosenChar");
    String elementAttribute = (c != null && c.getElement() != null) ? c.getElement().trim().toLowerCase() : "default";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= (c != null) ? c.getName() + " - Teyvat Archive" : "Not Found" %></title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/characterDetail.css">
</head>
<body>

    <header>
        <h1>Teyvat Archive</h1>
        <div>
            <% if (currentUser != null) { %>
                <span>Welcome, <strong><%= currentUser.getUsername() %></strong> (<%= currentUser.getRole() %>)</span> | 
                <a href="logout" style="color: #e74c3c; text-decoration: none; margin-left: 10px;">Logout</a>
            <% } else { %>
                <a href="login" style="color: #3498db; text-decoration: none; font-weight: bold;">Sign In</a>
            <% } %>
        </div>
    </header>

    <div class="wrapper">
        
        <nav class="sidebar">
            <a href="home?type=character" class="<%= "character".equals(activeType) ? "active" : "" %>">👥 Characters</a>
            <a href="home?type=weapon" class="<%= "weapon".equals(activeType) ? "active" : "" %>">⚔️ Weapons</a>
            <a href="home?type=artifact" class="<%= "artifact".equals(activeType) ? "active" : "" %>">👑 Artifact Sets</a>
            <a href="home?type=enemy" class="<%= "enemy".equals(activeType) ? "active" : "" %>">👹 Enemies</a>
            <% if (isMod) { %>
                <a href="home?type=account" class="sidebar-link <%= "account".equals(activeType) ? "active" : "" %>">👥 Account Management</a>
            <% } %>
        </nav>

        <main class="main-content">
            
            <% if (c != null) { %>
                <div class="wiki-container" data-element="<%= elementAttribute %>">
                    
                    <div class="wiki-left-panel">
                        <div class="wiki-avatar-box">
                            <img class="wiki-avatar" src="<%= c.getImageUrl() %>" alt="<%= c.getName() %>">
                        </div>
                        <div class="wiki-left-panel-info">
                            <div class="wiki-rarity">
                                <% for(int i=0; i < c.getRarity(); i++) { %>★<% } %>
                            </div>
                            <h1 style="color: #fff; margin: 10px 0;"><%= c.getName() %></h1>
                        </div>
                    </div>

                    <div class="wiki-right-panel">
                        
                        <div class="wiki-card-block">
                            <div class="wiki-badge-row">
                                <span class="wiki-badge badge-element"><%= c.getElement() %></span>
                                <span class="wiki-badge badge-weapon"><%= c.getWeaponType() %></span>
                            </div>
                            <h3 class="wiki-section-title">Mô tả nhân vật(Description)</h3>
                            <p class="desc-text">
                                <% 
                                    if (c.getDescription() != null && !c.getDescription().trim().isEmpty()) { 
                                %>
                                        <%= c.getDescription() %>
                                <% 
                                    } else { 
                                %>
                                        <span style="color: #8a8894; font-style: italic;">Chưa có thông tin mô tả chi tiết cho nhân vật này.</span>
                                <% 
                                    } 
                                %>
                            </p>
                        </div>

                        <div class="wiki-card-block">
                            <h3 class="wiki-section-title">Hệ Thống Cung Mệnh (Constellations)</h3>
                            <div class="const-grid">
                                <% 
                                    if (c.getConstellations() != null && !c.getConstellations().isEmpty()) {
                                        for (Constellation con : c.getConstellations()) {
                                %>
                                            <div class="const-row">
                                                <div class="const-num-box">C<%= con.getNumber() %></div>
                                                <div class="const-detail">
                                                    <h4><%= con.getName() %></h4>
                                                    <p><%= con.getDescription() %></p>
                                                </div>
                                            </div>
                                <% 
                                        }
                                    } else {
                                %>
                                        <p style="color: #8a8894; font-style: italic; margin: 0;">Dữ liệu cung mệnh hiện chưa khả dụng.</p>
                                <%  } %>
                            </div>
                        </div>

                    </div> </div> <% } else { %>
                <div style="padding: 40px; text-align: center; background: #1a1921; border-radius: 12px; border: 1px solid rgba(255,255,255,0.08);">
                    <h3 style="color: #ff4e50; margin: 0;">Không tìm thấy thông tin nhân vật yêu cầu!</h3>
                </div>
            <% } %>
        </main>
        
    </div> </body>
</html>