package controller;

import dao.CharacterDAO;
import model.Character;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "DetailServlet", urlPatterns = {"/detail"})
public class CharacterDetailServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        try {
            String idRaw = request.getParameter("id");
            if (idRaw != null) {
                int id = Integer.parseInt(idRaw);
                
                // Gọi CharacterDAO và hàm getByID chuẩn của bạn
                CharacterDAO charDAO = new CharacterDAO();
                Character character = charDAO.getByID(id); 
                
                if (character != null) {
                    // Đẩy dữ liệu nhân vật (đã kèm list Constellations) sang request
                    request.setAttribute("chosenChar", character);
                    
                    // Điều hướng sang trang hiển thị chi tiết
                    request.getRequestDispatcher("characterDetail.jsp").forward(request, response);
                    return;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        // Nếu có lỗi hoặc không tìm thấy, quay về trang chủ
        response.sendRedirect("home");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}