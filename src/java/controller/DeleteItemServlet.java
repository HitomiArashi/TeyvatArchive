package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import dao.DBContext; // Verify this matches your database connector class package

@WebServlet(name = "DeleteItemsServlet", urlPatterns = {"/delete-items"})
public class DeleteItemServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Find out which tab category the deletion request came from
        String categoryType = request.getParameter("categoryType");
        
        // 2. Extract the checked ID array string values
        String[] selectedIds = request.getParameterValues("selectedIds");

        if (selectedIds != null && selectedIds.length > 0) {
            String tableName = "";
            String primaryKeyName = "";

            // Map target category values directly to your database schema fields
            switch (categoryType) {
                case "character":
                    tableName = "Characters";
                    primaryKeyName = "CharacterID";
                    break;
                case "weapon":
                    tableName = "Weapons";
                    primaryKeyName = "WeaponID";
                    break;
                case "artifact":
                    tableName = "ArtifactSets";
                    primaryKeyName = "SetID"; // Make sure this matches your exact Artifact Primary Key column!
                    break;
                case "enemy":
                    tableName = "Enemies";
                    primaryKeyName = "EnemyID";
                    break;
            }

            if (!tableName.isEmpty()) {
                // Dynamically build a bulk parameters query placeholder template: e.g. "DELETE FROM Characters WHERE CharacterID IN (?, ?, ?)"
                StringBuilder queryBuilder = new StringBuilder("DELETE FROM " + tableName + " WHERE " + primaryKeyName + " IN (");
                for (int i = 0; i < selectedIds.length; i++) {
                    queryBuilder.append("?");
                    if (i < selectedIds.length - 1) {
                        queryBuilder.append(",");
                    }
                }
                queryBuilder.append(")");

                try (Connection conn = DBContext.getConnection();
                     PreparedStatement ps = conn.prepareStatement(queryBuilder.toString())) {
                    
                    // Inject our array of parsed integer IDs into our parameterized query statement strings
                    for (int i = 0; i < selectedIds.length; i++) {
                        ps.setInt(i + 1, Integer.parseInt(selectedIds[i]));
                    }
                    
                    ps.executeUpdate();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        // Return the moderator instantly back to the dashboard context tab they were just working on
        response.sendRedirect("home?type=" + (categoryType != null ? categoryType : "character"));
    }
}