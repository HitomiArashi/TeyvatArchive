package controller;

import dao.AccountDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "VerifyOtpServlet", urlPatterns = {"/verify-otp"})
public class VerifyOtpServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Mở trang nhập mã xác nhận
        request.getRequestDispatcher("verify-otp.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String userInputOtp = request.getParameter("otpCode");
        HttpSession session = request.getSession();
        
        // Lấy lại các thông tin đang lưu tạm trong bộ nhớ
        String systemOtp = (String) session.getAttribute("registeredOTP");
        String pendingUser = (String) session.getAttribute("pendingUser");
        String pendingPass = (String) session.getAttribute("pendingPass");
        String pendingEmail = (String) session.getAttribute("pendingEmail");
        
        // Kiểm tra tính hợp lệ của phiên (tránh lỗi nếu Session bị hết hạn)
        if (systemOtp == null || pendingUser == null) {
            response.sendRedirect("register");
            return;
        }
        
        // Đối chiếu mã OTP
        if (systemOtp.equals(userInputOtp)) {
            // ĐÚNG MÃ -> Chính thức ghi vào Database
            AccountDAO dao = new AccountDAO();
            boolean success = dao.registerNewAccount(pendingUser, pendingPass, pendingEmail);
            
            if (success) {
                // TỰ ĐỘNG ĐĂNG NHẬP: Tạo đối tượng Account mới dựa trên thông tin vừa đăng ký
                model.Account currentUser = new model.Account();
                currentUser.setUsername(pendingUser);
                currentUser.setPassword(pendingPass);
                currentUser.setRole("Viewer");
                currentUser.setEmail(pendingEmail);
                
                // Lưu thẳng vào Session (Lưu ý: Nếu ở LoginServlet bạn dùng tên biến khác như "acc" hay "account", hãy đổi chữ "currentUser" cho khớp nhé)
                session.setAttribute("currentUser", currentUser);
                
                // Xóa các biến tạm đi cho sạch bộ nhớ
                session.removeAttribute("registeredOTP");
                session.removeAttribute("pendingUser");
                session.removeAttribute("pendingPass");
                session.removeAttribute("pendingEmail");
                
                // Chuyển hướng thẳng về trang chủ (thay vì login.jsp)
                response.sendRedirect("home");
            } else {
                request.setAttribute("errorMessage", "Database error occurred. Please try again.");
                request.getRequestDispatcher("verify-otp.jsp").forward(request, response);
            }
        } else {
            // SAI MÃ
            request.setAttribute("errorMessage", "Invalid OTP Code. Please check your email again.");
            request.getRequestDispatcher("verify-otp.jsp").forward(request, response);
        }
    }
}