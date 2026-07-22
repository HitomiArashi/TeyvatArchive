/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author manhh
 */
public class Weapon {
    private String weaponId;
    private String name;
    private String weaponType; // Sword, Claymore, Polearm, Bow, Catalyst
    private int rarity;        // 1 to 5
    private int baseAtk;
    private String subStatType; // e.g., CRIT Rate, ATK%, Energy Recharge
    private float subStatValue;
    private String description;
    private String imageUrl;

    public Weapon() {}

    public Weapon(String weaponId, String name, String weaponType, int rarity, int baseAtk, String subStatType, float subStatValue, String description, String imageUrl) {
        this.weaponId = weaponId;
        this.name = name;
        this.weaponType = weaponType;
        this.rarity = rarity;
        this.baseAtk = baseAtk;
        this.subStatType = subStatType;
        this.subStatValue = subStatValue;
        this.description = description;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public String getWeaponId() { return weaponId; }
    public void setWeaponId(String weaponId) { this.weaponId = weaponId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getWeaponType() { return weaponType; }
    public void setWeaponType(String weaponType) { this.weaponType = weaponType; }

    public int getRarity() { return rarity; }
    public void setRarity(int rarity) { this.rarity = rarity; }

    public int getBaseAtk() { return baseAtk; }
    public void setBaseAtk(int baseAtk) { this.baseAtk = baseAtk; }

    public String getSubStatType() { return subStatType; }
    public void setSubStatType(String subStatType) { this.subStatType = subStatType; }
    
    public float getSubStatValue() { return subStatValue; }
    public void setSubStatValue(float subStatValue) { this.subStatValue = subStatValue; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}
