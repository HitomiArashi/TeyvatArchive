/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

/**
 *
 * @author manhh
 */
import dao.DBContext;
import model.Account;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AccountDAO {

    /**
     * Authenticates a user based on username and password.
     */
    public Account login(String username, String password) {
        // Updated query to include BanUntil
        String query = "SELECT Username, Password, Role, BanUntil FROM Accounts WHERE Username = ? AND Password = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, username);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Account acc = new Account();
                    acc.setUsername(rs.getString("Username"));
                    acc.setPassword(rs.getString("Password"));
                    acc.setRole(rs.getString("Role"));
                    // Extract the BanUntil timestamp from the database
                    acc.setBanUntil(rs.getTimestamp("BanUntil"));
                    return acc;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * Retrieves all accounts in the database for the Moderator's Account Management list.
     */
    public java.util.List<Account> getAllAccounts() {
        java.util.List<Account> list = new java.util.ArrayList<>();
        String query = "SELECT Username, Password, Role, BanUntil FROM Accounts";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Account acc = new Account();
                acc.setUsername(rs.getString("Username"));
                acc.setPassword(rs.getString("Password"));
                acc.setRole(rs.getString("Role"));
                acc.setBanUntil(rs.getTimestamp("BanUntil"));
                list.add(acc);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
