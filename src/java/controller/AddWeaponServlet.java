package controller;

import dao.WeaponDAO;
import model.Weapon;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "AddWeaponServlet", urlPatterns = {"/addWeapon"})
public class AddWeaponServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Tạo một ID nháp độc nhất (Dựa vào thời gian thực để không bị trùng)
        String draftId = "draft-weapon-" + System.currentTimeMillis();
        
        // 2. Khởi tạo đối tượng Vũ khí bản nháp với thông tin mặc định
        Weapon draftWeapon = new Weapon();
        draftWeapon.setWeaponId(draftId);
        draftWeapon.setName("New Draft Weapon");
        draftWeapon.setWeaponType("unknown");
        draftWeapon.setRarity(4);
        draftWeapon.setBaseAtk(0);
        draftWeapon.setSubStatType("unknown");
        draftWeapon.setSubStatValue(0.0f); // Cột bạn vừa thêm
        draftWeapon.setDescription("Edit this draft to add details...");
        draftWeapon.setImageUrl("");

        // 3. Insert trực tiếp bản nháp này vào Database
        WeaponDAO dao = new WeaponDAO();
        dao.insertWeapon(draftWeapon);

        // 4. Giữ nguyên ở trang hiện tại (chỉ cần tải lại danh sách vũ khí)
        // Bản nháp "New Draft Weapon" sẽ hiện ra trên lưới giao diện
        response.sendRedirect("weapons");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}