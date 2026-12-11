-- Helcular's Remains 2433: spawns next to Helcular's Grave, walks to the middle of the Southshore graveyard and wanders there
-- Fixes cmangos/issues#4246
-- Spawn point 2 yards from the grave guessed, walked back from where it is first seen
UPDATE `dbscripts_on_quest_end` SET `x` = -739.2, `y` = -623.2, `z` = 18.6, `o` = 2.3 WHERE `id` = 553 AND `command` = 10 AND `datalong` = 2433;
UPDATE `creature_template` SET `MovementType` = 2 WHERE `Entry` = 2433;
DELETE FROM `creature_movement_template` WHERE `Entry` = 2433;
INSERT INTO `creature_movement_template` (`Entry`, `PathId`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`, `Comment`) VALUES
(2433, 0, 1, -749.89, -611.19, 17.42, 100, 0, 0, NULL),
(2433, 0, 2, -752.89, -604.35, 17.04, 100, 0, 0, NULL),
(2433, 0, 3, -754.45, -590.29, 18.15, 100, 100, 20, NULL);
