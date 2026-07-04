CREATE TABLE Accounts (
    Username VARCHAR(50) PRIMARY KEY,
    Password VARCHAR(255) NOT NULL, -- To store hashed/plain passwords
    Role VARCHAR(20) NOT NULL       -- 'Viewer' or 'Moderator'
);

-- 1. CHARACTERS
CREATE TABLE Characters (
    CharacterID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Element VARCHAR(20) NOT NULL,         -- Pyro, Hydro, Anemo, etc.
    WeaponType VARCHAR(20) NOT NULL,      -- Sword, Claymore, Polearm, etc.
    Rarity INT CHECK (Rarity IN (4, 5)),
    Constellation NVARCHAR(100) NOT NULL, -- e.g., "Umbrosus Orchid" for Yelan
    Description NVARCHAR(MAX),
    ImageURL VARCHAR(255)
);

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