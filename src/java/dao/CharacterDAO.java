package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.io.File;
import model.Character;
import model.Passive;

public class CharacterDAO {

    // --- HELPER: MAP SQL RESULTSET TO JAVA OBJECT ---
    private Character mapRowToCharacter(ResultSet rs) throws SQLException {
        Character c = new Character();
        
        // 1. Primary Identifiers
        c.setCharacterId(rs.getString("CharacterID"));
        c.setName(rs.getString("Name"));
        c.setElement(rs.getString("Element"));
        c.setWeaponType(rs.getString("WeaponType"));
        c.setRarity(rs.getInt("Rarity"));
        c.setDescription(rs.getString("Description"));

        // 2. Lore & Bio Information
        c.setBirthday(rs.getString("Birthday"));
        c.setConstellationName(rs.getString("ConstellationName"));
        c.setTitle(rs.getString("Title"));
        c.setOrganization(rs.getString("Organization"));
        c.setReleaseVersion(rs.getString("ReleaseVersion"));

        // 3. Voice Actors
        c.setVaEnglish(rs.getString("VaEnglish"));
        c.setVaJapanese(rs.getString("VaJapanese"));
        c.setVaChinese(rs.getString("VaChinese"));
        c.setVaKorean(rs.getString("VaKorean"));

        // 4. Talents
        c.setNormalAttackName(rs.getString("normalAttackName"));
        c.setElementalSkillName(rs.getString("elementalSkillName"));
        c.setElementalBurstName(rs.getString("elementalBurstName"));
        c.setNormalAttack(rs.getString("NormalAttack"));
        c.setElementalSkill(rs.getString("ElementalSkill"));
        c.setElementalBurst(rs.getString("ElementalBurst"));

        // 5. Media
        c.setImageFolderPath(rs.getString("ImageFolderPath"));

        // 6. Constellations
        c.setC1Name(rs.getString("C1Name"));
        c.setC1Description(rs.getString("C1Description"));
        c.setC2Name(rs.getString("C2Name"));
        c.setC2Description(rs.getString("C2Description"));
        c.setC3Name(rs.getString("C3Name"));
        c.setC3Description(rs.getString("C3Description"));
        c.setC4Name(rs.getString("C4Name"));
        c.setC4Description(rs.getString("C4Description"));
        c.setC5Name(rs.getString("C5Name"));
        c.setC5Description(rs.getString("C5Description"));
        c.setC6Name(rs.getString("C6Name"));
        c.setC6Description(rs.getString("C6Description"));
        
        // 7. Publish state
        c.setIsPublished(rs.getBoolean("is_published"));
        return c;
    }

    // --- GET ALL CHARACTERS ---
    public List<Character> getAll() {
        List<Character> list = new ArrayList<>();
        String query = "SELECT * FROM Characters"; 
        
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                list.add(mapRowToCharacter(rs));
            }
        } catch (Exception e) {
            System.out.println("Error at CharacterDAO.getAll(): " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // --- GET CHARACTER BY ID ---
    public Character getByID(String id) {
        String query = "SELECT * FROM Characters WHERE CharacterID = ?";
        
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Character c = mapRowToCharacter(rs);
                    c.setPassives(getPassivesByCharacterId(id));
                    return c;
                }
            }
        } catch (Exception e) {
            System.out.println("Error at CharacterDAO.getByID(): " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }
    
    // --- COUNT UNKNOWN CHARACTERS ---
    public int countUnknownCharacters() {
        String query = "SELECT COUNT(*) FROM Characters WHERE CharacterID LIKE 'unknown-character%'";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // --- CREATE DRAFT CHARACTER ---
    public String createDraftCharacter(String id, String name) {
        String query = "INSERT INTO Characters (CharacterID, Name, Element, WeaponType, Rarity, is_published, ImageFolderPath) VALUES (?, ?, 'unknown', 'unknown', 5, 0, ?)";
        String folderPath = "/images/characters/" + id + "/";
        
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setString(1, id);
            ps.setString(2, name);
            ps.setString(3, folderPath);
            ps.executeUpdate();
            
            return "SUCCESS";
            
        } catch (Exception e) {
            e.printStackTrace();
            return e.getMessage();
        }
    }
    
    // =========================================
    // PASSIVE TALENTS MANAGEMENT
    // =========================================

    public List<Passive> getPassivesByCharacterId(String characterId) {
        List<Passive> passives = new ArrayList<>();
        String sql = "SELECT * FROM Passives WHERE characterId = ?";
        
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setString(1, characterId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Passive p = new Passive(
                        rs.getInt("passiveId"),
                        rs.getString("characterId"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("imagePath"),
                        rs.getBoolean("isVisible")
                    );
                    passives.add(p);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return passives;
    }

    public void deletePassivesByCharacterId(String characterId) {
        String sql = "DELETE FROM Passives WHERE characterId = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setString(1, characterId);
            ps.executeUpdate();
            
        } catch (Exception e) {
            System.out.println("Error at deletePassivesByCharacterId: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public void insertPassive(Passive p) {
        String sql = "INSERT INTO Passives (characterId, title, description, imagePath, isVisible) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setString(1, p.getCharacterId());
            ps.setString(2, p.getTitle());
            ps.setString(3, p.getDescription());
            ps.setString(4, p.getImagePath()); // Empty string "" passed from servlet
            ps.setBoolean(5, p.isVisible());
            
            ps.executeUpdate();
            
        } catch (Exception e) {
            System.out.println("Error at insertPassive: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    public void updateTalentsAndConstellations(Character c) {
        String sql = "UPDATE Characters SET "
                + "normalAttackName = ?, NormalAttack = ?, "
                + "elementalSkillName = ?, ElementalSkill = ?, "
                + "elementalBurstName = ?, ElementalBurst = ?, "
                + "C1Name = ?, C1Description = ?, "
                + "C2Name = ?, C2Description = ?, "
                + "C3Name = ?, C3Description = ?, "
                + "C4Name = ?, C4Description = ?, "
                + "C5Name = ?, C5Description = ?, "
                + "C6Name = ?, C6Description = ? "
                + "WHERE CharacterID = ?";
        
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setString(1, c.getNormalAttackName());
            ps.setString(2, c.getNormalAttack());
            ps.setString(3, c.getElementalSkillName());
            ps.setString(4, c.getElementalSkill());
            ps.setString(5, c.getElementalBurstName());
            ps.setString(6, c.getElementalBurst());
            
            ps.setString(7, c.getC1Name());
            ps.setString(8, c.getC1Description());
            ps.setString(9, c.getC2Name());
            ps.setString(10, c.getC2Description());
            ps.setString(11, c.getC3Name());
            ps.setString(12, c.getC3Description());
            ps.setString(13, c.getC4Name());
            ps.setString(14, c.getC4Description());
            ps.setString(15, c.getC5Name());
            ps.setString(16, c.getC5Description());
            ps.setString(17, c.getC6Name());
            ps.setString(18, c.getC6Description());
            
            ps.setString(19, c.getCharacterId());
            
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0) {
                System.out.println(">>> [DEBUG] SUCCESS: Updated " + rowsAffected + " rows for talents and constellations.");
            } else {
                System.out.println(">>> [DEBUG] WARNING: No rows updated! Check CharacterID: " + c.getCharacterId());
            }
        } catch (Exception e) {
            System.out.println("Error Update Talents: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    public void updateBasicInfo(Character c) {
        String sql = "UPDATE Characters SET "
                + "Name = ?, Element = ?, WeaponType = ?, Description = ?, "
                + "Birthday = ?, ConstellationName = ?, Title = ?, "
                + "Organization = ?, ReleaseVersion = ?, "
                + "VaEnglish = ?, VaJapanese = ?, VaChinese = ?, VaKorean = ?, "
                + "is_published = ? " 
                + "WHERE CharacterID = ?";
                
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setString(1, c.getName());
            ps.setString(2, c.getElement());
            ps.setString(3, c.getWeaponType());
            ps.setString(4, c.getDescription());
            ps.setString(5, c.getBirthday());
            ps.setString(6, c.getConstellationName());
            ps.setString(7, c.getTitle());
            ps.setString(8, c.getOrganization());
            ps.setString(9, c.getReleaseVersion());
            ps.setString(10, c.getVaEnglish());
            ps.setString(11, c.getVaJapanese());
            ps.setString(12, c.getVaChinese());
            ps.setString(13, c.getVaKorean());
            ps.setBoolean(14, c.isIsPublished());
            ps.setString(15, c.getCharacterId()); 
            
            ps.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error Update Basic Info: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    public boolean updateCharacterId(String oldId, String newId) {
        String sql = "UPDATE Characters SET CharacterId = ? WHERE CharacterId = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            conn.setAutoCommit(false);

            ps.setString(1, newId);
            ps.setString(2, oldId);
            int rows = ps.executeUpdate();

            conn.commit();
            return rows > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public void ensureFolderExists(String absolutePath) {
        File folder = new File(absolutePath);
        if (!folder.exists()) {
            boolean created = folder.mkdirs();
            if (created) {
                System.out.println(">>> [DEBUG] Created new directory at: " + absolutePath);
            }
        }
    }
    
    public void updateImageFolderPath(String id, String path) {
        String sql = "UPDATE Characters SET ImageFolderPath = ? WHERE CharacterID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setString(1, path);
            ps.setString(2, id);
            
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0) {
                System.out.println(">>> [DEBUG] SUCCESS: Updated ImageFolderPath for ID: " + id);
            }
            
        } catch (Exception e) {
            System.out.println("Error at CharacterDAO.updateImageFolderPath(): " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    // Method to delete a character completely
    public void deleteCharacter(String characterId) {
        // 1. Delete child records first (Passives)
        deletePassivesByCharacterId(characterId);
        
        // 2. Delete the main character record
        String sql = "DELETE FROM Characters WHERE characterId = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement st = conn.prepareStatement(sql)) {
            st.setString(1, characterId);
            st.executeUpdate();
        } catch (Exception e) { // Đổi từ SQLException thành Exception để bắt cả ClassNotFoundException
            System.out.println("Error deleting character: " + e.getMessage());
            e.printStackTrace();
        }
    }
}