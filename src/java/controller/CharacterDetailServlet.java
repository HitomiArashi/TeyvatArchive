package controller;

import dao.CharacterDAO;
import model.Account;
import model.Character;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "CharacterDetailServlet", urlPatterns = {"/character-detail"})
public class CharacterDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String characterId = request.getParameter("id");
        
        if (characterId == null || characterId.trim().isEmpty()) {
            response.sendRedirect("characters");
            return;
        }

        CharacterDAO dao = new CharacterDAO();
        Character character = dao.getByID(characterId);
        
        if (character != null) {
            // --- BẮT ĐẦU: TỰ ĐỘNG TẠO FOLDER PHÒNG NGỪA ---
            String folderPath = character.getImageFolderPath();
            if (folderPath != null && !folderPath.trim().isEmpty()) {
                String realPath = getServletContext().getRealPath(folderPath);
                if (realPath != null) {
                    dao.ensureFolderExists(realPath);
                }
            }
            // --- KẾT THÚC ---
            
            // Kiểm tra quyền (Để bật/tắt nút Edit)
            HttpSession session = request.getSession();
            Account currentAcc = (Account) session.getAttribute("currentUser");
            boolean isMod = false;
            
            if (currentAcc != null) {
                String role = currentAcc.getRole();
                if ("Admin".equalsIgnoreCase(role) || "Moderator".equalsIgnoreCase(role) || "Host".equalsIgnoreCase(role)) {
                    isMod = true;
                }
            }
            
            // Nếu là Viewer mà lại đòi xem file nháp (Un-published) thì đá về danh sách
            if (!isMod && !character.isIsPublished()) {
                response.sendRedirect("characters");
                return;
            }
            
            request.setAttribute("charData", character);
            request.setAttribute("isMod", isMod); 
            request.getRequestDispatcher("characterDetail.jsp").forward(request, response);
        } else {
            response.sendRedirect("characters");
        }
    }
}