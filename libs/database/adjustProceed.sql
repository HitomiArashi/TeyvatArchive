UPDATE Characters
SET ImageURL = 'images/characters/' + 
               LOWER(REPLACE(Name, ' ', '')) + '/' + 
               LOWER(REPLACE(Name, ' ', '')) + '.png'
WHERE ImageURL IS NOT NULL AND ImageURL <> '';

UPDATE Weapons
SET ImageURL = REPLACE(ImageURL, 'images/', 'images/weapons/')
WHERE ImageURL LIKE 'images/%';

UPDATE ArtifactSets
SET ImageURL = REPLACE(ImageURL, 'images/', 'images/artifacts/')
WHERE ImageURL LIKE 'images/%';

UPDATE Enemies
SET ImageURL = REPLACE(ImageURL, 'images/', 'images/enemies/')
WHERE ImageURL LIKE 'images/%';

-- Assuming CharacterID = 1 is Raiden Shogun
-- Assuming CharacterID = 2 is Bennett
-- If your IDs are different, simply change the first number in the VALUES bracket.

-- ==========================================
-- 1. RAIDEN SHOGUN CONSTELLATIONS
-- ==========================================
INSERT INTO Constellations (CharacterID, Number, Name, Description, ImageURL) VALUES
(1, 1, 'Ominous Inscription', 'Chakra Desiderata gathers Resolve even faster...', 'images/characters/raidenshogun/c1.png'),
(1, 2, 'Steelbreaker', 'Secret Art: Musou Shinsetsu attacks ignore 60% of opponents DEF.', 'images/characters/raidenshogun/c2.png'),
(1, 4, 'Pledge of Propriety', 'When the Musou Isshin state applied by Secret Art: Musou Shinsetsu expires, all nearby party members (excluding the Raiden Shogun) gain a 30% ATK Bonus for 10s.', 'images/characters/raidenshogun/c4.png'),
(1, 6, 'Wishbearer', 'While in the Musou Isshin state applied by Secret Art: Musou Shinsetsu, the Raiden Shogun''s Elemental Burst attacks decrease the Elemental Burst CD of all nearby party members by 1s when they hit opponents. Max 5 times.', 'images/characters/raidenshogun/c6.png');

-- ==========================================
-- 2. BENNETT CONSTELLATIONS
-- ==========================================
INSERT INTO Constellations (CharacterID, Number, Name, Description, ImageURL) VALUES
(2, 1, 'Grand Expectation', 'Fantastic Voyage''s ATK increase no longer has an HP restriction, and gains an additional 20% of Bennett''s Base ATK.', 'images/characters/bennett/c1.png'),
(2, 2, 'Impasse Conqueror', 'When Bennett''s HP falls below 70%, his Energy Recharge is increased by 30%.', 'images/characters/bennett/c2.png'),
(2, 4, 'Unexpected Odyssey', 'Short-holding Passion Overload to execute a Tier 1 charge allows a follow-up normal attack to trigger an additional explosion dealing 135% of the strike''s DMG.', 'images/characters/bennett/c4.png'),
(2, 6, 'Fire Ventures with Me', 'Sword, Claymore, or Polearm-wielding characters inside Fantastic Voyage''s radius gain a 15% Pyro DMG Bonus and their weapons are infused with Pyro.', 'images/characters/bennett/c6.png');

ALTER TABLE ArtifactSets
ADD Rarity INT DEFAULT 5;

UPDATE ArtifactSets SET Rarity = 5 WHERE SetName LIKE '%Emblem of Severed%';
UPDATE ArtifactSets SET Rarity = 5 WHERE SetName LIKE '%Noblesse%';

ALTER TABLE Accounts 
ADD BanUntil DATETIME NULL;

ALTER TABLE Characters
ADD 
    C1Name NVARCHAR(100), C1Description NVARCHAR(MAX),
    C2Name NVARCHAR(100), C2Description NVARCHAR(MAX),
    C3Name NVARCHAR(100), C3Description NVARCHAR(MAX),
    C4Name NVARCHAR(100), C4Description NVARCHAR(MAX),
    C5Name NVARCHAR(100), C5Description NVARCHAR(MAX),
    C6Name NVARCHAR(100), C6Description NVARCHAR(MAX);
GO


-- Thêm cột Email vào bảng Accounts
ALTER TABLE Accounts
ADD Email VARCHAR(255);
GO

-- Thiết lập Username và Email là độc nhất (Unique)
ALTER TABLE Accounts
ADD CONSTRAINT UQ_Accounts_Username UNIQUE (Username);
GO

-- Bước 1: Gán email tạm thời cho toàn bộ tài khoản cũ đang bị NULL
UPDATE Accounts 
SET Email = Username + '@teyvat.com' 
WHERE Email IS NULL;
GO

-- Bước 2: Chạy lại lệnh tạo ràng buộc UNIQUE (Lúc này sẽ thành công 100%)
ALTER TABLE Accounts
ADD CONSTRAINT UQ_Accounts_Email UNIQUE (Email);
GO


-- Thêm cột is_published (kiểu bit: 1 là Public, 0 là Un-public/Draft)
-- Đặt mặc định là 1 cho các nhân vật cũ để không bị ẩn đi
ALTER TABLE Characters
ADD is_published BIT DEFAULT 1;

ALTER TABLE Characters
ADD 
    -- Lore & Bio Information
    Birthday NVARCHAR(50),
    ConstellationName NVARCHAR(100),
    Title NVARCHAR(150),
    Organization NVARCHAR(100),
    ReleaseVersion NVARCHAR(50),

    -- Voice Actors
    VaEnglish NVARCHAR(100),
    VaJapanese NVARCHAR(100),
    VaChinese NVARCHAR(100),
    VaKorean NVARCHAR(100),

    -- Talents
    NormalAttack NVARCHAR(MAX),
    ElementalSkill NVARCHAR(MAX),
    ElementalBurst NVARCHAR(MAX),
    PassiveTalent1 NVARCHAR(MAX),
    PassiveTalent2 NVARCHAR(MAX),
    UtilityPassive NVARCHAR(MAX),
    AlternateSprint NVARCHAR(MAX),

    -- Media & Assets (Dùng cho Chặng 3: Xử lý file ảnh)
    ImageFolderPath NVARCHAR(255),

    -- Constellations (C1 - C6)
    C1Name NVARCHAR(100),
    C1Description NVARCHAR(MAX),
    C2Name NVARCHAR(100),
    C2Description NVARCHAR(MAX),
    C3Name NVARCHAR(100),
    C3Description NVARCHAR(MAX),
    C4Name NVARCHAR(100),
    C4Description NVARCHAR(MAX),
    C5Name NVARCHAR(100),
    C5Description NVARCHAR(MAX),
    C6Name NVARCHAR(100),
    C6Description NVARCHAR(MAX);

    CREATE TABLE Passives (
    passiveId INT IDENTITY(1,1) PRIMARY KEY,
    characterId VARCHAR(50) NOT NULL, -- Lưu ý: Đảm bảo kiểu dữ liệu này khớp chính xác với cột characterId ở bảng Characters của bạn
    title NVARCHAR(255),
    description NVARCHAR(MAX),
    imagePath VARCHAR(255),
    isVisible BIT DEFAULT 1,
    
    -- Khóa ngoại liên kết với bảng Characters
    FOREIGN KEY (CharacterID) REFERENCES Characters(CharacterID) 
    ON DELETE CASCADE -- Tự động xóa sạch các thiên phú nếu nhân vật bị xóa
);

ALTER TABLE Characters
DROP COLUMN passiveTalent1, passiveTalent2, utilityPassive, alternateSprint;

ALTER TABLE Characters 
ALTER COLUMN CharacterID VARCHAR(50) NOT NULL;
GO

ALTER TABLE Characters
ADD CONSTRAINT PK_Characters PRIMARY KEY (CharacterID);
GO

ALTER TABLE Characters
ADD normalAttackName NVARCHAR(255),
    elementalSkillName NVARCHAR(255),
    elementalBurstName NVARCHAR(255);

ALTER TABLE Characters ALTER COLUMN NormalAttack NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN ElementalSkill NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN ElementalBurst NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C1Description NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C2Description NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C3Description NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C4Description NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C5Description NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C6Description NVARCHAR(MAX);

SELECT CharacterID, normalAttackName, NormalAttack 
FROM Characters 
WHERE CharacterID = 'Furina';

DELETE FROM Characters 
WHERE CharacterID LIKE 'unknown-character-%';

ALTER TABLE Passives ALTER COLUMN description NVARCHAR(MAX);

ALTER TABLE Characters ALTER COLUMN C1Name NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C2Name NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C3Name NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C4Name NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C5Name NVARCHAR(MAX);
ALTER TABLE Characters ALTER COLUMN C6Name NVARCHAR(MAX);

ALTER TABLE Passives
ADD CONSTRAINT FK_Passives_Characters
FOREIGN KEY (characterId) REFERENCES Characters(CharacterID)
ON UPDATE CASCADE;

DROP TABLE dbo.Constellations;
ALTER TABLE dbo.Characters
DROP COLUMN ImageURL;

UPDATE Characters 
SET ImageFolderPath = '/images/characters/' + CharacterID + '/' 
WHERE ImageFolderPath IS NULL;

USE Genshin_Assignment;
GO

-- =============================================
-- 1. BẢNG WEAPONS (VŨ KHÍ)
-- =============================================
DROP TABLE IF EXISTS Weapons;
CREATE TABLE Weapons (
    WeaponID VARCHAR(100) PRIMARY KEY,  -- Đổi sang chuỗi (VD: 'staff-of-homa')
    Name NVARCHAR(255) NOT NULL,
    WeaponType NVARCHAR(50),
    Rarity INT,
    BaseATK INT,
    SubStatType NVARCHAR(100),
    Description NVARCHAR(MAX),
    ImageURL NVARCHAR(MAX)
);

-- =============================================
-- 2. BẢNG ARTIFACT SETS (THÁNH DI VẬT)
-- =============================================
DROP TABLE IF EXISTS ArtifactSets;
CREATE TABLE ArtifactSets (
    SetID VARCHAR(100) PRIMARY KEY,     -- Đổi sang chuỗi (VD: 'gladiators-finale')
    SetName NVARCHAR(255) NOT NULL,
    TwoPieceBonus NVARCHAR(MAX),
    FourPieceBonus NVARCHAR(MAX),
    ImageURL NVARCHAR(MAX),
    Rarity INT
);

-- =============================================
-- 3. BẢNG ENEMIES (KẺ THÙ/QUÁI VẬT)
-- =============================================
DROP TABLE IF EXISTS Enemies;
CREATE TABLE Enemies (
    EnemyID VARCHAR(100) PRIMARY KEY,   -- Đổi sang chuỗi (VD: 'ruin-guard')
    Name NVARCHAR(255) NOT NULL,
    Category NVARCHAR(100),
    Description NVARCHAR(MAX),
    ImageURL NVARCHAR(MAX)
);
GO

ALTER TABLE Weapons 
ADD SubStatValue FLOAT;