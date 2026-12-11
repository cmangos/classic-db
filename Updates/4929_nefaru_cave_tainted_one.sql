-- Duskwood: add the fourth Nightbane Tainted One 920 of Nefaru's cave, at the back of the cave
-- Fixes cmangos/issues#4179
DELETE FROM `creature` WHERE `guid` = 98912;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `spawndist`, `MovementType`) VALUES
(98912, 920, 0, 1, -11215.17, -872.51, 78.99, 4.47, 300, 300, 2, 1);
