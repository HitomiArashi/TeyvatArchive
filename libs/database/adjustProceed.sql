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