<%@page import="java.util.List"%>
<%@page import="model.Character"%>
<%@page import="model.Passive"%>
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
<%
    Character c = (Character) request.getAttribute("charData");
    Boolean isModObj = (Boolean) request.getAttribute("isMod");
    boolean isMod = (isModObj != null) ? isModObj : false;
    String elemTheme = (c.getElement() != null && !c.getElement().equalsIgnoreCase("unknown")) 
                        ? c.getElement().toLowerCase() : "unknown";
    List<Passive> passives = c.getPassives();
    int passiveSize = (passives != null) ? passives.size() : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Character Detail - Teyvat Archive</title>
    <link rel="stylesheet" type="text/css" href="css/layout.css">
    <link rel="stylesheet" type="text/css" href="css/characterDetail.css">
    <link rel="stylesheet" type="text/css" href="css/manageAccount.css"> 
</head>
<body class="<%= isMod ? "is-editing" : "" %>">

    <jsp:include page="sidebar.jsp" />

    <div class="main-container theme-<%= elemTheme %>">
        <div class="global-splash-bg" style="background-image: url('${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), c.getCharacterId() + "-splash") %>?v=<%= System.currentTimeMillis() %>');"></div>
        <jsp:include page="topbar.jsp" />        

        <div class="main-content theme-<%= elemTheme %>">
            <form action="save-character?characterId=<%= c.getCharacterId() %>" method="POST" enctype="multipart/form-data" id="characterDetailForm">
                
                <% if (isMod) { %>
                <div class="mod-toolbar">
                    <div class="toolbar-left" style="margin-right: auto;">
                        <label class="btn-change-splash" onclick="document.getElementById('uploadSplash').click();">
                            🖼️ Change Splash Art
                        </label>
                        <input type="file" id="uploadSplash" name="splashFile" class="file-upload-hidden" accept="image/*" onchange="previewSplash(this)" form="characterDetailForm">
                    </div>
                    
                    <span class="toolbar-label">Visibility:</span>
                    <label class="role-switch">
                        <input type="checkbox" id="publishToggle" name="isPublished" value="true" <%= c.isIsPublished() ? "checked" : "" %>>
                        <span class="slider"></span>
                    </label>
                    <span class="toolbar-status">Published</span>
                </div>
                <% } %>

                <input type="hidden" name="characterId" value="<%= c.getCharacterId() %>">

                <div class="detail-header-wrapper">
                    <div class="detail-content-layer theme-<%= elemTheme %>">
                    
                        <% if (isMod) { %>
                        <!-- ================= GIAO DIỆN MOD (EDIT) ================= -->
                        <div class="col-left">
                            <div class="img-wrapper avatar-large">
                                <img src="${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), "avatar") %>" 
                                     id="previewAvatar" class="theme-border-img"
                                     onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/unknown-avatar.png';">
                                <div class="img-overlay" onclick="document.getElementById('uploadAvatar').click();">
                                    <span class="overlay-icon">&#8634;</span><br>
                                    <span>Change Avatar</span>
                                </div>
                                <input type="file" id="uploadAvatar" name="avatarFile" class="file-upload-hidden" accept="image/*" onchange="previewImage(this, 'previewAvatar')">
                            </div>
                            
                            <div class="info-value-container name-container">
                                <h1 class="info-value char-name-title"><%= c.getName() %></h1>
                                <input type="text" name="charName" class="edit-input name-input" value="<%= c.getName() %>" placeholder="Character Name">
                            </div>
                            
                            <div class="element-weapon-container">
                                <!-- Element -->
                                <div class="element-weapon-item">
                                    <span class="info-value shared-icon-wrapper"><img src="images/elements/<%= elemTheme %>.png" class="shared-icon" onerror="this.style.display='none'"></span>
                                    <select name="element" class="edit-select">
                                        <% String[] elems = {"unknown", "Anemo", "Cryo", "Dendro", "Electro", "Geo", "Hydro", "Pyro"};
                                           for(String el : elems) { %>
                                            <option value="<%= el %>" <%= el.equalsIgnoreCase(c.getElement()) ? "selected" : "" %>><%= el.equals("unknown") ? "Unknown Element" : el %></option>
                                        <% } %>
                                    </select>
                                </div>
                                <!-- Weapon -->
                                <div class="element-weapon-item">
                                    <span class="info-value shared-icon-wrapper"><img src="images/weapon-types/<%= (c.getWeaponType() != null) ? c.getWeaponType().toLowerCase() : "unknown" %>.png" class="shared-icon" onerror="this.style.display='none'"></span>
                                    <select name="weaponType" class="edit-select">
                                        <% String[] weapons = {"unknown", "Bow", "Catalyst", "Claymore", "Polearm", "Sword"};
                                           for(String wp : weapons) { %>
                                            <option value="<%= wp %>" <%= wp.equalsIgnoreCase(c.getWeaponType()) ? "selected" : "" %>><%= wp.equals("unknown") ? "Unknown Weapon" : wp %></option>
                                        <% } %>
                                    </select>
                                </div>
                                <!-- Rarity -->
                                <div class="element-weapon-item">
                                    <span class="info-value shared-icon-wrapper rarity-star-mod">★</span>
                                    <select name="rarity" class="edit-select">
                                        <option value="5" <%= (c.getRarity() == 5) ? "selected" : "" %>>5 Stars</option>
                                        <option value="4" <%= (c.getRarity() == 4) ? "selected" : "" %>>4 Stars</option>
                                        <option value="0" <%= (c.getRarity() == 0) ? "selected" : "" %>>Special / UGC</option>
                                    </select>
                                </div>
                            </div>

                            <div class="info-value-container desc-container">
                                <span class="info-value desc-text">
                                    <%= (c.getDescription() != null && !c.getDescription().trim().isEmpty()) ? "\"" + c.getDescription() + "\"" : "No description available." %>
                                </span>
                                <textarea name="description" class="edit-input desc-input" rows="4" placeholder="Enter character description or quote..."><%= (c.getDescription() != null) ? c.getDescription() : "" %></textarea>
                            </div>
                        </div>

                        <div class="col-center">
                            <div class="info-box">
                                <h3 class="info-box-title">Character Details</h3>
                                <div class="info-grid">
                                    <span class="info-label">Title</span>
                                    <div class="info-value-container">
                                        <span class="info-value"><%= c.getTitle() != null ? c.getTitle() : "Unknown" %></span>
                                        <input type="text" name="title" class="edit-input" value='<%= c.getTitle() != null ? c.getTitle() : "" %>' placeholder="Title">
                                    </div>

                                    <span class="info-label">Birthday</span>
                                    <div class="info-value-container">
                                        <span class="info-value"><%= c.getBirthday() != null ? c.getBirthday() : "Unknown" %></span>
                                        <input type="text" name="birthday" class="edit-input" value='<%= c.getBirthday() != null ? c.getBirthday() : "" %>' placeholder="MM/DD">
                                    </div>

                                    <span class="info-label">Constellation</span>
                                    <div class="info-value-container">
                                        <span class="info-value"><%= c.getConstellationName() != null ? c.getConstellationName() : "Unknown" %></span>
                                        <input type="text" name="constellationName" class="edit-input" value='<%= c.getConstellationName() != null ? c.getConstellationName() : "" %>' placeholder="Constellation">
                                    </div>

                                    <span class="info-label">Organization</span>
                                    <div class="info-value-container">
                                        <span class="info-value"><%= c.getOrganization() != null ? c.getOrganization() : "Unknown" %></span>
                                        <input type="text" name="organization" class="edit-input" value='<%= c.getOrganization() != null ? c.getOrganization() : "" %>' placeholder="Organization">
                                    </div>
                                    
                                    <span class="info-label">Release Version</span>
                                    <div class="info-value-container">
                                        <span class="info-value"><%= c.getReleaseVersion() != null ? c.getReleaseVersion() : "Unknown" %></span>
                                        <input type="text" name="releaseVersion" class="edit-input" value='<%= c.getReleaseVersion() != null ? c.getReleaseVersion() : "" %>' placeholder="Version">
                                    </div>
                                </div>
                            </div>
                            
                            <div class="info-box">
                                <h3 class="info-box-title">Voice Cast</h3>
                                <div class="info-grid">
                                    <% String[][] vas = {
                                        {"English", c.getVaEnglish(), "vaEnglish"},
                                        {"Japanese", c.getVaJapanese(), "vaJapanese"},
                                        {"Chinese", c.getVaChinese(), "vaChinese"},
                                        {"Korean", c.getVaKorean(), "vaKorean"}
                                    };
                                    for(String[] va : vas) { %>
                                        <span class="info-label"><%= va[0] %></span>
                                        <div class="info-value-container">
                                            <span class="info-value"><%= va[1] != null ? va[1] : "Unknown" %></span>
                                            <input type="text" name="<%= va[2] %>" class="edit-input" value='<%= va[1] != null ? va[1] : "" %>' placeholder="<%= va[0] %> VA">
                                        </div>
                                    <% } %>
                                </div>
                            </div>
                        </div>

                        <div class="col-right">
                            <div class="img-wrapper">
                                <img src="${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), "portrait") %>" 
                                     id="previewPortrait" class="theme-border-img"
                                     onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/unknown-portrait.png';">
                                <div class="img-overlay" onclick="document.getElementById('uploadPortrait').click();">
                                    <span class="overlay-icon">🖼️</span>
                                    <span>Add / Change Portrait</span>
                                </div>
                                <input type="file" id="uploadPortrait" name="portraitFile" class="file-upload-hidden" accept="image/*" onchange="previewImage(this, 'previewPortrait')">
                            </div>
                        </div>

                        <% } else { %>
                        <!-- ================= GIAO DIỆN USER BÌNH THƯỜNG ================= -->
                        <div class="uv-wrapper">
                            <div class="uv-avatar-col">
                                <div class="uv-avatar-frame">
                                    <img src="${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), "avatar") %>" 
                                         class="uv-avatar-img"
                                         onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/unknown-avatar.png';">
                                    
                                    <% if (!elemTheme.equals("unknown")) { %>
                                        <img src="${pageContext.request.contextPath}/images/elements/<%= elemTheme %>.png" class="uv-vision-icon">
                                    <% } %>
                                    
                                    <% if (c.getWeaponType() != null && !c.getWeaponType().equalsIgnoreCase("unknown")) { %>
                                        <img src="${pageContext.request.contextPath}/images/weapon-types/<%= c.getWeaponType().toLowerCase() %>.png" class="uv-weapon-icon" onerror="this.style.display='none';">
                                    <% } %>
                                </div>
                                
                                <h1 class="uv-char-name"><%= c.getName() %></h1>
                                
                                <div class="uv-rarity-stars">
                                    <% if (c.getRarity() == 5) { %>
                                        <span class="star">★</span><span class="star">★</span><span class="star">★</span><span class="star">★</span><span class="star">★</span>
                                    <% } else if (c.getRarity() == 4) { %>
                                        <span class="star">★</span><span class="star">★</span><span class="star">★</span><span class="star">★</span>
                                    <% } else { %>
                                        <span class="star invisible">★</span>
                                    <% } %>
                                </div>
                                <div class="uv-char-desc">
                                    <%= c.getDescription() != null ? c.getDescription() : "" %>
                                </div>
                            </div>

                            <div class="talents-container basic-info-board">
                                <h2 class="talents-header basic-info-header">Basic Info</h2>
                                <div class="uv-attr-grid basic-info-grid">
                                    <div class="uv-attr-item"><span class="uv-attr-label">Name</span><span class="uv-attr-val"><%= c.getName() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Birthday</span><span class="uv-attr-val"><%= c.getBirthday() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Constellation</span><span class="uv-attr-val"><%= c.getConstellationName() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Title</span><span class="uv-attr-val"><%= c.getTitle() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Vision</span><span class="uv-text-highlight"><%= c.getElement() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Affiliation</span><span class="uv-attr-val"><%= c.getOrganization() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Chinese VA</span><span class="uv-attr-val"><%= c.getVaChinese() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">English VA</span><span class="uv-attr-val"><%= c.getVaEnglish() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Japanese VA</span><span class="uv-attr-val"><%= c.getVaJapanese() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Korean VA</span><span class="uv-attr-val"><%= c.getVaKorean() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Weapon</span><span class="uv-attr-val capitalize"><%= c.getWeaponType() %></span></div>
                                    <div class="uv-attr-item"><span class="uv-attr-label">Release Version</span><span class="uv-attr-val"><%= c.getReleaseVersion() %></span></div>
                                </div>
                            </div>

                            <div class="uv-portrait-col">
                                <div class="uv-portrait-box">
                                    <img src="${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), "portrait") %>" 
                                         onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/unknown-portrait.png';">
                                </div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                </div>

                <!-- ================= COMBAT TALENTS ================= -->
                <div class="talents-container">
                    <h2 class="talents-header">Combat Talents</h2>
                    <div class="tab-buttons">
                        <button type="button" class="tab-btn active" onclick="openTalentTab(event, 'tabNormalAttack')">Normal Attack</button>
                        <button type="button" class="tab-btn" onclick="openTalentTab(event, 'tabElementalSkill')">Elemental Skill</button>
                        <button type="button" class="tab-btn" onclick="openTalentTab(event, 'tabElementalBurst')">Elemental Burst</button>
                    </div>

                    <% 
                        String[][] talents = {
                            {"tabNormalAttack", "normal-attack", "previewNA", "uploadNA", "normalAttackFile", "Normal Attack:", c.getNormalAttackName(), "normalAttackName", c.getNormalAttack(), "normalAttack", "na-label"},
                            {"tabElementalSkill", "elemental-skill", "previewSkill", "uploadSkill", "elementalSkillFile", "Elemental Skill:", c.getElementalSkillName(), "elementalSkillName", c.getElementalSkill(), "elementalSkill", "skill-label"},
                            {"tabElementalBurst", "elemental-burst", "previewBurst", "uploadBurst", "elementalBurstFile", "Elemental Burst:", c.getElementalBurstName(), "elementalBurstName", c.getElementalBurst(), "elementalBurst", "burst-label"}
                        };
                        for (int i = 0; i < talents.length; i++) {
                            String[] t = talents[i];
                    %>
                    <div id="<%= t[0] %>" class="tab-content <%= i == 0 ? "active" : "" %>">
                        <div class="talent-icon-box combat-img-wrapper">
                            <img src="${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), t[1]) %>" id="<%= t[2] %>" onerror="this.onerror=null; this.src='images/unknown-talent.png';">
                            <div class="img-overlay" onclick="document.getElementById('<%= t[3] %>').click();">
                                <span class="overlay-text">Change<br>GIF/Img</span>
                            </div>
                            <input type="file" id="<%= t[3] %>" name="<%= t[4] %>" class="file-upload-hidden" accept="image/gif, image/*" onchange="previewImage(this, '<%= t[2] %>')">
                        </div>
                        <div class="talent-details">
                            <div class="talent-header-row">
                                <span class="talent-type-label <%= t[10] %>"><%= t[5] %></span>
                                <span class="info-value talent-name-val"><%= (t[6] != null && !t[6].trim().isEmpty()) ? t[6] : "No data available." %></span>
                                <input type="text" name="<%= t[7] %>" class="edit-input talent-name-input" placeholder="Enter Name..." value='<%= t[6] != null ? t[6].replace("'", "&#39;") : "" %>'>
                            </div>
                            <div class="talent-desc-col">
                                <span class="info-value talent-desc-text"><%= (t[8] != null && !t[8].trim().isEmpty()) ? t[8] : "No data available." %></span>
                                <textarea name="<%= t[9] %>" class="edit-input talent-desc-input" rows="3" placeholder="Enter Description..."><%= t[8] != null ? t[8] : "" %></textarea>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
                
                <!-- ================= PASSIVE TALENTS ================= -->
                <div class="talents-container">
                    <h2 class="talents-header passive-header">Passive Talents & Special Abilities</h2>
                    <div class="passives-grid" id="passivesGrid">
                        <%
                            if (passives != null) {
                                for (int i = 0; i < passives.size(); i++) {
                                    Passive p = passives.get(i);
                                    int pIndex = i + 1;
                                    if (!isMod && !p.isVisible()) continue;
                        %>
                        <div class="passive-card" id="existingPassive_<%= pIndex %>">
                            <div class="passive-icon-box img-wrapper">
                                <img src="${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), "passive-" + pIndex) %>" 
                                     id="previewPassive_<%= pIndex %>" 
                                     onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/unknown-talent.png';" 
                                     onclick="document.getElementById('uploadPassive_<%= pIndex %>').click();">
                                <div class="img-overlay" onclick="document.getElementById('uploadPassive_<%= pIndex %>').click();">
                                    <span class="overlay-text">Change<br>Img</span>
                                </div>
                                <input type="file" id="uploadPassive_<%= pIndex %>" name="passiveFiles" class="file-upload-hidden" accept="image/*" onchange="previewImage(this, 'previewPassive_<%= pIndex %>')">
                            </div>
                            
                            <div class="passive-details">
                                <% if (isMod) { %>
                                <div class="passive-header-row">
                                    <input type="text" name="newPassiveTitles" class="edit-input passive-name-input" placeholder="Passive Title..." value="<%= p.getTitle() != null ? p.getTitle().replace("\"", "&quot;") : "" %>">
                                </div>
                                <div class="passive-desc-col">
                                    <textarea name="newPassiveDescs" class="edit-input passive-desc-input" rows="3" placeholder="Passive Description..."><%= p.getDescription() != null ? p.getDescription() : "" %></textarea>
                                </div>
                                <div class="passive-action-row edit-only-flex">
                                    <div class="toggle-group">
                                        <span class="toggle-label">Visible:</span>
                                        <label class="role-switch small-switch">
                                            <input type="hidden" name="passiveVisibilities" value="<%= p.isVisible() %>">
                                            <input type="checkbox" id="toggle_<%= pIndex %>" <%= p.isVisible() ? "checked" : "" %> onchange="this.previousElementSibling.value = this.checked">
                                            <span class="slider"></span>
                                        </label>
                                    </div>
                                    <span class="delete-btn" onclick="document.getElementById('existingPassive_<%= pIndex %>').remove()">&#10008; Delete</span>
                                </div>
                                <% } else { %>
                                <div class="passive-header-row">
                                    <span class="passive-view-title"><%= p.getTitle() != null ? p.getTitle() : "" %></span>
                                </div>
                                <div class="passive-view-desc-box">
                                    <span class="passive-view-desc"><%= p.getDescription() != null ? p.getDescription() : "" %></span>
                                </div>
                                <% } %>
                            </div>
                        </div>
                        <%      }
                            }
                        %>
                        <% if (isMod) { %>
                            <div class="btn-add-passive" onclick="addNewPassiveCard()">+ Add New Passive</div>
                        <% } %>
                    </div>
                </div>

                <!-- ================= CONSTELLATIONS ================= -->
                <div class="talents-container">
                    <h2 class="talents-header const-header">Constellations</h2>
                    <div class="constellation-list">
                        <% 
                            String[] constNames = {c.getC1Name(), c.getC2Name(), c.getC3Name(), c.getC4Name(), c.getC5Name(), c.getC6Name()};
                            String[] constDescs = {c.getC1Description(), c.getC2Description(), c.getC3Description(), c.getC4Description(), c.getC5Description(), c.getC6Description()};
                            for (int i = 1; i <= 6; i++) {
                                String cName = constNames[i-1];
                                String cDesc = constDescs[i-1];
                        %>
                        <div class="passive-card"> 
                            <div class="talent-icon-box const-box img-wrapper">
                                <img src="${pageContext.request.contextPath}<%= getDynamicImage(application, c.getImageFolderPath(), "c" + i) %>" id="previewC<%= i %>" onerror="this.onerror=null; this.src='images/unknown-talent.png';">
                                <div class="img-overlay" onclick="document.getElementById('uploadC<%= i %>').click();"><span class="overlay-text">Change<br>Img</span></div>
                                <input type="file" id="uploadC<%= i %>" name="c<%= i %>File" class="file-upload-hidden" accept="image/*" onchange="previewImage(this, 'previewC<%= i %>')">
                            </div>
                            <div class="passive-details">
                                <div class="talent-header-row">
                                    <span class="talent-type-label const-label">Constellation <%= i %>:</span>
                                    <span class="info-value talent-name-val"><%= (cName != null && !cName.trim().isEmpty()) ? cName : "No data available." %></span>
                                    <input type="text" name="constellation<%= i %>Title" class="edit-input talent-name-input" placeholder="Constellation Name..." value='<%= cName != null ? cName.replace("'", "&#39;") : "" %>'>
                                </div>
                                <div class="talent-desc-col">
                                    <span class="info-value talent-desc-text"><%= (cDesc != null && !cDesc.trim().isEmpty()) ? cDesc : "No data available." %></span>
                                    <textarea name="constellation<%= i %>" class="edit-input talent-desc-input" rows="3" placeholder="Constellation Description..."><%= cDesc != null ? cDesc : "" %></textarea>
                                </div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                </div>

                <% if (isMod) { %>
                <div class="floating-save-wrapper">
                    <button type="submit" class="btn-save-floating">Save Changes</button>
                </div>
                <% } %>
                
            </form>
        </div>
    </div>
    
    <script>
        function openTalentTab(evt, tabName) {
            document.querySelectorAll(".tab-content").forEach(el => el.classList.remove("active"));
            document.querySelectorAll(".tab-btn").forEach(el => el.classList.remove("active"));
            document.getElementById(tabName).classList.add("active");
            evt.currentTarget.classList.add("active");
        }
        
        const mainPublishToggle = document.getElementById('publishToggle');
        if (mainPublishToggle) {
            mainPublishToggle.addEventListener('change', function() {
                const isPublished = this.checked;
                document.querySelectorAll('.passives-grid .role-switch input[type="checkbox"]').forEach(toggle => {
                    const titleContainer = toggle.closest('.toggle-group');
                    if (isPublished) {
                        toggle.removeAttribute('disabled');
                        if(titleContainer) titleContainer.title = "Toggle visibility";
                    } else {
                        toggle.setAttribute('disabled', 'disabled');
                        toggle.checked = false;
                        if(titleContainer) titleContainer.title = "Character must be published first!";
                    }
                });
            });
        }

        let newPassiveCount = <%= passiveSize %>;
        function addNewPassiveCard() {
            newPassiveCount++;
            const btnAdd = document.querySelector('.btn-add-passive');
            const isCharPublished = mainPublishToggle ? mainPublishToggle.checked : false; 
            const disabledAttr = isCharPublished ? "" : 'disabled="disabled"';
            const tooltipMsg = isCharPublished ? "Toggle visibility" : "Character must be published first!";
            
            const cardHtml = `
                <div class="passive-card" id="newPassiveCard_\${newPassiveCount}" style="animation: fadeIn 0.3s;">
                    <div class="passive-icon-box img-wrapper">
                        <img src="${pageContext.request.contextPath}/images/unknown-talent.png" 
                             id="previewNewPassive_\${newPassiveCount}" 
                             onclick="document.getElementById('uploadNewPassive_\${newPassiveCount}').click();">
                        <div class="img-overlay" onclick="document.getElementById('uploadNewPassive_\${newPassiveCount}').click();">
                            <span class="overlay-text">Add<br>Img</span>
                        </div>
                        <input type="file" id="uploadNewPassive_\${newPassiveCount}" name="passiveFiles" class="file-upload-hidden" accept="image/*" onchange="previewImage(this, 'previewNewPassive_\${newPassiveCount}')">
                    </div>
                    
                    <div class="passive-details">
                        <div class="passive-header-row">
                            <input type="text" name="newPassiveTitles" class="edit-input passive-name-input" placeholder="Enter Passive Title...">
                        </div>
                        <div class="passive-desc-col">
                            <textarea name="newPassiveDescs" class="edit-input passive-desc-input" rows="3" placeholder="Enter Passive Description..."></textarea>
                        </div>
                        <div class="passive-action-row edit-only-flex">
                            <div class="toggle-group" title="\${tooltipMsg}">
                                <span class="toggle-label">Visible:</span>
                                <label class="role-switch small-switch">
                                    <input type="hidden" name="passiveVisibilities" value="false">
                                    <input type="checkbox" id="newToggle_\${newPassiveCount}" \${disabledAttr} onchange="this.previousElementSibling.value = this.checked ? 'true' : 'false'">
                                    <span class="slider"></span>
                                </label>
                            </div>
                            <span class="delete-btn-new" title="Remove this passive" onclick="document.getElementById('newPassiveCard_\${newPassiveCount}').remove();">✖ Delete</span>
                        </div>
                    </div>
                </div>
            `;
            
            btnAdd.insertAdjacentHTML('beforebegin', cardHtml);
            const newToggle = document.getElementById('newToggle_' + newPassiveCount);
            if (!isCharPublished && newToggle) {
                newToggle.disabled = true;
                newToggle.checked = false;
            }
        }
        
        document.getElementById('characterDetailForm').addEventListener('submit', function() {
            this.querySelectorAll('input[type="file"]').forEach(input => {
                if (input.files.length === 0) input.disabled = true;
            });
        });

        function previewImage(input, previewId) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function(e) { document.getElementById(previewId).src = e.target.result; }
                reader.readAsDataURL(input.files[0]);
            }
        }

        function previewSplash(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    const splashBg = document.querySelector('.global-splash-bg');
                    if (splashBg) splashBg.style.backgroundImage = 'url(' + e.target.result + ')';
                }
                reader.readAsDataURL(input.files[0]);
            }
        }

        function applyHoyoWikiFormatting() {
            const dynamicGoldTerms = [];
            document.querySelectorAll('.talent-name-val, .passive-view-title').forEach(el => {
                let text = el.textContent.trim();
                if (text && text !== "No data available." && text !== "Unknown") {
                    dynamicGoldTerms.push(text.replace(/[-\/\\^$*+?.()|[\]{}]/g, '\\$&'));
                }
            });
            
            const uniqueTerms = [...new Set(dynamicGoldTerms)].sort((a, b) => b.length - a.length);

            function highlightTextNode(node) {
                let html = node.nodeValue;
                let replaced = false;
                html = html.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');

                const elements = ['Hydro', 'Pyro', 'Cryo', 'Electro', 'Anemo', 'Geo', 'Dendro', 'Physical'];
                elements.forEach(elem => {
                    const regex = new RegExp("\\b(AoE\\s+" + elem + "\\s+DMG|" + elem + ")\\b", "gi");
                    if (regex.test(html)) {
                        html = html.replace(regex, '<span class="text-' + elem.toLowerCase() + '">$1</span>');
                        replaced = true;
                    }
                });

                const fixedSubHeadings = ['Normal Attack', 'Charged Attack', 'Plunging Attack', 'Arkhe: Seats Sacred and Secular', 'Arkhe: Ousia', 'Arkhe: Pneuma', 'Fundamentum'];
                fixedSubHeadings.forEach(heading => {
                    const regex = new RegExp("\\b(" + heading + ")\\b", "gi");
                    if (regex.test(html)) {
                        html = html.replace(regex, '<span class="text-gold">$1</span>');
                        replaced = true;
                    }
                });

                if (uniqueTerms.length > 0) {
                    const titleRegex = new RegExp("(?<=^|\\W)(" + uniqueTerms.join('|') + ")(?=\\W|$)", "gi");
                    if (titleRegex.test(html)) {
                        html = html.replace(titleRegex, '<span class="text-gold">$1</span>');
                        replaced = true;
                    }
                }

                if (/\*\*(.*?)\*\*/.test(html)) {
                    html = html.replace(/\*\*(.*?)\*\*/g, '<span class="text-gold">$1</span>');
                    replaced = true;
                }

                if (replaced) {
                    const tempDiv = document.createElement('span');
                    tempDiv.innerHTML = html;
                    while (tempDiv.firstChild) {
                        node.parentNode.insertBefore(tempDiv.firstChild, node);
                    }
                    node.parentNode.removeChild(node);
                }
            }

            document.querySelectorAll('.talent-desc-text, .passive-view-desc, .passive-view-desc-box span').forEach(el => {
                const walker = document.createTreeWalker(el, NodeFilter.SHOW_TEXT, null, false);
                let node, textNodes = [];
                while (node = walker.nextNode()) {
                    if (node.parentNode.tagName !== 'SCRIPT' && !node.parentNode.className.includes('text-')) {
                        textNodes.push(node);
                    }
                }
                textNodes.forEach(highlightTextNode);
            });
        }

        document.addEventListener('DOMContentLoaded', applyHoyoWikiFormatting);
    </script>
</body>
</html>