package dao;

import dao.DBContext;
import model.Character;
import model.Constellation;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CharacterDAO {

    public List<Character> getAll() {
        List<Character> list = new ArrayList<>();
        String query = "SELECT CharacterID, Name, Element, WeaponType, Rarity, Description, ImageURL FROM Characters";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Character(
                    rs.getInt("CharacterID"), rs.getString("Name"), rs.getString("Element"),
                    rs.getString("WeaponType"), rs.getInt("Rarity"), rs.getString("Description"), rs.getString("ImageURL")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public model.Character getByID(int characterId) {
    model.Character character = null;
    String charQuery = "SELECT * FROM Characters WHERE CharacterID = ?";
    String constQuery = "SELECT * FROM Constellations WHERE CharacterID = ? ORDER BY Number ASC";
    
    try (Connection conn = DBContext.getConnection()) {
        // 1. Fetch the main character data record
            try (PreparedStatement ps = conn.prepareStatement(charQuery)) {
                ps.setInt(1, characterId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        character = new model.Character();
                        character.setCharacterId(rs.getInt("CharacterID"));
                        character.setName(rs.getString("Name"));
                        character.setElement(rs.getString("Element"));
                        character.setWeaponType(rs.getString("WeaponType"));
                        character.setRarity(rs.getInt("Rarity"));
                        character.setImageUrl(rs.getString("ImageURL"));
                        character.setDescription(rs.getString("Description"));
                    }
                }
            }

            // 2. If character exists, fetch all corresponding constellations
            if (character != null) {
                java.util.List<model.Constellation> constList = new java.util.ArrayList<>();
                try (PreparedStatement ps = conn.prepareStatement(constQuery)) {
                    ps.setInt(1, characterId);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            model.Constellation c = new model.Constellation();
                            c.setConstellationId(rs.getInt("ConstellationID"));
                            c.setCharacterId(rs.getInt("CharacterID"));
                            c.setNumber(rs.getInt("Number"));
                            c.setName(rs.getString("Name"));
                            c.setDescription(rs.getString("Description"));
                            c.setImageUrl(rs.getString("ImageURL"));
                            constList.add(c);
                        }
                    }
                }
                // Attach the completed list straight to our main character profile instance
                character.setConstellations(constList);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return character;
    }
}