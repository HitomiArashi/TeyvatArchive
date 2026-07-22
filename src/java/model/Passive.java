package model;

public class Passive {
    private int passiveId;
    private String characterId;
    private String title;
    private String description;
    private String imagePath;
    private boolean isVisible;

    // Default Constructor
    public Passive() {
    }

    // Full Parameter Constructor
    public Passive(int passiveId, String characterId, String title, String description, String imagePath, boolean isVisible) {
        this.passiveId = passiveId;
        this.characterId = characterId;
        this.title = title;
        this.description = description;
        this.imagePath = imagePath;
        this.isVisible = isVisible;
    }

    // --- GETTERS & SETTERS ---
    
    public int getPassiveId() {
        return passiveId;
    }

    public void setPassiveId(int passiveId) {
        this.passiveId = passiveId;
    }

    public String getCharacterId() {
        return characterId;
    }

    public void setCharacterId(String characterId) {
        this.characterId = characterId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public boolean isVisible() {
        return isVisible;
    }

    public void setVisible(boolean isVisible) {
        this.isVisible = isVisible;
    }
}