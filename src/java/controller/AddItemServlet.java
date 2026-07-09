package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import dao.DBContext; // Change this to match your actual database connection class package

@WebServlet(name = "AddItemServlet", urlPatterns = {"/add-item"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class AddItemServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Collect form metadata
        String categoryType = request.getParameter("categoryType");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        
        // Form field rules fallbacks
        String element = request.getParameter("element");
        String weaponType = request.getParameter("weaponType");
        String rarityStr = request.getParameter("rarity"); 
        String enemyCategory = request.getParameter("enemyCategory");
        int rarity = (rarityStr != null) ? Integer.parseInt(rarityStr) : 0;

        // --- PASTE THIS INSIDE YOUR DOPOST METHOD TO REPLACE THE IMAGE PROCESSING BLOCK ---
        String savedImagePath = "";
        Part filePart = request.getPart("imageFile");

        if (filePart != null && filePart.getSize() > 0 && !filePart.getSubmittedFileName().isEmpty()) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String cleanName = name.trim().toLowerCase().replaceAll("\\s+", "");

            // 1. Establish the clean subfolder path structure
            // --- REPLACE YOUR CURRENT SUBFOLDER BLOCK WITH THIS ONE ---
            String subFolder = "images/" + categoryType + "s/";

            if ("character".equals(categoryType)) {
                subFolder = "images/characters/" + cleanName + "/";
            } else if ("enemy".equals(categoryType)) {
                // Explicitly override the spelling error from "enemys" to "enemies"
                subFolder = "images/enemies/";
            } else if ("artifact".equals(categoryType)) {
                subFolder = "images/artifacts/";
            }

            // 2. PATH A: Tomcat's active running folder (makes image appear IMMEDIATELY)
            String tomcatRuntimePath = request.getServletContext().getRealPath("");
            String tomcatUploadDir = tomcatRuntimePath + File.separator + subFolder;

            File tomcatDir = new File(tomcatUploadDir);
            if (!tomcatDir.exists()) tomcatDir.mkdirs();

            // Write the file to Tomcat's active running directory
            filePart.write(tomcatUploadDir + File.separator + fileName);

            // 3. PORTABLE PATH B: Dynamically locate your actual NetBeans source project folder
            try {
                File currentRuntimeFolder = new File(tomcatRuntimePath);
                // Trace back up out of Tomcat's temporary build/deployment/target folders
                // to locate the root "GenshinAssignment" project folder directory on any machine.
                File projectRoot = null;
                File checkFolder = currentRuntimeFolder;

                while (checkFolder != null) {
                    File webFolderCheck = new File(checkFolder, "web");
                    // Make sure it finds a "web" folder, but NOT the one inside the "build" directory!
                    if (webFolderCheck.exists() && webFolderCheck.isDirectory() && !checkFolder.getName().equals("build")) {
                        projectRoot = checkFolder;
                        break;
                    }
                    checkFolder = checkFolder.getParentFile();
                }

                if (projectRoot != null) {
                    String sourceUploadDir = projectRoot.getAbsolutePath() + File.separator + "web" + File.separator + subFolder;
                    File sourceDir = new File(sourceUploadDir);
                    if (!sourceDir.exists()) sourceDir.mkdirs();

                    // Securely mirror the file back over to your portable source folder
                    java.nio.file.Files.copy(
                        Paths.get(tomcatUploadDir + File.separator + fileName),
                        Paths.get(sourceUploadDir + File.separator + fileName),
                        java.nio.file.StandardCopyOption.REPLACE_EXISTING
                    );
                    System.out.println("Portable Source Copy Successful at: " + sourceUploadDir);
                } else {
                    System.out.println("Could not resolve project root development folder source structure.");
                }
            } catch (Exception ex) {
                System.out.println("Portable source mirror bypassed: " + ex.getMessage());
            }

            // This clean path string gets saved to your SQL Server database URL column
            savedImagePath = subFolder + fileName;

        } else {
            // Standard system fallbacks if the moderator didn't select an image file
            if ("character".equals(categoryType)) {
                savedImagePath = "images/characters/default-avatar.png";
            } else {
                savedImagePath = "images/" + categoryType + "s/default-" + categoryType + ".png";
            }
        }

        // 3. Database Persistent Layer Operations
        String query = "";
        switch (categoryType) {
            case "character":
                query = "INSERT INTO Characters (Name, Element, WeaponType, Rarity, Description, ImageURL) VALUES (?, ?, ?, ?, ?, ?)";
                break;
            case "weapon":
                query = "INSERT INTO Weapons (Name, WeaponType, Rarity, ImageURL, Description) VALUES (?, ?, ?, ?, ?)";
                break;
            case "artifact":
                query = "INSERT INTO ArtifactSets (SetName, Rarity, ImageURL) VALUES (?, ?, ?)";
                break;
            case "enemy":
                query = "INSERT INTO Enemies (Name, Category, Description, ImageURL) VALUES (?, ?, ?, ?)";
                break;
        }

        try (Connection conn = DBContext.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            if ("character".equals(categoryType)) {
                ps.setString(1, name);
                ps.setString(2, element);
                ps.setString(3, weaponType);
                ps.setInt(4, rarity);
                ps.setString(5, description);
                ps.setString(6, savedImagePath);
            } else if ("weapon".equals(categoryType)) {
                ps.setString(1, name);
                ps.setString(2, weaponType);
                ps.setInt(3, rarity);
                ps.setString(4, savedImagePath);
                ps.setString(5, description);
            } else if ("artifact".equals(categoryType)) {
                ps.setString(1, name);
                ps.setInt(2, rarity);
                ps.setString(3, savedImagePath);
            } else if ("enemy".equals(categoryType)) {
                ps.setString(1, name);
                ps.setString(2, enemyCategory);
                ps.setString(3, description);
                ps.setString(4, savedImagePath);
            }
            
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Send the moderator back to the freshly updated archive dashboard tab
        response.sendRedirect("home?type=" + categoryType);
    }
}