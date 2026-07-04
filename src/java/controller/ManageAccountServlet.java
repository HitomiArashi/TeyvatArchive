package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import java.util.Calendar;
import dao.DBContext;

@WebServlet(name = "ManageAccountServlet", urlPatterns = {"/manage-account"})
public class ManageAccountServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String actionType = request.getParameter("actionType");
        String targetUser = request.getParameter("targetUser");
        
        String query = "";
        boolean isBan = "banAccount".equals(actionType);
        boolean isPw = "changePassword".equals(actionType);
        boolean isDel = "deleteAccount".equals(actionType);

        if (isPw) {
            query = "UPDATE Accounts SET Password = ? WHERE Username = ?";
        } else if (isBan) {
            query = "UPDATE Accounts SET BanUntil = ? WHERE Username = ?";
        } else if (isDel) {
            query = "DELETE FROM Accounts WHERE Username = ?";
        }

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            if (isPw) {
                ps.setString(1, request.getParameter("newPassword"));
                ps.setString(2, targetUser);
            } else if (isBan) {
                int minutes = Integer.parseInt(request.getParameter("banDuration"));
                Calendar cal = Calendar.getInstance();
                cal.add(Calendar.MINUTE, minutes);
                Timestamp banUntilTime = new Timestamp(cal.getTimeInMillis());
                
                ps.setTimestamp(1, banUntilTime);
                ps.setString(2, targetUser);
            } else if (isDel) {
                ps.setString(1, targetUser);
            }
            
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("home?type=account");
    }
}