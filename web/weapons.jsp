<%@page import="java.util.List"%>
<%@page import="model.Weapon"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Weapons - Teyvat Archive</title>
    <link rel="stylesheet" type="text/css" href="css/layout.css">
    <link rel="stylesheet" type="text/css" href="css/weapons.css"> 
</head>
<body>

    <jsp:include page="sidebar.jsp" />

    <div class="main-container">
        <jsp:include page="topbar.jsp" />
        
        <div class="main-content">
            <% 
                // Kiểm tra quyền Admin/Mod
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
                <h2 class="page-title">Weapons Archive</h2>
                
                <% if (canManage) { %>
                <div class="action-buttons">
                    <button type="button" class="btn-add" onclick="window.location.href='addWeapon'">+ Add New Weapon</button>
                    <!-- Nút xóa hàng loạt (Mặc định ẩn) -->
                    <!-- Chuyển thành type="submit" và liên kết với form -->
                    <button type="submit" form="bulkDeleteForm" class="btn-delete-bulk" id="deleteBulkBtn">
                        🗑️ Delete Selected
                    </button>
                </div>
                <% } %>
            </div>

            <!-- BỌC TOÀN BỘ GRID BẰNG FORM ĐỂ SUBMIT CHECKBOX -->
            <form action="deleteWeapon" method="POST" id="bulkDeleteForm" onsubmit="return confirmBulkDelete(event)">
                <div class="weapon-grid">
                    <% 
                        List<Weapon> weaponList = (List<Weapon>) request.getAttribute("weaponList");
                        
                        if (weaponList != null && !weaponList.isEmpty()) {
                            for (Weapon w : weaponList) {
                                // Tự động map viền màu theo số sao (từ 1 đến 5)
                                String rarityClass = "rarity-" + w.getRarity(); 
                    %>
                    
                    <a href="weapon-detail?id=<%= w.getWeaponId() %>" class="weapon-card <%= rarityClass %>">
                        
                        <% if (canManage) { %>
                        <div class="delete-wrapper">
                            <!-- Xóa bỏ preventDefault ở div, thêm stopPropagation vào thẳng checkbox -->
                            <input type="checkbox" name="deleteIds" value="<%= w.getWeaponId() %>"
                                   class="delete-checkbox"
                                   onclick="event.stopPropagation(); toggleDeleteButton();">
                        </div>
                        <% } %>

                        <!-- Khối chứa ảnh vũ khí -->
                        <div style="position: relative; width: 100%; height: 100%; min-height: 150px; background-color: #2c3e50; border-radius: 8px 8px 0 0; overflow: hidden; display: flex; justify-content: center; align-items: center; padding: 15px;">
                            <img src="${pageContext.request.contextPath}<%= (w.getImageUrl() != null && !w.getImageUrl().isEmpty()) ? w.getImageUrl() : "/images/unknown-weapon.png" %>" 
                                 alt="<%= w.getName() %>"
                                 style="width: 100%; height: 100%; object-fit: contain;" 
                                 onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/unknown-weapon.png';">
                        </div>

                        <!-- Khối chứa thông tin -->
                        <div class="weapon-info">
                            <h3 class="weapon-name"><%= w.getName() %></h3>
                        </div>
                    </a>
                    
                    <% 
                            }
                        } else {
                    %>
                        <p style="color: #7f8c8d;">No weapons found in the database.</p>
                    <% } %>
                </div>
            </form>
            
        </div>
    </div>

    <!-- JAVASCRIPT XỬ LÝ CHECKBOX VÀ XÓA -->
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

            if (!confirm(`Are you sure you want to permanently delete ${count} selected profile(s)?`)) {
                event.preventDefault();
                return false;
            }

            return true;
        }
    </script>
</body>
</html>