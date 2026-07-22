package controller;

import dao.CharacterDAO;
import model.Account;
import model.Character;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "CharactersServlet", urlPatterns = {"/characters"})
public class CharactersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        CharacterDAO dao = new CharacterDAO();
        List<Character> allList = dao.getAll(); 
        
        // 1. Kiểm tra quyền của người dùng hiện tại
        HttpSession session = request.getSession();
        Account currentAcc = (Account) session.getAttribute("currentUser");
        boolean isMod = false;
        
        if (currentAcc != null) {
            String role = currentAcc.getRole();
            if ("Admin".equalsIgnoreCase(role) || "Moderator".equalsIgnoreCase(role) || "Host".equalsIgnoreCase(role)) {
                isMod = true;
            }
        }
        
        // 2. Lọc danh sách hiển thị
        List<Character> displayList = new ArrayList<>();
        for (Character c : allList) {
            if (isMod) {
                // Mod thấy hết (bao gồm cả draft)
                displayList.add(c);
            } else {
                // Viewer chỉ thấy những hồ sơ đã Published
                if (c.isIsPublished()) {
                    displayList.add(c);
                }
            }
        }
        
        request.setAttribute("characterList", displayList);
        request.getRequestDispatcher("characters.jsp").forward(request, response);
    }
}