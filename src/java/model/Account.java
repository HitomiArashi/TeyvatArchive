/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author manhh
 */
public class Account {
    private String username;
    private String password;
    private String role; // 'Viewer' or 'Moderator'
    private java.sql.Timestamp banUntil; // or java.util.Date

    public Account() {}

    public Account(String username, String password, String role) {
        this.username = username;
        this.password = password;
        this.role = role;
    }

    // Getters and Setters
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    
    public java.sql.Timestamp getBanUntil() {
    return banUntil;
}

public void setBanUntil(java.sql.Timestamp banUntil) {
    this.banUntil = banUntil;
}
}