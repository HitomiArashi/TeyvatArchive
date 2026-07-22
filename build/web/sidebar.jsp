<%@page pageEncoding="UTF-8"%>
<%
    // Lấy đường dẫn hiện tại của trang web (VD: /GenshinAssignment/characters)
    String currentURI = request.getRequestURI();
    // Lấy tham số type (để phân biệt giữa Home thường và Manage Account)
    String typeParam = request.getParameter("type");
    
    // Đặt cờ boolean để xác định trang đang đứng
    boolean isHome = currentURI.contains("home") && !"account".equals(typeParam);
    boolean isCharacters = currentURI.contains("characters") || currentURI.contains("character-detail");
    boolean isWeapons = currentURI.contains("weapons");
    boolean isArtifacts = currentURI.contains("artifacts");
    boolean isEnemies = currentURI.contains("enemies");
    boolean isManageAccount = "account".equals(typeParam);
%>

<div class="sidebar">
    <div class="sidebar-logo">
        <h1>TEYVAT ARCHIVE</h1>
    </div>
    
    <ul class="sidebar-menu">
        <li><a href="home" class="<%= isHome ? "active" : "" %>">🏠 Home</a></li>
        <li><a href="characters" class="<%= isCharacters ? "active" : "" %>">👤 Characters</a></li>
        <li><a href="weapons" class="<%= isWeapons ? "active" : "" %>">⚔️ Weapons</a></li>
        <li><a href="artifacts" class="<%= isArtifacts ? "active" : "" %>">🏆 Artifacts</a></li>
        <li><a href="enemies" class="<%= isEnemies ? "active" : "" %>">👾 Enemies</a></li>

        <% 
            model.Account currentAcc = (model.Account) session.getAttribute("currentUser");
            if (currentAcc != null) {
                String role = currentAcc.getRole();
                if ("Admin".equalsIgnoreCase(role) || "Moderator".equalsIgnoreCase(role) || "Host".equalsIgnoreCase(role)) {
        %>
            <li class="sidebar-section-title">
                System Panel
            </li>
            <li>
                <a href="home?type=account" class="admin-link <%= isManageAccount ? "active-admin" : "" %>">⚙️ Manage Accounts</a>
            </li>
        <% 
                }
            } 
        %>
    </ul>
</div>