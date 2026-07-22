package controller;

import dao.CharacterDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "AddCharacterServlet", urlPatterns = {"/addCharacter"})
public class AddCharacterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        CharacterDAO dao = new CharacterDAO();
        
        int draftCount = dao.countUnknownCharacters();
        int newNumber = draftCount + 1;
        
        String newId = "unknown-character-" + newNumber;
        String newName = "Unknown Character " + newNumber;
        
        // Nhận kết quả từ DAO
        String result = dao.createDraftCharacter(newId, newName);
        
        if ("SUCCESS".equals(result)) {
            // Nếu thành công, quay về danh sách bình thường
            response.sendRedirect("characters");
        } else {
            // Nếu thất bại, in thẳng lỗi ra màn hình trình duyệt
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<div style='background:#1e1e1e; padding:30px; border-left: 5px solid #e74c3c; font-family:sans-serif; color:#ecf0f1; max-width: 600px; margin: 50px auto; border-radius: 8px;'>");
            response.getWriter().println("<h2 style='color:#e74c3c;'>Thêm bản nháp thất bại!</h2>");
            response.getWriter().println("<p><b>Nguyên nhân từ SQL Server:</b><br> <span style='color:#f1c40f;'>" + result + "</span></p>");
            response.getWriter().println("<p style='color:#bdc3c7; font-size: 14px;'><i>💡 Gợi ý: Hãy mở SQL Server lên. Đảm bảo rằng bạn đã chạy lệnh tạo cột <b>is_published</b>. Đồng thời, hãy kiểm tra xem có cột dữ liệu nào đang bị ép buộc là <b>NOT NULL</b> không. Đối với hệ thống có bản nháp, các cột thông tin phụ nên được <b>Allow Nulls</b>.</i></p>");
            response.getWriter().println("<br><button onclick='window.history.back()' style='padding:10px 20px; background:#3498db; color:white; border:none; border-radius:5px; cursor:pointer;'>Quay lại</button>");
            response.getWriter().println("</div>");
        }
    }
}