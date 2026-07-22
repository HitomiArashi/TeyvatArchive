CREATE TABLE Accounts (
    Username VARCHAR(50) PRIMARY KEY,
    Password VARCHAR(255) NOT NULL, -- To store hashed/plain passwords
    Role VARCHAR(20) NOT NULL       -- 'Viewer' or 'Moderator'
);

-- 1. CHARACTERS
DROP TABLE IF EXISTS Characters;
GO
CREATE TABLE Characters (
    -- Primary Identifiers
    CharacterID VARCHAR(50) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Element VARCHAR(20),
    WeaponType VARCHAR(20),
    Rarity INT,
    Description NVARCHAR(MAX),

    -- Lore & Bio Information
    Birthday VARCHAR(20),
    ConstellationName NVARCHAR(100),
    Title NVARCHAR(150),
    Organization NVARCHAR(100),
    ReleaseVersion VARCHAR(10),

    -- Voice Actors
    VaEnglish NVARCHAR(100),
    VaJapanese NVARCHAR(100),
    VaChinese NVARCHAR(100),
    VaKorean NVARCHAR(100),

    -- Talents (Kỹ năng & Thiên phú)
    NormalAttack NVARCHAR(MAX),
    ElementalSkill NVARCHAR(MAX),
    ElementalBurst NVARCHAR(MAX),
    PassiveTalent1 NVARCHAR(MAX),
    PassiveTalent2 NVARCHAR(MAX),
    UtilityPassive NVARCHAR(MAX),
    AlternateSprint NVARCHAR(MAX),

    -- Media & Assets
    ImageFolderPath VARCHAR(255)
);
GO

-- 2. WEAPONS
CREATE TABLE Weapons (
    WeaponID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    WeaponType VARCHAR(20) NOT NULL,  -- Matches character weapon types
    Rarity INT CHECK (Rarity BETWEEN 1 AND 5),
    BaseATK INT,
    SubStatType NVARCHAR(50),         -- e.g., CRIT Rate, ATK%, Energy Recharge
    Description NVARCHAR(MAX),
    ImageURL VARCHAR(255)
);

-- 3. ARTIFACT SETS
CREATE TABLE ArtifactSets (
    SetID INT IDENTITY(1,1) PRIMARY KEY,
    SetName NVARCHAR(100) NOT NULL,
    TwoPieceBonus NVARCHAR(MAX),
    FourPieceBonus NVARCHAR(MAX),
    ImageURL VARCHAR(255)
);

-- 4. ENEMIES
CREATE TABLE Enemies (
    EnemyID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Category VARCHAR(50),             -- Common, Elite, Boss, Weekly Boss
    Description NVARCHAR(MAX),
    ImageURL VARCHAR(255)
);

CREATE TABLE Constellations (
    ConstellationID INT IDENTITY(1,1) PRIMARY KEY,
    CharacterID INT NOT NULL,
    Number INT NOT NULL CHECK (Number BETWEEN 1 AND 6), -- C1 through C6
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(MAX) NOT NULL,
    ImageURL NVARCHAR(255) NOT NULL,
    FOREIGN KEY (CharacterID) REFERENCES Characters(CharacterID) ON DELETE CASCADE
);