<%@page import="java.util.List"%>
<%@page import="model.Account"%>
<%@page import="dao.AccountDAO"%>
<%@page pageEncoding="UTF-8"%>
<link rel="stylesheet" type="text/css" href="css/manageAccount.css">

<%! 
    // Hàm hỗ trợ để tính cấp bậc quyền hạn (Rank)
    int getRank(String role) {
        if ("Admin".equalsIgnoreCase(role) || "Host".equalsIgnoreCase(role)) return 3;
        if ("Moderator".equalsIgnoreCase(role)) return 2;
        return 1; // Viewer
    }
%>

<%
    // Lấy thông tin người đang thao tác
    Account currentUser = (Account) session.getAttribute("currentUser");
    int currentRank = (currentUser != null) ? getRank(currentUser.getRole()) : 0;
%>

<div class="admin-panel">
    <div class="admin-header">
        <h2 class="admin-title">System Panel: Account Management</h2>
    </div>
    
    <table class="data-table">
        <thead>
            <tr>
                <th>Username</th>
                <th>Role</th>
                <th>Password</th>
                <th>Ban</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                AccountDAO dao = new AccountDAO();
                List<Account> accountList = dao.getAllAccounts();
                
                for (Account acc : accountList) {
                    int targetRank = getRank(acc.getRole());
                    boolean isBanned = acc.getBanUntil() != null && acc.getBanUntil().after(new java.util.Date());
                    // Biến check xem người dùng hiện tại có quyền xử lý dòng này không
                    boolean canManage = currentRank > targetRank;
            %>
            <tr>
                <td style="font-weight: bold; color: #ecf0f1;"><%= acc.getUsername() %></td>
                
                <td>
                    <% if (currentRank == 3 && canManage) { %>
                        <form action="manage-account" method="POST" style="margin:0; display:flex; align-items:center; gap:10px;">
                            <input type="hidden" name="actionType" value="changeRole">
                            <input type="hidden" name="targetUser" value="<%= acc.getUsername() %>">
                            <span style="font-size:12px; color:#bdc3c7;">Viewer</span>
                            <label class="role-switch">
                                <input type="checkbox" name="newRole" value="Moderator" 
                                       <%= "Moderator".equalsIgnoreCase(acc.getRole()) ? "checked" : "" %> 
                                       onchange="this.form.submit()">
                                <span class="slider"></span>
                            </label>
                            <span style="font-size:12px; color:#f1c40f;">Mod</span>
                        </form>
                    <% } else { %>
                        <span class="role-badge <%= (targetRank==3)?"role-admin":(targetRank==2)?"role-moderator":"role-viewer" %>">
                            <%= acc.getRole() %>
                        </span>
                    <% } %>
                </td>

                <td>
                    <% if (canManage) { %>
                        <form action="manage-account" method="POST" class="password-container" style="margin:0;">
                            <input type="hidden" name="actionType" value="changePassword">
                            <input type="hidden" name="targetUser" value="<%= acc.getUsername() %>">
                            <input type="password" name="newPassword" class="pw-input" 
                                   value="<%= acc.getPassword() %>" 
                                   data-original="<%= acc.getPassword() %>"
                                   id="pw_<%= acc.getUsername() %>"
                                   onkeyup="checkPasswordChange(this)">
                            
                            <button type="button" class="btn-icon" onclick="togglePassword('pw_<%= acc.getUsername() %>')">👁️</button>
                            <button type="submit" class="btn-save-pw" id="save_pw_<%= acc.getUsername() %>">✓</button>
                        </form>
                    <% } else { %>
                        <span style="color:#7f8c8d;">********</span>
                    <% } %>
                </td>

                <td>
                    <% if (isBanned) { %>
                        <span class="status-banned">Banned Until:<br><%= acc.getBanUntil().toString().substring(0, 16) %></span>
                    <% } else if (canManage) { %>
                        <form action="manage-account" method="POST" style="margin:0; display:flex; gap:5px;">
                            <input type="hidden" name="actionType" value="banAccount">
                            <input type="hidden" name="targetUser" value="<%= acc.getUsername() %>">
                            <select name="banDuration" class="ban-select">
                                <option value="5">5 Mins</option>
                                <option value="10">10 Mins</option>
                                <option value="30">30 Mins</option>
                                <option value="60">1 Hour</option>
                                <option value="120">2 Hours</option>
                                <option value="300">5 Hours</option>
                                <option value="1440">1 Day</option>
                                <option value="2880">2 Days</option>
                                <option value="10080">1 Week</option>
                                <option value="20160">2 Weeks</option>
                                <option value="43200">1 Month</option>
                                <option value="86400">2 Months</option>
                                <option value="259200">6 Months</option>
                                <option value="525600">1 Year</option>
                                <option value="-1">Permanent</option>
                            </select>
                            <button type="submit" class="btn-action btn-ban">Ban</button>
                        </form>
                    <% } else { %>
                        <span class="status-unmanageable">Cannot ban this account.</span>
                    <% } %>
                </td>

                <td>
                    <% if (canManage) { %>
                        <% if (isBanned) { %>
                            <form action="manage-account" method="POST" class="action-form">
                                <input type="hidden" name="actionType" value="unbanAccount">
                                <input type="hidden" name="targetUser" value="<%= acc.getUsername() %>">
                                <button type="submit" class="btn-action btn-unban">Unban</button>
                            </form>
                        <% } %>
                        <form action="manage-account" method="POST" class="action-form" onsubmit="return confirm('Delete this account permanently?');">
                            <input type="hidden" name="actionType" value="deleteAccount">
                            <input type="hidden" name="targetUser" value="<%= acc.getUsername() %>">
                            <button type="submit" class="btn-action btn-delete">Delete</button>
                        </form>
                    <% } %>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

<script>
    // Bật/tắt chế độ hiển thị mật khẩu
    function togglePassword(inputId) {
        var input = document.getElementById(inputId);
        if (input.type === "password") {
            input.type = "text";
        } else {
            input.type = "password";
        }
    }

    // Kiểm tra nếu mật khẩu gõ vào khác mật khẩu gốc thì làm sáng nút Lưu
    function checkPasswordChange(inputElement) {
        var originalPw = inputElement.getAttribute("data-original");
        var currentPw = inputElement.value;
        var saveBtn = document.getElementById("save_" + inputElement.id);
        
        if (currentPw !== originalPw && currentPw.trim() !== "") {
            saveBtn.classList.add("active");
        } else {
            saveBtn.classList.remove("active");
        }
    }
</script>