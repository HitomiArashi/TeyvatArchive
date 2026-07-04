package dao;

import dao.DBContext;
import model.Enemy;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class EnemyDAO {

    public List<Enemy> getAll() {
        List<Enemy> list = new ArrayList<>();
        String query = "SELECT EnemyID, Name, Category, Description, ImageURL FROM Enemies";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Enemy(
                    rs.getInt("EnemyID"), rs.getString("Name"),
                    rs.getString("Category"), rs.getString("Description"), rs.getString("ImageURL")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public Enemy getById(int enemyId) {
        String query = "SELECT Name, Category, Description, ImageURL FROM Enemies WHERE EnemyID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, enemyId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Enemy(
                        enemyId, rs.getString("Name"),
                        rs.getString("Category"), rs.getString("Description"), rs.getString("ImageURL")
                    );
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}