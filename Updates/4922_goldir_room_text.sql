-- Gol'dir 2316, Hillsbrad Foothills: says 598 to a friendly player with quest 503 in line of sight within 20 yards (ACID 231601)
-- Fixes cmangos/issues#4201
DELETE FROM `conditions` WHERE `condition_entry` = 3752;
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`, `comments`) VALUES
(3752, 9, 503, 0, 0, 0, 0, 'Quest ID 503 Taken');
