<%@page import="java.util.List"%>
<%@page import="model.Character"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.io.File"%>
<%!
    public String getDynamicImage(ServletContext context, String folderPath, String baseName) {
        String realPath = context.getRealPath(folderPath);
        if (realPath != null) {
            File dir = new File(realPath);
            if (dir.exists() && dir.isDirectory()) {
                File[] files = dir.listFiles((d, name) -> name.startsWith(baseName + "."));
                if (files != null && files.length > 0) {
                    return folderPath + files[0].getName();
                }
            }
        }
        return folderPath + baseName + ".png"; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Characters - Teyvat Archive</title>
    <link rel="stylesheet" type="text/css" href="css/layout.css">
    <link rel="stylesheet" type="text/css" href="css/characters.css">
</head>
<body>

    <jsp:include page="sidebar.jsp" />

    <div class="main-container">
        <jsp:include page="topbar.jsp" />
        
        <div class="main-content">
            <% 
                model.Account currentAcc = (model.Account) session.getAttribute("currentUser");
                boolean canManage = false;
                if (currentAcc != null) {
                    String role = currentAcc.getRole();
                    if ("Admin".equalsIgnoreCase(role) || "Moderator".equalsIgnoreCase(role) || "Host".equalsIgnoreCase(role)) {
                        canManage = true;
                    }
                }
            %>

            <div class="page-header">
                <h2 class="page-title">Playable Characters</h2>
                
                <% if (canManage) { %>
                <div class="action-buttons">
                    <button type="button" class="btn-add" onclick="window.location.href='addCharacter'">+ Add New</button>
                    <!-- Chữ style="display: none;" đã được xử lý bởi class .btn-delete-bulk trong CSS -->
                    <button type="submit" form="bulkDeleteform" class="btn-delete-bulk" id="deleteBulkBtn">
                        🗑️ Delete Selected
                    </button>
                </div>
                <% } %>
            </div>

            <!-- Form bọc trọn phần lưới hiển thị nhân vật -->
            <form action="deleteCharacter" method="POST" id="bulkDeleteform" onsubmit="return confirmBulkDelete(event)">
                <div class="character-grid">
                    <% 
                        List<Character> charList = (List<Character>) request.getAttribute("characterList");
                        
                        if (charList != null && !charList.isEmpty()) {
                            for (Character c : charList) {
                                String rarityClass = (c.getRarity() == 5) ? "rarity-5" : "rarity-4";
                                String slugId = c.getCharacterId(); 
                    %>
                    
                    <a href="character-detail?id=<%= slugId %>" class="char-card <%= rarityClass %>">
                        <% if (canManage) { %>
                        <div class="delete-wrapper">
                            <input type="checkbox" name="deleteIds" value="<%= slugId %>"
                                   class="delete-checkbox"
                                   onclick="event.stopPropagation(); toggleDeleteButton();">
                        </div>
                        <% } %>

                        <!-- Sử dụng class thay cho style nội tuyến -->
                        <div class="char-avatar-container">
                            <!-- 1. Ảnh Avatar -->
                            <img src="${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), "avatar") %>" 
                                 alt="<%= c.getName() %>"
                                 onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/unknown-avatar.png';">
                                 
                            <!-- 2. Icon Vision -->
                            <% if (c.getElement() != null && !c.getElement().equalsIgnoreCase("unknown")) { %>
                                <img src="${pageContext.request.contextPath}/images/elements/<%= c.getElement().toLowerCase() %>.png" 
                                     class="vision-icon"
                                     onerror="this.style.display='none';">
                            <% } %>
                        </div>

                        <div class="char-info">
                            <h3 class="char-name"><%= c.getName() %></h3>
                        </div>
                    </a>
                    
                    <% 
                            }
                        } else {
                    %>
                        <p class="empty-message">No characters found in the database.</p>
                    <% } %>
                </div>
            </form>
        </div>

        <script>
            function toggleDeleteButton() {
                const checkboxes = document.querySelectorAll('.delete-checkbox');
                const btnDelete = document.getElementById('deleteBulkBtn');
                if (!btnDelete) return;
                
                let isChecked = Array.from(checkboxes).some(cb => cb.checked);
                btnDelete.style.display = isChecked ? 'block' : 'none';
            }

            function confirmBulkDelete(event) {
                const selectedCheckboxes = document.querySelectorAll('input[name="deleteIds"]:checked');
                const count = selectedCheckboxes.length;

                if (count === 0) {
                    alert("Please select at least one profile to delete!");
                    event.preventDefault();
                    return false;
                }

                // Chuyển câu hỏi xác nhận sang tiếng Anh để đồng bộ ngữ cảnh quốc tế của code
                if (!confirm(`Are you sure you want to permanently delete ${count} selected profile(s)?`)) {
                    event.preventDefault();
                    return false;
                }

                return true;
            }
        </script>
    </div>

</body>
</html>