package controller;

import dao.ArtifactDAO;
import dao.CharacterDAO;
import dao.EnemyDAO;
import dao.WeaponDAO;
import dao.AccountDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    private final CharacterDAO characterDAO = new CharacterDAO();
    private final WeaponDAO weaponDAO = new WeaponDAO();
    private final ArtifactDAO artifactDAO = new ArtifactDAO();
    private final EnemyDAO enemyDAO = new EnemyDAO();
    private final dao.AccountDAO accountDAO = new dao.AccountDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        jakarta.servlet.http.HttpSession session = request.getSession();
        model.Account currentUser = (model.Account) session.getAttribute("currentUser");
        boolean isMod = (currentUser != null && "Moderator".equals(currentUser.getRole()));
        
        // 1. Get the current selected category from the URL parameter (default to 'character' if null)
        String currentType = request.getParameter("type");
        if (currentType == null || currentType.trim().isEmpty()) {
            currentType = "character";
        }

        // 2. Only fetch the data needed for the active view to keep it optimized
        switch (currentType.toLowerCase()) {
            case "weapon":
                request.setAttribute("itemList", weaponDAO.getAll());
                break;
            case "artifact":
                request.setAttribute("itemList", artifactDAO.getAll());
                break;
            case "enemy":
                request.setAttribute("itemList", enemyDAO.getAll());
                break;
                
            case "account":
                // Fetch all system accounts from the database and bind them to the request
                request.setAttribute("itemList", accountDAO.getAllAccounts());
                break;

            case "character":
            default:
                request.setAttribute("itemList", characterDAO.getAll());
                currentType = "character"; // fallback safeguard
                break;
        }

        // 3. Pass the active type string back so the JSP knows which template structure to loop over
        request.setAttribute("activeType", currentType);

        // 4. Forward to the presentation view
        request.getRequestDispatcher("home.jsp").forward(request, response);
    }
}