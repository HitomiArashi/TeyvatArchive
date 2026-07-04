package dao;

import dao.DBContext;
import model.Weapon;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class WeaponDAO {
    
    public List<Weapon> getAll() {
        List<Weapon> list = new ArrayList<>();
        String query = "SELECT WeaponID, Name, WeaponType, Rarity, BaseATK, SubStatType, Description, ImageURL FROM Weapons";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Weapon(
                    rs.getInt("WeaponID"), rs.getString("Name"), rs.getString("WeaponType"),
                    rs.getInt("Rarity"), rs.getInt("BaseATK"), rs.getString("SubStatType"),
                    rs.getString("Description"), rs.getString("ImageURL")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public Weapon getById(int weaponId) {
        String query = "SELECT Name, WeaponType, Rarity, BaseATK, SubStatType, Description, ImageURL FROM Weapons WHERE WeaponID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, weaponId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Weapon(
                        weaponId, rs.getString("Name"), rs.getString("WeaponType"),
                        rs.getInt("Rarity"), rs.getInt("BaseATK"), rs.getString("SubStatType"),
                        rs.getString("Description"), rs.getString("ImageURL")
                    );
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}