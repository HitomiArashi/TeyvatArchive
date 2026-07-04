<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Account" %>
<%@ page import="model.Character" %>
<%@ page import="model.Weapon" %>
<%@ page import="model.ArtifactSet" %>
<%@ page import="model.Enemy" %>

<%
 // Extract variables directly using raw Java casting
 String activeType = (String) request.getAttribute("activeType");
 if (activeType == null) activeType = "character";

 Account currentUser = (Account) session.getAttribute("user");
 List<?> itemList = (List<?>) request.getAttribute("itemList");

 // --- ĐOẠN ĐÃ CHUYỂN LÊN ĐẦU TRANG: Định nghĩa isMod trước khi gọi ở sidebar ---
 boolean isMod = (currentUser != null && "Moderator".equals(currentUser.getRole()));
%>
<html>
<head>
 <title>Genshin Impact Wiki Database</title>
 <!-- Using the request context path ensures Tomcat always resolves the CSS location correctly -->
 <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">    
</head>

<body>

 <header>
 <h1>Teyvat Archive</h1>
 <div>
 <% if (currentUser != null) { %>
 <span>Welcome, <strong><%= currentUser.getUsername() %></strong> (<%= currentUser.getRole() %>) | <a href="logout" style="color: #e74c3c; text-decoration: none; margin-left: 10px;">Logout</a></span>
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
 <a href="home?type=enemy" class="<%= "enemy".equals(activeType) ? "active" : "" %>">👺 Enemies</a>
 <% if (isMod) { %>
 <a href="home?type=account" class="sidebar-link <%= "account".equals(activeType) ? "active" : "" %>">👥 Account Management</a>
 <% } %>
 </nav>

 <main class="main-content">
 <!-- Wrap the grid in a single form to pass all checked item IDs for deletion -->
 <form id="moderatorForm" action="${pageContext.request.contextPath}/delete-items" method="POST">
 <!-- Hidden parameter to let the servlet know which database table to delete from -->
 <input type="hidden" name="categoryType" value="<%= activeType %>" />

 <%-- ĐOẠN CŨ ĐÃ ĐƯỢC XÓA BỎ Ở ĐÂY ĐỂ TRÁNH TRÙNG LẶP BIẾN --%>

 <!-- ========================================== -->
 <!-- CATEGORY 1: CHARACTERS -->
 <!-- ========================================== -->
 <% if ("character".equals(activeType)) { %>
 <h2>Characters</h2>
 <div class="grid">
 <% if (isMod) { %>
 <!-- Moderator Operations Cards -->
 <div class="card-thumb action-card btn-add-card" onclick="location.href='add-character'">
 <span style="font-size: 32px; margin-bottom: 5px;">+</span>
 <span>Add New</span>
 </div>
 <button type="submit" id="deleteBtn" class="card-thumb action-card btn-delete-card" disabled>
 <span style="font-size: 32px; margin-bottom: 5px;">🗑</span>
 <span>Delete Selected</span>
 </button>
 <% } %>

 <% if (itemList != null) { 
for (Object obj : itemList) { 
model.Character c = (model.Character) obj; 

// Determine the border style and badge text based on rarity
 String rarityBorderClass = "border-4star";
 String rarityBadgeClass = "badge-4star";
 String rarityText = c.getRarity() + "★";
 
if (c.getRarity() == 5) {
 rarityBorderClass = "border-5star";
 rarityBadgeClass = "badge-5star";
 } else if (c.getRarity() == 0) {
 // Unknown rarity applies the new light-red outline style
 rarityBorderClass = "border-unknown";
 rarityBadgeClass = "badge-unknown";
 rarityText = "???";
 }
 
String elementBgClass = "bg-" + ((c.getElement() != null) ? c.getElement().trim().toLowerCase() : "default");
 %>
 <a href="detail?id=<%= c.getCharacterId() %>" style="text-decoration: none; color: inherit;">
 <div class="card-thumb <%= rarityBorderClass %>">
 <% if (isMod) { %>
 <div class="select-wrapper">
 <input type="checkbox" name="selectedIds" value="<%= c.getCharacterId() %>" onchange="toggleDeleteButton()" />
 </div>
 <% } %>
 
<div class="star-badge <%= rarityBadgeClass %>" style="right: 8px;"><%= rarityText %></div>
 <div class="avatar-frame <%= elementBgClass %>" onclick="location.href='detail-character?id=<%= c.getCharacterId() %>'">
 <img src="<%= (c.getImageUrl() != null && !c.getImageUrl().isEmpty()) ? c.getImageUrl() : "images/characters/default-avatar.png" %>" alt="<%= c.getName() %>" />
 </div>
 <div class="char-name-banner" onclick="location.href='detail-character?id=<%= c.getCharacterId() %>'">
 <%= c.getName() %>
 </div>
 </div>
 </a>
 <% } 
} %>
 </div>
 <% } %>

 <!-- ========================================== -->
 <!-- CATEGORY 2: WEAPONS -->
 <!-- ========================================== -->
 <% if ("weapon".equals(activeType)) { %>
 <h2>Weapon Registry</h2>
 <div class="grid">
 <% if (isMod) { %>
 <div class="card-thumb action-card btn-add-card" onclick="location.href='add-weapon'">
 <span style="font-size: 32px; margin-bottom: 5px;">+</span>
 <span>Add New</span>
 </div>
 <button type="submit" id="deleteBtn" class="card-thumb action-card btn-delete-card" disabled>
 <span style="font-size: 32px; margin-bottom: 5px;">🗑</span>
 <span>Delete Selected</span>
 </button>
 <% } %>

 <% if (itemList != null) { 
for (Object obj : itemList) { 
model.Weapon w = (model.Weapon) obj; 

// Dynamically resolve custom asset styles for tiers 1 through 5
 String rarityBorderClass = "border-" + w.getRarity() + "star";
 String rarityBadgeClass = "badge-" + w.getRarity() + "star";
 String weaponBgClass = "bg-weapon-" + w.getRarity() + "star";
 %>
 <div class="card-thumb <%= rarityBorderClass %>">
 <% if (isMod) { %>
 <div class="select-wrapper">
 <input type="checkbox" name="selectedIds" value="<%= w.getWeaponId() %>" onchange="toggleDeleteButton()" />
 </div>
 <% } %>
 <div class="star-badge <%= rarityBadgeClass %>" style="right: 8px;"><%= w.getRarity() %>★</div>
 <div class="avatar-frame <%= weaponBgClass %>" onclick="location.href='detail-weapon?id=<%= w.getWeaponId() %>'">
 <img src="<%= (w.getImageUrl() != null && !w.getImageUrl().isEmpty()) ? w.getImageUrl() : "images/weapons/default-weapon.png" %>" alt="<%= w.getName() %>" />
 </div>
 <div class="char-name-banner" onclick="location.href='detail-weapon?id=<%= w.getWeaponId() %>'">
 <%= w.getName() %>
 </div>
 </div>
 <% } 
} %>
 </div>
 <% } %>

 <!-- ========================================== -->
 <!-- CATEGORY 3: ARTIFACT SETS -->
 <!-- ========================================== -->
 <% if ("artifact".equals(activeType)) { %>
 <h2>Relic & Artifact Sets</h2>
 <div class="grid">
 <% if (isMod) { %>
 <div class="card-thumb action-card btn-add-card" onclick="openAddModal()">
 <span style="font-size: 32px; margin-bottom: 5px;">+</span>
 <span>Add New</span>
 </div>
 <button type="submit" id="deleteBtn" class="card-thumb action-card btn-delete-card" disabled>
 <span style="font-size: 32px; margin-bottom: 5px;">🗑</span>
 <span>Delete Selected</span>
 </button>
 <% } %>

 <% if (itemList != null) { 
for (Object obj : itemList) { 
model.ArtifactSet a = (model.ArtifactSet) obj; 

// Resolve card borders, badges, and background gradients
 String rarityBorderClass = "border-" + a.getRarity() + "star";
 String rarityBadgeClass = "badge-" + a.getRarity() + "star";
 String artifactBgClass = "bg-weapon-" + a.getRarity() + "star";
 %>
 <div class="card-thumb <%= rarityBorderClass %>">
 <% if (isMod) { %>
 <div class="select-wrapper">
 <input type="checkbox" name="selectedIds" value="<%= a.getSetId() %>" onchange="toggleDeleteButton()" />
 </div>
 <% } %>
 <div class="star-badge <%= rarityBadgeClass %>" style="right: 8px;"><%= a.getRarity() %>★</div>
 <div class="avatar-frame <%= artifactBgClass %>" onclick="location.href='detail-artifact?id=<%= a.getSetId() %>'">
 <img src="<%= (a.getImageUrl() != null && !a.getImageUrl().isEmpty()) ? a.getImageUrl() : "images/artifacts/default-artifact.png" %>" alt="<%= a.getSetName() %>" />
 </div>
 <div class="char-name-banner" onclick="location.href='detail-artifact?id=<%= a.getSetId() %>'">
 <%= a.getSetName() %>
 </div>
 </div>
 <% } 
} %>
 </div>
 <% } %>

 <!-- ========================================== -->
 <!-- CATEGORY 4: ENEMIES -->
 <!-- ========================================== -->
 <% if ("enemy".equals(activeType)) { %>
 <h2>Threat Log (Enemies)</h2>
 <div class="grid">
 <% if (isMod) { %>
 <div class="card-thumb action-card btn-add-card" onclick="location.href='add-enemy'">
 <span style="font-size: 32px; margin-bottom: 5px;">+</span>
 <span>Add New</span>
 </div>
 <button type="submit" id="deleteBtn" class="card-thumb action-card btn-delete-card" disabled>
 <span style="font-size: 32px; margin-bottom: 5px;">🗑</span>
 <span>Delete Selected</span>
 </button>
 <% } %>

 <% if (itemList != null) { 
for (Object obj : itemList) { 
model.Enemy e = (model.Enemy) obj; 
%>
 <div class="card-thumb border-enemy">
 <% if (isMod) { %>
 <div class="select-wrapper">
 <input type="checkbox" name="selectedIds" value="<%= e.getEnemyId() %>" onchange="toggleDeleteButton()" />
 </div>
 <% } %>
 <div class="star-badge" style="background: #7f8c8d; border: 1px solid #95a5a6; right: 8px;"><%= e.getCategory() %></div>
 <div class="avatar-frame bg-enemy-box" onclick="location.href='detail-enemy?id=<%= e.getEnemyId() %>'">
 <img src="<%= (e.getImageUrl() != null && !e.getImageUrl().isEmpty()) ? e.getImageUrl() : "images/enemies/default-enemy.png" %>" alt="<%= e.getName() %>" />
 </div>
 <div class="char-name-banner" onclick="location.href='detail-enemy?id=<%= e.getEnemyId() %>'">
 <%= e.getName() %>
 </div>
 </div>
 <% } 
} %>
 </div>
 <% } %>
 
<% if ("account".equals(activeType) && isMod) { %>
 <h2>System Account Registry</h2>
 <table class="admin-table">
 <thead>
 <tr>
 <th>Username</th>
 <th>Role</th>
 <th>Password Context</th>
 <th>Status State</th>
 <th>Management Controls</th>
 </tr>
 </thead>
 <tbody>
 <% if (itemList != null) { 
for (Object obj : itemList) { 
model.Account acc = (model.Account) obj; 
// Check if account has an active ban record timestamp
 boolean isBanned = acc.getBanUntil() != null && acc.getBanUntil().after(new java.util.Date());
 %>
 <tr>
 <td><strong><%= acc.getUsername() %></strong></td>
 <td><%= acc.getRole() %></td>
 <td>
 <span id="pass-<%= acc.getUsername() %>" style="-webkit-text-security: disc;"><%= acc.getPassword() %></span>
 <button type="button" class="btn-action btn-show" onclick="togglePasswordMask('<%= acc.getUsername() %>')">Show</button>
 </td>
 <td>
 <% if (isBanned) { %>
 <span class="status-badge status-banned">Banned until <%= acc.getBanUntil() %></span>
 <% } else { %>
 <span class="status-badge status-active">Active</span>
 <% } %>
 </td>
 <td>
 <% if (!"Moderator".equals(acc.getRole())) { %>
 <button type="button" class="btn-action btn-edit" onclick="openPasswordChangeModal('<%= acc.getUsername() %>')">Change PW</button>
 <button type="button" class="btn-action btn-ban" onclick="openBanModal('<%= acc.getUsername() %>')">Ban Account</button>
 <button type="button" class="btn-action btn-delete-user" onclick="triggerAccountDelete('<%= acc.getUsername() %>')">Delete</button>
 <% } else { %>
 <span style="color:#7f8c8d; font-size:11px; font-style:italic;">Protected System Profile</span>
 <% } %>
 </td>
 </tr>
 <% } 
} %>
 </tbody>
 </table>
 <% } %>

 </form>
 </main>
 </div>
 <script>
 function toggleDeleteButton() {
 const checkboxes = document.querySelectorAll('input[name="selectedIds"]:checked');
 const deleteBtn = document.getElementById('deleteBtn');

 if (!deleteBtn) return; 

if (checkboxes.length > 0) {
 deleteBtn.classList.add('active-delete');
 deleteBtn.disabled = false;
 } else {
 deleteBtn.classList.remove('active-delete');
 deleteBtn.disabled = true;
 }
 }

 document.addEventListener("DOMContentLoaded", function() {
 const form = document.getElementById('moderatorForm');
 const modal = document.getElementById('deleteConfirmModal');
 const btnCancel = document.getElementById('btnCancelDelete');
 const btnConfirm = document.getElementById('btnConfirmDelete');

 if (form) {
 form.addEventListener('submit', function(event) {
 event.preventDefault();
 modal.style.display = 'flex';
 });
 }

 if (btnCancel) {
 btnCancel.addEventListener('click', function() {
 modal.style.display = 'none';
 });
 }

 if (btnConfirm) {
 btnConfirm.addEventListener('click', function() {
 modal.style.display = 'none';
 form.submit(); 
});
 }
 });
 </script>
 
<script>
 function openAddModal() {
 document.getElementById('addItemModal').style.display = 'flex';
 validateAddForm();
 }

 function closeAddModal() {
 document.getElementById('addItemModal').style.display = 'none';
 document.getElementById('addItemForm').reset();
 }

 function handleRarityCheckboxConstraint() {
 const checked = document.querySelectorAll('input[name="rarity"]:checked');
 if (checked.length > 2) {
 event.target.checked = false;
 }
 validateAddForm();
 }

 function validateAddForm() {
 const nameVal = document.getElementById('addName').value.trim();
 const submitBtn = document.getElementById('submitAddBtn');
 const activeType = "<%= activeType %>";

 let isFormValid = true;

 if (nameVal === "") isFormValid = false;

 const visionField = document.getElementById('addVision');
 if (visionField && visionField.value === "") isFormValid = false;

 const weaponTypeField = document.getElementById('addWeaponType');
 if (weaponTypeField && weaponTypeField.value === "") isFormValid = false;
 
 const enemyCategoryField = document.getElementById('addEnemyCategory');
 if (enemyCategoryField && enemyCategoryField.value === "") isFormValid = false;

 if (activeType !== "enemy") {
 const selectedRadio = document.querySelector('input[name="rarity"]:checked');
 if (!selectedRadio) isFormValid = false;
 }

 if (isFormValid) {
 submitBtn.classList.add('enabled');
 submitBtn.disabled = false;
 } else {
 submitBtn.classList.remove('enabled');
 submitBtn.disabled = true;
 }
 }

 document.addEventListener("DOMContentLoaded", function() {
 const addCards = document.querySelectorAll('.btn-add-card');
 addCards.forEach(card => {
 card.removeAttribute('onclick');
 card.addEventListener('click', openAddModal);
 });
 });
 </script>

 <div id="deleteConfirmModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.7); z-index: 1000; justify-content: center; align-items: center;">
 <div style="background: #1f1f1f; border: 2px solid #e74c3c; padding: 25px 40px; border-radius: 12px; text-align: center; box-shadow: 0 10px 25px rgba(0,0,0,0.5); width: 350px;">
 <h3 style="color: #fff; margin-top: 0; font-size: 18px;">Confirm Deletion</h3>
 <p style="color: #bdc3c7; font-size: 14px; margin-bottom: 25px;">Are you sure you want to delete the selected item(s)?</p>

 <div style="display: flex; justify-content: space-between; gap: 15px;">
 <button type="button" id="btnCancelDelete" style="flex: 1; background: #c0392b; color: white; border: none; padding: 10px; font-weight: bold; border-radius: 6px; cursor: pointer; transition: 0.2s;">
 No
 </button>
 <button type="button" id="btnConfirmDelete" style="flex: 1; background: #27ae60; color: white; border: none; padding: 10px; font-weight: bold; border-radius: 6px; cursor: pointer; transition: 0.2s;">
 Yes
 </button>
 </div>
 </div>
 </div>

 <div id="addItemModal" class="form-modal-overlay">
 <div class="form-modal-content">
 <h3 style="margin-top:0; color:#2ecc71; text-transform: capitalize; border-bottom: 1px solid #2c2c2c; padding-bottom: 10px;">
 Add New <%= activeType %>
 </h3>

 <form id="addItemForm" action="${pageContext.request.contextPath}/add-item" method="POST" enctype="multipart/form-data">
 <input type="hidden" name="categoryType" value="<%= activeType %>" />

 <div class="form-group">
 <label>Name *</label>
 <input type="text" id="addName" name="name" placeholder="e.g. Kaedehara Kazuha" oninput="validateAddForm()" />
 </div>

 <% if ("character".equals(activeType)) { %>
 <div class="form-group">
 <label>Vision Element *</label>
 <select id="addVision" name="element" onchange="validateAddForm()">
 <option value="">-- Select Vision --</option>
 <option value="Pyro">Pyro</option>
 <option value="Hydro">Hydro</option>
 <option value="Cryo">Cryo</option>
 <option value="Electro">Electro</option>
 <option value="Dendro">Dendro</option>
 <option value="Geo">Geo</option>
 <option value="Anemo">Anemo</option>
 </select>
 </div>
 <% } %>

 <% if ("character".equals(activeType) || "weapon".equals(activeType)) { %>
 <div class="form-group">
 <label>Weapon Type *</label>
 <select id="addWeaponType" name="weaponType" onchange="validateAddForm()">
 <option value="">-- Select Type --</option>
 <option value="Sword">Sword</option>
 <option value="Claymore">Claymore</option>
 <option value="Polearm">Polearm</option>
 <option value="Bow">Bow</option>
 <option value="Catalyst">Catalyst</option>
 </select>
 </div>
 <% } %>

 <% if (!"enemy".equals(activeType)) { %>
 <div class="form-group">
 <label>Rarity Level *</label>
 <div class="rarity-checkbox-group" style="flex-wrap: wrap;">
 <% if ("character".equals(activeType)) { %>
 <label><input type="radio" name="rarity" value="5" onchange="validateAddForm()" /> 5★</label>
 <label><input type="radio" name="rarity" value="4" onchange="validateAddForm()" /> 4★</label>
 <label><input type="radio" name="rarity" value="0" onchange="validateAddForm()" /> Unknown</label>
 <% } else if ("weapon".equals(activeType)) { %>
 <label><input type="radio" name="rarity" value="5" onchange="validateAddForm()" /> 5★</label>
 <label><input type="radio" name="rarity" value="4" onchange="validateAddForm()" /> 4★</label>
 <label><input type="radio" name="rarity" value="3" onchange="validateAddForm()" /> 3★</label>
 <label><input type="radio" name="rarity" value="2" onchange="validateAddForm()" /> 2★</label>
 <label><input type="radio" name="rarity" value="1" onchange="validateAddForm()" /> 1★</label>
 <% } else { %>
 <label><input type="checkbox" name="rarity" value="5" onchange="handleRarityCheckboxConstraint()" /> 5★</label>
 <label><input type="checkbox" name="rarity" value="4" onchange="handleRarityCheckboxConstraint()" /> 4★</label>
 <label><input type="checkbox" name="rarity" value="3" onchange="handleRarityCheckboxConstraint()" /> 3★</label>
 <% } %>
 </div>
 </div>
 <% } %>
 
 <% if ("enemy".equals(activeType)) { %>
 <div class="form-group">
 <label>Threat Classification *</label>
 <select id="addEnemyCategory" name="enemyCategory" onchange="validateAddForm()">
 <option value="">-- Select Classification --</option>
 <option value="Normal">Normal</option>
 <option value="Elite">Elite</option>
 <option value="Boss">Boss</option>
 <option value="Weekly">Weekly</option>
 <option value="Local Legend">Local Legend</option>
 </select>
 </div>
 <% } %>

 <div class="form-group">
 <label>Image</label>
 <input type="file" name="imageFile" accept="image/*" style="color:#bdc3c7;" />
 </div>

 <div class="form-group">
 <label>Description Box Summary</label>
 <textarea name="description" rows="3" placeholder="Profile lore summary strings details..."></textarea>
 </div>

 <div style="display:flex; gap:15px; margin-top:20px;">
 <button type="button" onclick="closeAddModal()" style="flex:1; background:#3a3a3a; color:#fff; border:none; padding:12px; border-radius:6px; font-weight:bold; cursor:pointer;">
 Cancel
 </button>
 <button type="submit" id="submitAddBtn" class="btn-submit-add" disabled>
 Add <%= activeType %>
 </button>
 </div>
 </form>
 </div>
 </div>
 <div id="pwModal" class="form-modal-overlay">
 <div class="form-modal-content" style="border-color: #f39c12; width: 320px;">
 <h3 style="color:#f39c12; margin-top:0;">Modify Account Password</h3>
 <form action="manage-account" method="POST">
 <input type="hidden" name="actionType" value="changePassword" />
 <input type="hidden" id="pwTargetUser" name="targetUser" />
 <div class="form-group">
 <label>Enter New Security Password String</label>
 <input type="text" name="newPassword" required style="border-color:#2c2c2c;" />
 </div>
 <div style="display:flex; gap:10px; margin-top:15px;">
 <button type="button" onclick="document.getElementById('pwModal').style.display='none'" style="flex:1; background:#3a3a3a; border:none; padding:8px; border-radius:4px; color:#fff; cursor:pointer;">Cancel</button>
 <button type="submit" style="flex:1; background:#f39c12; border:none; padding:8px; border-radius:4px; color:#fff; font-weight:bold; cursor:pointer;">Update</button>
 </div>
 </form>
 </div>
 </div>

 <div id="banModal" class="form-modal-overlay">
 <div class="form-modal-content" style="border-color: #d35400; width: 320px;">
 <h3 style="color:#d35400; margin-top:0;">Issue Account Restriction</h3>
 <form action="manage-account" method="POST">
 <input type="hidden" name="actionType" value="banAccount" />
 <input type="hidden" id="banTargetUser" name="targetUser" />
 <div class="form-group">
 <label>Select Ban Duration Penalty</label>
 <select name="banDuration" required>
 <option value="5">5 Minutes</option>
 <option value="60">1 Hour</option>
 <option value="1440">24 Hours (1 Day)</option>
 <option value="10080">7 Days (1 Week)</option>
 </select>
 </div>
 <div style="display:flex; gap:10px; margin-top:15px;">
 <button type="button" onclick="document.getElementById('banModal').style.display='none'" style="flex:1; background:#3a3a3a; border:none; padding:8px; border-radius:4px; color:#fff; cursor:pointer;">Cancel</button>
 <button type="submit" style="flex:1; background:#d35400; border:none; padding:8px; border-radius:4px; color:#fff; font-weight:bold; cursor:pointer;">Apply Ban</button>
 </div>
 </form>
 </div>
 </div>

 <script>
 function togglePasswordMask(username) {
 const field = document.getElementById('pass-' + username);
 if (field.style.webkitTextSecurity === 'none') {
 field.style.webkitTextSecurity = 'disc';
 } else {
 field.style.webkitTextSecurity = 'none';
 }
 }

 function openPasswordChangeModal(username) {
 document.getElementById('pwTargetUser').value = username;
 document.getElementById('pwModal').style.display = 'flex';
 }

 function openBanModal(username) {
 document.getElementById('banTargetUser').value = username;
 document.getElementById('banModal').style.display = 'flex';
 }

 function triggerAccountDelete(username) {
 if (confirm("Are you completely sure you want to permanently delete user '" + username + "'? This action cannot be reversed.")) {
 const form = document.createElement('form');
 form.method = 'POST';
 form.action = 'manage-account';

 const actInput = document.createElement('input');
 actInput.type = 'hidden'; actInput.name = 'actionType'; actInput.value = 'deleteAccount';
 form.appendChild(actInput);

 const userInput = document.createElement('input');
 userInput.type = 'hidden'; userInput.name = 'targetUser'; userInput.value = username;
 form.appendChild(userInput);

 document.body.appendChild(form);
 form.submit();
 }
 }
 </script>
</body>
</html>