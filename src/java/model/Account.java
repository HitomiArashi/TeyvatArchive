package model;

import java.util.Date;

public class Account {
    
    private String username;
    private String password;
    private String role;
    private Date banUntil; // Dùng kiểu Date cho trường datetime trong SQL
    private String email;  // Thuộc tính mới vừa được bổ sung

    // Default Constructor
    public Account() {
    }

    // Parameterized Constructor
    public Account(String username, String password, String role, Date banUntil, String email) {
        this.username = username;
        this.password = password;
        this.role = role;
        this.banUntil = banUntil;
        this.email = email;
    }

    // --- GETTERS AND SETTERS ---

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public Date getBanUntil() {
        return banUntil;
    }

    public void setBanUntil(Date banUntil) {
        this.banUntil = banUntil;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
}