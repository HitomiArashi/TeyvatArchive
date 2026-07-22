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
        // Đã bổ sung Email vào câu lệnh truy vấn
        String query = "SELECT Username, Password, Role, BanUntil, Email FROM Accounts WHERE Username = ? AND Password = ?";
        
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
                    acc.setBanUntil(rs.getTimestamp("BanUntil"));
                    
                    // Lấy dữ liệu Email từ Database và lưu vào Model
                    acc.setEmail(rs.getString("Email")); 
                    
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
        String query = "SELECT * FROM Accounts";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Account acc = new Account();
                acc.setUsername(rs.getString("Username"));
                acc.setPassword(rs.getString("Password"));
                acc.setRole(rs.getString("Role"));
                acc.setBanUntil(rs.getTimestamp("BanUntil"));
                acc.setEmail(rs.getString("Email"));
                list.add(acc);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public boolean updateRole(String username, String newRole) {
        // Câu lệnh SQL cập nhật cột Role của bảng Accounts
        String query = "UPDATE Accounts SET Role = ? WHERE Username = ?";
        
        // Sử dụng try-with-resources để tự động đóng kết nối (giống chuẩn bạn đang dùng ở AddItemServlet)
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            // Truyền giá trị vào các dấu ? trong câu lệnh SQL
            ps.setString(1, newRole);
            ps.setString(2, username);
            
            // Thực thi lệnh UPDATE và kiểm tra xem có dòng nào bị ảnh hưởng không
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } catch (Exception e) {
            System.out.println("Lỗi tại AccountDAO.updateRole: " + e.getMessage());
            e.printStackTrace();
        }
        
        return false;
    }
    
    // =====================================================================
    // CÁC HÀM PHỤC VỤ CHỨC NĂNG ĐĂNG KÝ (REGISTER & OTP)
    // =====================================================================

    /**
     * Kiểm tra xem Username đã tồn tại trong database hay chưa.
     * @return true nếu đã bị trùng, false nếu có thể sử dụng.
     */
    public boolean isUsernameTaken(String username) {
        String query = "SELECT 1 FROM Accounts WHERE Username = ?";
        try (java.sql.Connection conn = dao.DBContext.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setString(1, username);
            try (java.sql.ResultSet rs = ps.executeQuery()) {
                return rs.next(); // Nếu rs.next() có dữ liệu nghĩa là username đã tồn tại
            }
        } catch (Exception e) {
            System.out.println("Lỗi tại isUsernameTaken: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Kiểm tra xem Email đã được đăng ký cho tài khoản nào chưa.
     * @return true nếu đã bị trùng, false nếu có thể sử dụng.
     */
    public boolean isEmailTaken(String email) {
        String query = "SELECT 1 FROM Accounts WHERE Email = ?";
        try (java.sql.Connection conn = dao.DBContext.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setString(1, email);
            try (java.sql.ResultSet rs = ps.executeQuery()) {
                return rs.next(); 
            }
        } catch (Exception e) {
            System.out.println("Lỗi tại isEmailTaken: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Tạo tài khoản mới vào database. Mặc định quyền luôn là 'Viewer'.
     * @return true nếu thêm thành công, false nếu thất bại.
     */
    public boolean registerNewAccount(String username, String password, String email) {
        // Cột BanUntil sẽ mặc định là NULL trong SQL nên không cần truyền vào
        String query = "INSERT INTO Accounts (Username, Password, Role, Email) VALUES (?, ?, 'Viewer', ?)";
        try (java.sql.Connection conn = dao.DBContext.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, email);
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } catch (Exception e) {
            System.out.println("Lỗi tại registerNewAccount: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    
    // =====================================================================
    // CÁC HÀM PHỤC VỤ CHỨC NĂNG QUẢN TRỊ TÀI KHOẢN (MANAGE ACCOUNTS)
    // =====================================================================

    /**
     * Cập nhật mật khẩu mới cho tài khoản
     */
    public boolean changePassword(String username, String newPassword) {
        String query = "UPDATE Accounts SET Password = ? WHERE Username = ?";
        try (java.sql.Connection conn = dao.DBContext.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, newPassword);
            ps.setString(2, username);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            System.out.println("Lỗi tại AccountDAO.changePassword: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Cấm tài khoản trong một khoảng thời gian (phút)
     */
    public boolean banAccount(String username, int banDurationMinutes) {
        String query = "UPDATE Accounts SET BanUntil = ? WHERE Username = ?";
        try (java.sql.Connection conn = dao.DBContext.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(query)) {
            
            // Tính toán thời gian hết hạn ban
            java.util.Calendar cal = java.util.Calendar.getInstance();
            cal.add(java.util.Calendar.MINUTE, banDurationMinutes);
            java.sql.Timestamp banUntilTime = new java.sql.Timestamp(cal.getTimeInMillis());
            
            ps.setTimestamp(1, banUntilTime);
            ps.setString(2, username);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            System.out.println("Lỗi tại AccountDAO.banAccount: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Gỡ cấm (Unban) tài khoản
     */
    public boolean unbanAccount(String username) {
        String query = "UPDATE Accounts SET BanUntil = NULL WHERE Username = ?";
        try (java.sql.Connection conn = dao.DBContext.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, username);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            System.out.println("Lỗi tại AccountDAO.unbanAccount: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Xóa vĩnh viễn tài khoản
     */
    public boolean deleteAccount(String username) {
        String query = "DELETE FROM Accounts WHERE Username = ?";
        try (java.sql.Connection conn = dao.DBContext.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, username);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            System.out.println("Lỗi tại AccountDAO.deleteAccount: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
}
