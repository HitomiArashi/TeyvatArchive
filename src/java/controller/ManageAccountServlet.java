package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import dao.AccountDAO;

@WebServlet(name = "ManageAccountServlet", urlPatterns = {"/manage-account"})
public class ManageAccountServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String actionType = request.getParameter("actionType");
        String targetUser = request.getParameter("targetUser");
        
        // Kiểm tra an toàn, tránh lỗi NullPointerException
        if (actionType == null || targetUser == null) {
            response.sendRedirect("home?type=account");
            return;
        }

        AccountDAO dao = new AccountDAO();

        try {
            // Điều phối logic gọi trực tiếp xuống DAO bằng switch-case
            switch (actionType) {
                case "changeRole":
                    // Nếu nút gạt bật, request nhận "Moderator". Nếu tắt, request trả về null.
                    String checkboxRole = request.getParameter("newRole");
                    String newRole = (checkboxRole != null) ? "Moderator" : "Viewer";
                    dao.updateRole(targetUser, newRole);
                    break;
                    
                case "changePassword":
                    String newPassword = request.getParameter("newPassword");
                    dao.changePassword(targetUser, newPassword);
                    break;
                    
                case "banAccount":
                    int minutes = Integer.parseInt(request.getParameter("banDuration"));
                    // Nếu là vô thời hạn (-1), gán thời gian khóa bằng 100 năm (khoảng 52 triệu phút)
                    if (minutes == -1) {
                        minutes = 52560000; 
                    }
                    dao.banAccount(targetUser, minutes);
                    break;
                    
                case "unbanAccount":
                    dao.unbanAccount(targetUser);
                    break;
                    
                case "deleteAccount":
                    dao.deleteAccount(targetUser);
                    break;
            }
        } catch (Exception e) {
            System.out.println("Lỗi tại ManageAccountServlet: " + e.getMessage());
            e.printStackTrace();
        }

        // Thực thi xong, điều hướng về lại giao diện quản trị
        response.sendRedirect("home?type=account");
    }
}