package model;
import java.util.List;
import java.util.ArrayList;

public class Character {
    
    // 1. Primary Identifiers
    private String characterId; 
    private String name;
    private String element;
    private String weaponType;
    private int rarity;
    private String description;

    // 2. Lore & Bio Information
    private String birthday;
    private String constellationName;
    private String title;
    private String organization;
    private String releaseVersion;

    // 3. Voice Actors
    private String vaEnglish;
    private String vaJapanese;
    private String vaChinese;
    private String vaKorean;

    // 4. Talents (Kỹ năng & Thiên phú)
    private String normalAttackName;
    private String elementalSkillName;
    private String elementalBurstName;
    private String normalAttack;
    private String elementalSkill;
    private String elementalBurst;
    private List<Passive> passives = new ArrayList<>();

    // 5. Media & Assets
    private String imageFolderPath;
    
    // 6. Constellations (C1 - C6)
    private String c1Name;
    private String c1Description;
    private String c2Name;
    private String c2Description;
    private String c3Name;
    private String c3Description;
    private String c4Name;
    private String c4Description;
    private String c5Name;
    private String c5Description;
    private String c6Name;
    private String c6Description;
    
    //7. Status (Publish - Unpublish)
    private boolean isPublished;

    // Default Constructor
    public Character() {
    }

    // Getters and Setters

    public String getCharacterId() {
        return characterId;
    }

    public void setCharacterId(String characterId) {
        this.characterId = characterId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getElement() {
        return element;
    }

    public void setElement(String element) {
        this.element = element;
    }

    public String getWeaponType() {
        return weaponType;
    }

    public void setWeaponType(String weaponType) {
        this.weaponType = weaponType;
    }

    public int getRarity() {
        return rarity;
    }

    public void setRarity(int rarity) {
        this.rarity = rarity;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getBirthday() {
        return birthday;
    }

    public void setBirthday(String birthday) {
        this.birthday = birthday;
    }

    public String getConstellationName() {
        return constellationName;
    }

    public void setConstellationName(String constellationName) {
        this.constellationName = constellationName;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getOrganization() {
        return organization;
    }

    public void setOrganization(String organization) {
        this.organization = organization;
    }

    public String getReleaseVersion() {
        return releaseVersion;
    }

    public void setReleaseVersion(String releaseVersion) {
        this.releaseVersion = releaseVersion;
    }

    public String getVaEnglish() {
        return vaEnglish;
    }

    public void setVaEnglish(String vaEnglish) {
        this.vaEnglish = vaEnglish;
    }

    public String getVaJapanese() {
        return vaJapanese;
    }

    public void setVaJapanese(String vaJapanese) {
        this.vaJapanese = vaJapanese;
    }

    public String getVaChinese() {
        return vaChinese;
    }

    public void setVaChinese(String vaChinese) {
        this.vaChinese = vaChinese;
    }

    public String getVaKorean() {
        return vaKorean;
    }

    public void setVaKorean(String vaKorean) {
        this.vaKorean = vaKorean;
    }
    
    public String getNormalAttackName() {
        return normalAttackName;
    }

    public void setNormalAttackName(String normalAttackName) {
        this.normalAttackName = normalAttackName;
    }

    public String getElementalSkillName() {
        return elementalSkillName;
    }

    public void setElementalSkillName(String elementalSkillName) {
        this.elementalSkillName = elementalSkillName;
    }

    public String getElementalBurstName() {
        return elementalBurstName;
    }

    public void setElementalBurstName(String elementalBurstName) {
        this.elementalBurstName = elementalBurstName;
    }

    public String getNormalAttack() {
        return normalAttack;
    }

    public void setNormalAttack(String normalAttack) {
        this.normalAttack = normalAttack;
    }

    public String getElementalSkill() {
        return elementalSkill;
    }

    public void setElementalSkill(String elementalSkill) {
        this.elementalSkill = elementalSkill;
    }

    public String getElementalBurst() {
        return elementalBurst;
    }

    public void setElementalBurst(String elementalBurst) {
        this.elementalBurst = elementalBurst;
    }
    
    public String getImageFolderPath() {
        return imageFolderPath;
    }

    public void setImageFolderPath(String imageFolderPath) {
        this.imageFolderPath = imageFolderPath;
    }
    
    public String getC1Name() { return c1Name; }
    public void setC1Name(String c1Name) { this.c1Name = c1Name; }
    public String getC1Description() { return c1Description; }
    public void setC1Description(String c1Description) { this.c1Description = c1Description; }

    public String getC2Name() { return c2Name; }
    public void setC2Name(String c2Name) { this.c2Name = c2Name; }
    public String getC2Description() { return c2Description; }
    public void setC2Description(String c2Description) { this.c2Description = c2Description; }

    public String getC3Name() { return c3Name; }
    public void setC3Name(String c3Name) { this.c3Name = c3Name; }
    public String getC3Description() { return c3Description; }
    public void setC3Description(String c3Description) { this.c3Description = c3Description; }

    public String getC4Name() { return c4Name; }
    public void setC4Name(String c4Name) { this.c4Name = c4Name; }
    public String getC4Description() { return c4Description; }
    public void setC4Description(String c4Description) { this.c4Description = c4Description; }

    public String getC5Name() { return c5Name; }
    public void setC5Name(String c5Name) { this.c5Name = c5Name; }
    public String getC5Description() { return c5Description; }
    public void setC5Description(String c5Description) { this.c5Description = c5Description; }

    public String getC6Name() { return c6Name; }
    public void setC6Name(String c6Name) { this.c6Name = c6Name; }
    public String getC6Description() { return c6Description; }
    public void setC6Description(String c6Description) { this.c6Description = c6Description; }

    public boolean isIsPublished() {
        return isPublished;
    }

    public void setIsPublished(boolean isPublished) {
        this.isPublished = isPublished;
    }
    
    public List<Passive> getPassives() {
        return passives;
    }

    public void setPassives(List<Passive> passives) {
        this.passives = passives;
    }
}