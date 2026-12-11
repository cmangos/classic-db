-- Stormwind - Defias Rioter 5043: eight rioters at their own spawn points instead of four on the same point
-- Part of cmangos/issues#4255
UPDATE `creature` SET `position_x` = -8764.965, `position_y` = 845.6056, `position_z` = 87.71748, `orientation` = 3.228859 WHERE `guid` = 138550 AND `id` = 5043;
UPDATE `creature` SET `position_x` = -8766.834, `position_y` = 846.4184, `position_z` = 88.07655, `orientation` = 3.647738 WHERE `guid` = 138551 AND `id` = 5043;
UPDATE `creature` SET `position_x` = -8766.815, `position_y` = 848.5201, `position_z` = 87.59954, `orientation` = 4.433136 WHERE `guid` = 138552 AND `id` = 5043;
UPDATE `creature` SET `position_x` = -8762.426, `position_y` = 842.4925, `position_z` = 87.69917, `orientation` = 0.942478 WHERE `guid` = 138553 AND `id` = 5043;
DELETE FROM `creature` WHERE `guid` BETWEEN 2635 AND 2638;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `spawndist`, `MovementType`) VALUES
(2635, 5043, 0, 1, -8763.641, 843.8431, 87.74049, 1.134464, 600, 600, 0, 0),
(2636, 5043, 0, 1, -8765.031, 843.9948, 88.11328, 0.331613, 600, 600, 0, 0),
(2637, 5043, 0, 1, -8763.940, 842.8320, 88.06442, 5.497787, 600, 600, 0, 0),
(2638, 5043, 0, 1, -8766.082, 846.0976, 87.93060, 5.567600, 600, 600, 0, 0);
DELETE FROM `spawn_group_spawn` WHERE `Guid` BETWEEN 2635 AND 2638;
INSERT INTO `spawn_group_spawn` (`Id`, `Guid`, `SlotId`) VALUES
(19981, 2635, 4),
(19981, 2636, 5),
(19981, 2637, 6),
(19981, 2638, 7);
UPDATE `spawn_group` SET `Name` = 'Stormwind - Defias Rioter 5043 x8 - RP' WHERE `Id` = 19981;
UPDATE `spawn_group_formation` SET `Comment` = 'Stormwind - Defias Rioter 5043 x8 - RP' WHERE `Id` = 19981;
UPDATE `waypoint_path_name` SET `Name` = 'Stormwind - Defias Rioter 5043 x8 - RP' WHERE `PathId` = 19981;
