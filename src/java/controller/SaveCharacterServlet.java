package controller;

import dao.CharacterDAO;
import model.Character;
import model.Passive;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet(name = "SaveCharacterServlet", urlPatterns = {"/save-character"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,    // 2MB
    maxFileSize = 1024 * 1024 * 50,         // 50MB
    maxRequestSize = 1024 * 1024 * 100      // 100MB
)
public class SaveCharacterServlet extends HttpServlet {

    private void deleteOldFiles(String folderPath, String baseName) {
        File dir = new File(folderPath);
        if (dir.exists() && dir.isDirectory()) {
            File[] files = dir.listFiles((d, name) -> name.startsWith(baseName + "."));
            if (files != null) {
                for (File f : files) f.delete();
            }
        }
    }

    private void saveFileAndSync(Part part, String deployPath, String sourcePath, String baseName, String ext) throws IOException {
        String targetName = baseName + ext;
        deleteOldFiles(deployPath, baseName);
        deleteOldFiles(sourcePath, baseName);

        String deployFilePath = deployPath + File.separator + targetName;
        part.write(deployFilePath);

        File sourceDir = new File(sourcePath);
        if (!sourceDir.exists()) sourceDir.mkdirs();

        Files.copy(
            Paths.get(deployFilePath),
            Paths.get(sourcePath + File.separator + targetName),
            StandardCopyOption.REPLACE_EXISTING
        );
    }

    private String getSourcePath(String deployPath) {
        return deployPath.replace("build" + File.separator + "web", "web")
                         .replace("build\\web", "web")
                         .replace("build/web", "web");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        CharacterDAO dao = new CharacterDAO();

        String oldId = request.getParameter("characterId");
        String newName = request.getParameter("charName");
        String newId = (newName != null && !newName.trim().isEmpty()) ? newName.toLowerCase().replace(" ", "-") : oldId;
        String characterId = oldId != null ? oldId : newId;

        String deployPath = getServletContext().getRealPath("/images/characters/" + characterId + "/");
        if (deployPath == null) {
            deployPath = getServletContext().getRealPath("/") + "images" + File.separator + "characters" + File.separator + characterId + File.separator;
        }
        String sourcePath = getSourcePath(deployPath);

        File deployDir = new File(deployPath);
        if (!deployDir.exists()) deployDir.mkdirs();

        int passiveIndex = 1;

        // 1. PROCESS UPLOADED MEDIA FILES
        for (Part part : request.getParts()) {
            String name = part.getName();
            String submittedName = part.getSubmittedFileName();

            if (submittedName != null && !submittedName.isEmpty() && part.getSize() > 0) {
                String ext = submittedName.substring(submittedName.lastIndexOf('.'));
                String baseName = "";

                if ("passiveFiles".equals(name)) {
                    baseName = "passive-" + passiveIndex;
                } else {
                    switch (name) {
                        case "avatarFile": baseName = "avatar"; break;
                        case "portraitFile": baseName = "portrait"; break;
                        case "splashFile": baseName = characterId + "-splash"; break;
                        case "normalAttackFile": baseName = "normal-attack"; break;
                        case "elementalSkillFile": baseName = "elemental-skill"; break;
                        case "elementalBurstFile": baseName = "elemental-burst"; break;
                        default:
                            if (name.startsWith("c") && name.endsWith("File")) {
                                baseName = name.replace("File", "").toLowerCase();
                            }
                    }
                }

                if (!baseName.isEmpty()) {
                    saveFileAndSync(part, deployPath, sourcePath, baseName, ext);
                }
            } 
            
            if ("passiveFiles".equals(name)) {
                passiveIndex++;
            }
        }

        // 2. HANDLE ID CHANGE AND FOLDER RENAMING
        if (oldId != null && !oldId.equals(newId)) {
            String deployRoot = getServletContext().getRealPath("/images/characters/");
            String sourceRoot = getSourcePath(deployRoot);

            File oldDeploy = new File(deployRoot, oldId);
            File newDeploy = new File(deployRoot, newId);
            if (oldDeploy.exists()) oldDeploy.renameTo(newDeploy);

            File oldSource = new File(sourceRoot, oldId);
            File newSource = new File(sourceRoot, newId);
            if (oldSource.exists()) oldSource.renameTo(newSource);

            dao.updateCharacterId(oldId, newId);
            dao.updateImageFolderPath(newId, "/images/characters/" + newId + "/");
            characterId = newId;
        }

        // 3. UPDATE DATABASE RECORDS (BASIC INFO, TALENTS, PASSIVES)
        Character c = new Character();
        c.setCharacterId(characterId);
        c.setName(request.getParameter("charName"));
        c.setElement(request.getParameter("element"));
        c.setWeaponType(request.getParameter("weaponType"));
        
        try {
            c.setRarity(Integer.parseInt(request.getParameter("rarity")));
        } catch (NumberFormatException e) {
            c.setRarity(0);
        }
        
        c.setDescription(request.getParameter("description"));
        c.setBirthday(request.getParameter("birthday"));
        c.setConstellationName(request.getParameter("constellationName"));
        c.setTitle(request.getParameter("title"));
        c.setOrganization(request.getParameter("organization"));
        c.setReleaseVersion(request.getParameter("releaseVersion"));
        c.setVaEnglish(request.getParameter("vaEnglish"));
        c.setVaJapanese(request.getParameter("vaJapanese"));
        c.setVaChinese(request.getParameter("vaChinese"));
        c.setVaKorean(request.getParameter("vaKorean"));
        c.setIsPublished("true".equals(request.getParameter("isPublished")));

        dao.updateBasicInfo(c);

        // Talents & Constellations
        c.setNormalAttackName(request.getParameter("normalAttackName"));
        c.setNormalAttack(request.getParameter("normalAttack"));
        c.setElementalSkillName(request.getParameter("elementalSkillName"));
        c.setElementalSkill(request.getParameter("elementalSkill"));
        c.setElementalBurstName(request.getParameter("elementalBurstName"));
        c.setElementalBurst(request.getParameter("elementalBurst"));

        c.setC1Name(request.getParameter("constellation1Title"));
        c.setC1Description(request.getParameter("constellation1"));
        c.setC2Name(request.getParameter("constellation2Title"));
        c.setC2Description(request.getParameter("constellation2"));
        c.setC3Name(request.getParameter("constellation3Title"));
        c.setC3Description(request.getParameter("constellation3"));
        c.setC4Name(request.getParameter("constellation4Title"));
        c.setC4Description(request.getParameter("constellation4"));
        c.setC5Name(request.getParameter("constellation5Title"));
        c.setC5Description(request.getParameter("constellation5"));
        c.setC6Name(request.getParameter("constellation6Title"));
        c.setC6Description(request.getParameter("constellation6"));

        dao.updateTalentsAndConstellations(c);

        // Passives
        dao.deletePassivesByCharacterId(characterId);
        
        String[] passiveTitles = request.getParameterValues("newPassiveTitles");
        String[] passiveDescs = request.getParameterValues("newPassiveDescs");
        String[] passiveVisibilities = request.getParameterValues("passiveVisibilities");

        if (passiveTitles != null) {
            for (int i = 0; i < passiveTitles.length; i++) {
                String pTitle = passiveTitles[i];
                String pDesc = (passiveDescs != null && i < passiveDescs.length) ? passiveDescs[i] : "";
                boolean pVis = (passiveVisibilities != null && i < passiveVisibilities.length) ? Boolean.parseBoolean(passiveVisibilities[i]) : false;

                Passive p = new Passive(0, characterId, pTitle, pDesc, "", pVis);
                dao.insertPassive(p);
            }
        }

        response.sendRedirect("character-detail?id=" + characterId);
    }
}