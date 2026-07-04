/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author manhh
 */
public class ArtifactSet {
    private int setId;
    private String setName;
    private String twoPieceBonus;
    private String fourPieceBonus;
    private String imageUrl;
    private int rarity;

    public ArtifactSet() {}

    public ArtifactSet(int setId, String setName, String twoPieceBonus, String fourPieceBonus, String imageUrl, int rarity) {
        this.setId = setId;
        this.setName = setName;
        this.twoPieceBonus = twoPieceBonus;
        this.fourPieceBonus = fourPieceBonus;
        this.imageUrl = imageUrl;
        this.rarity = rarity;
    }

    // Getters and Setters
    public int getSetId() { return setId; }
    public void setSetId(int setId) { this.setId = setId; }

    public String getSetName() { return setName; }
    public void setSetName(String setName) { this.setName = setName; }

    public String getTwoPieceBonus() { return twoPieceBonus; }
    public void setTwoPieceBonus(String twoPieceBonus) { this.twoPieceBonus = twoPieceBonus; }

    public String getFourPieceBonus() { return fourPieceBonus; }
    public void setFourPieceBonus(String fourPieceBonus) { this.fourPieceBonus = fourPieceBonus; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    
    public int getRarity() { return rarity; }
    public void setRarity(int rarity) { this.rarity = rarity; }
}
