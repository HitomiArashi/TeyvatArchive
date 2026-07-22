package controller;

import dao.WeaponDAO;
import model.Weapon;
import java.util.List;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "WeaponsServlet", urlPatterns = {"/weapons"})
public class WeaponsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        WeaponDAO dao = new WeaponDAO();
        // Sửa thành getAll() để khớp với WeaponDAO của bạn
        List<Weapon> weaponList = dao.getAll(); 
        
        request.setAttribute("weaponList", weaponList);
        request.getRequestDispatcher("weapons.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}