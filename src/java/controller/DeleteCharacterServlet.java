package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import dao.CharacterDAO;

@WebServlet(name = "DeleteCharacterServlet", urlPatterns = {"/deleteCharacter"})
public class DeleteCharacterServlet extends HttpServlet {

    private void deleteDirectory(File dir) {
        File[] contents = dir.listFiles();
        if (contents != null) {
            for (File file : contents) {
                deleteDirectory(file);
            }
        }
        dir.delete();
    }

    private void deleteCharacterFiles(String id, String deployRoot, String sourceRoot, CharacterDAO dao) {
        dao.deleteCharacter(id);

        File deployDir = new File(deployRoot, id);
        if (deployDir.exists()) {
            deleteDirectory(deployDir);
        }

        File sourceDir = new File(sourceRoot, id);
        if (sourceDir.exists()) {
            deleteDirectory(sourceDir);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        CharacterDAO dao = new CharacterDAO();
        String deployRoot = getServletContext().getRealPath("/images/characters/");
        String sourceRoot = deployRoot.replace("build" + File.separator + "web", "web")
                                      .replace("build\\web", "web")
                                      .replace("build/web", "web");

        String[] deleteIds = request.getParameterValues("deleteIds");
        String id = request.getParameter("id");

        if (deleteIds != null && deleteIds.length > 0) {
            for (String charId : deleteIds) {
                deleteCharacterFiles(charId, deployRoot, sourceRoot, dao);
            }
        } else if (id != null && !id.isEmpty()) {
            deleteCharacterFiles(id, deployRoot, sourceRoot, dao);
        }

        response.sendRedirect("characters");
    }
}