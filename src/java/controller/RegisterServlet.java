package controller;

import dao.AccountDAO;
import util.EmailUtil;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Mở trang form đăng ký
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String rePass = request.getParameter("rePassword");
        String email = request.getParameter("email");
        
        // 1. Kiểm tra mật khẩu nhập lại có khớp không
        if (!pass.equals(rePass)) {
            request.setAttribute("errorMessage", "Passwords do not match!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        AccountDAO dao = new AccountDAO();
        
        // 2. Kiểm tra Username đã bị ai chiếm chưa
        if (dao.isUsernameTaken(user)) {
            request.setAttribute("errorMessage", "Username is already taken!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // 3. Kiểm tra Email đã được dùng chưa
        if (dao.isEmailTaken(email)) {
            request.setAttribute("errorMessage", "Email is already registered!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // 4. Nếu qua hết các vòng kiểm tra, tạo OTP và gửi Email
        String otpCode = EmailUtil.generateOTP();
        boolean isSent = EmailUtil.sendOTP(email, otpCode);
        
        if (isSent) {
            // LƯU Ý QUAN TRỌNG: Lúc này CHƯA lưu vào Database!
            // Ta lưu tạm các thông tin này vào Session của trình duyệt
            HttpSession session = request.getSession();
            session.setAttribute("pendingUser", user);
            session.setAttribute("pendingPass", pass);
            session.setAttribute("pendingEmail", email);
            session.setAttribute("registeredOTP", otpCode); // Lưu OTP để đối chiếu
            
            // Điều hướng sang trang nhập mã OTP
            response.sendRedirect("verify-otp");
        } else {
            request.setAttribute("errorMessage", "Failed to send OTP email. Please check your email address and try again.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}