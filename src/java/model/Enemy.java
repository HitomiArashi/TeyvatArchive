/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author manhh
 */
public class Enemy {
    private int enemyId;
    private String name;
    private String category; // Common, Elite, Boss, Weekly Boss
    private String description;
    private String imageUrl;

    public Enemy() {}

    public Enemy(int enemyId, String name, String category, String description, String imageUrl) {
        this.enemyId = enemyId;
        this.name = name;
        this.category = category;
        this.description = description;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public int getEnemyId() { return enemyId; }
    public void setEnemyId(int enemyId) { this.enemyId = enemyId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}