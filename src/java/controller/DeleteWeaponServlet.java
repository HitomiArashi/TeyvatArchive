package controller;

import dao.WeaponDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;

@WebServlet(name = "DeleteWeaponServlet", urlPatterns = {"/deleteWeapon"})
public class DeleteWeaponServlet extends HttpServlet {

    // Hàm đệ quy xóa thư mục và tất cả file bên trong
    private void deleteDirectory(File dir) {
        File[] contents = dir.listFiles();
        if (contents != null) {
            for (File file : contents) {
                deleteDirectory(file);
            }
        }
        dir.delete();
    }

    // Hàm phụ trợ xóa DB và dọn dẹp file vật lý (ID giờ là String)
    private void deleteWeaponFiles(String id, String deployRoot, String sourceRoot, WeaponDAO dao) {
        // 1. Xóa trong Database
        dao.deleteWeapon(id); 

        // 2. Xóa thư mục ảnh bên Deploy (build/web)
        File deployDir = new File(deployRoot, id);
        if (deployDir.exists()) {
            deleteDirectory(deployDir);
        }

        // 3. Xóa thư mục ảnh bên Source Code (web)
        File sourceDir = new File(sourceRoot, id);
        if (sourceDir.exists()) {
            deleteDirectory(sourceDir);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        WeaponDAO dao = new WeaponDAO();
        String deployRoot = getServletContext().getRealPath("/images/weapons/");
        
        // Chuẩn hóa đường dẫn về thư mục Source code gốc
        String sourceRoot = deployRoot.replace("build" + File.separator + "web", "web")
                                      .replace("build\\web", "web")
                                      .replace("build/web", "web");

        // Nhận ID từ form (dạng mảng nếu xóa hàng loạt, dạng chuỗi đơn nếu xóa 1 cái)
        String[] deleteIds = request.getParameterValues("deleteIds");
        String idStr = request.getParameter("id");

        // Vì ID là String nên truyền thẳng vào hàm không cần parse int nữa
        if (deleteIds != null && deleteIds.length > 0) {
            for (String wId : deleteIds) {
                deleteWeaponFiles(wId, deployRoot, sourceRoot, dao);
            }
        } else if (idStr != null && !idStr.isEmpty()) {
            deleteWeaponFiles(idStr, deployRoot, sourceRoot, dao);
        }

        // Chuyển hướng lại trang danh sách vũ khí
        response.sendRedirect("weapons");
    }
}