/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.util.List;

public class Character {
    private int characterId;
    private String name;
    private String element;
    private String weaponType;
    private int rarity;
    private String description;
    private String imageUrl;
    
    // This allows us to hold the C1, C2, C4, C6 details directly inside the character object
    private List<Constellation> constellations; 

    // Default Constructor
    public Character() {}

    // Parameterized Constructor (Without constellations list, useful for simple list views)
    public Character(int characterId, String name, String element, String weaponType, int rarity, String description, String imageUrl) {
        this.characterId = characterId;
        this.name = name;
        this.element = element;
        this.weaponType = weaponType;
        this.rarity = rarity;
        this.description = description;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public int getCharacterId() { return characterId; }
    public void setCharacterId(int characterId) { this.characterId = characterId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getElement() { return element; }
    public void setElement(String element) { this.element = element; }

    public String getWeaponType() { return weaponType; }
    public void setWeaponType(String weaponType) { this.weaponType = weaponType; }

    public int getRarity() { return rarity; }
    public void setRarity(int rarity) { this.rarity = rarity; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public List<Constellation> getConstellations() { return constellations; }
    public void setConstellations(List<Constellation> constellations) { this.constellations = constellations; }
}
