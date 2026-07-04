package dao;

import dao.DBContext;
import model.ArtifactSet;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ArtifactDAO {
    
    public List<ArtifactSet> getAll() {
        List<ArtifactSet> list = new ArrayList<>();
        String query = "SELECT SetID, SetName, TwoPieceBonus, FourPieceBonus, ImageURL, Rarity FROM ArtifactSets";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new ArtifactSet(
                    rs.getInt("SetID"), rs.getString("SetName"),
                    rs.getString("TwoPieceBonus"), rs.getString("FourPieceBonus"), rs.getString("ImageURL"), rs.getInt("Rarity")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public ArtifactSet getById(int setId) {
        String query = "SELECT SetName, TwoPieceBonus, FourPieceBonus, ImageURL, Rarity FROM ArtifactSets WHERE SetID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, setId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new ArtifactSet(
                        setId, rs.getString("SetName"),
                        rs.getString("TwoPieceBonus"), rs.getString("FourPieceBonus"), rs.getString("ImageURL"), rs.getInt("Rarity")
                    );
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}