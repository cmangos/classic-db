-- Separation Anxiety (21094 Majordomo Executus 12018, 23487 Garr 12057) marks the adds of the boss. An add that is more than 100 yards
-- away from him buffs itself (21095, 23492). Without targets the aura was put on every unit in range, players and pets included:
-- after the fight Majordomo teleports to Ragnaros' Lair, and the whole raid had 200% more damage done until he was in range or dead.
DELETE FROM `spell_script_target` WHERE `entry` IN (21094,23487);
INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`) VALUES
(21094, 1, 11663), -- Flamewaker Healer
(21094, 1, 11664), -- Flamewaker Elite
(23487, 1, 12099); -- Firesworn
