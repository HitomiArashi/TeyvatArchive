package model;

public class Constellation {
    private int constellationId;
    private int characterId;
    private int number;
    private String name;
    private String description;
    private String imageUrl;

    public Constellation() {}

    public Constellation(int constellationId, int characterId, int number, String name, String description, String imageUrl) {
        this.constellationId = constellationId;
        this.characterId = characterId;
        this.number = number;
        this.name = name;
        this.description = description;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public int getConstellationId() { return constellationId; }
    public void setConstellationId(int constellationId) { this.constellationId = constellationId; }

    public int getCharacterId() { return characterId; }
    public void setCharacterId(int characterId) { this.characterId = characterId; }

    public int getNumber() { return number; }
    public void setNumber(int number) { this.number = number; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}