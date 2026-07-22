package util;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import java.util.Properties;
import java.util.Random;

public class EmailUtil {

    // ⚠️ QUAN TRỌNG: Hãy điền thông tin thật của bạn vào 2 biến này
    private static final String FROM_EMAIL = "manhhunghlqn69@gmail.com"; 
    private static final String APP_PASSWORD = "tsjpgcvqvtdkkrxa"; 

    /**
     * Hàm tạo mã OTP ngẫu nhiên gồm 6 chữ số
     */
    public static String generateOTP() {
        Random rnd = new Random();
        int number = rnd.nextInt(999999);
        return String.format("%06d", number); // Đảm bảo luôn có 6 số (VD: 001234)
    }

    /**
     * Hàm thực hiện gửi Email qua máy chủ SMTP của Google
     * @return true nếu gửi thành công, false nếu có lỗi
     */
    public static boolean sendOTP(String toEmail, String otpCode) {
        // Cấu hình các thông số kết nối tới máy chủ Gmail
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        // Xác thực tài khoản tự động
        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
            }
        });

        try {
            // Khởi tạo bức thư
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(FROM_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            
            // Tiêu đề và nội dung thư
            message.setSubject("Teyvat Archive - Account Verification");
            message.setText("Welcome to Teyvat Archive!\n\n"
                    + "Your verification code (OTP) is: " + otpCode + "\n\n"
                    + "Please enter this code in the registration page to complete your account setup. "
                    + "Do not share this code with anyone.");

            // Phát lệnh gửi thư
            Transport.send(message);
            System.out.println("Gửi OTP thành công tới: " + toEmail);
            return true;
            
        } catch (Exception e) {
            System.out.println("Lỗi quá trình gửi Email OTP: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}