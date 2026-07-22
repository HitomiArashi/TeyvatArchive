package dao;

import model.Weapon;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class WeaponDAO {
    
    // Lấy toàn bộ danh sách vũ khí
    public List<Weapon> getAll() {
        List<Weapon> list = new ArrayList<>();
        String query = "SELECT WeaponID, Name, WeaponType, Rarity, BaseATK, SubStatType, SubStatValue, Description, ImageURL FROM Weapons";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Weapon(
                    rs.getString("WeaponID"), rs.getString("Name"), rs.getString("WeaponType"),
                    rs.getInt("Rarity"), rs.getInt("BaseATK"), rs.getString("SubStatType"), rs.getFloat("SubStatValue"),
                    rs.getString("Description"), rs.getString("ImageURL")
                ));
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return list;
    }

    // Lấy chi tiết một vũ khí theo ID (ID giờ là String)
    public Weapon getById(String weaponId) {
        String query = "SELECT Name, WeaponType, Rarity, BaseATK, SubStatType, Description, ImageURL FROM Weapons WHERE WeaponID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            // Set giá trị String cho dấu chấm hỏi (?) trong câu Query
            ps.setString(1, weaponId);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Weapon(
                        weaponId, rs.getString("Name"), rs.getString("WeaponType"),
                        rs.getInt("Rarity"), rs.getInt("BaseATK"), rs.getString("SubStatType"), rs.getFloat("SubStatValue"),
                        rs.getString("Description"), rs.getString("ImageURL")
                    );
                }
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return null;
    }

    // Xóa vũ khí (Cần thiết cho DeleteWeaponServlet)
    public void deleteWeapon(String weaponId) {
        String query = "DELETE FROM Weapons WHERE WeaponID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, weaponId);
            ps.executeUpdate();
            
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
    }
    
    // Thêm mới một vũ khí vào Database
    public void insertWeapon(Weapon w) {
        // Bao gồm cả cột SubStatValue mới thêm vào DB
        String query = "INSERT INTO Weapons (WeaponID, Name, WeaponType, Rarity, BaseATK, SubStatType, SubStatValue, Description, ImageURL) "
                     + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, w.getWeaponId());
            ps.setString(2, w.getName());
            ps.setString(3, w.getWeaponType());
            ps.setInt(4, w.getRarity());
            ps.setInt(5, w.getBaseAtk());
            ps.setString(6, w.getSubStatType());
            ps.setFloat(7, w.getSubStatValue());
            ps.setString(8, w.getDescription());
            ps.setString(9, w.getImageUrl());
            
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}