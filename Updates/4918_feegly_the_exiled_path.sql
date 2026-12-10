-- Feegly the Exiled 3421: spawned by its campfire, facing it; walks to the corner of its tent and back.
-- WaitTime: 1 s in the corner and 2 s by the fire, inside the retail ranges (0.5 to 1.5 s, 1 to 3 s).
-- No orientation at the points: the retail moves end without a turn.
UPDATE `creature` SET `position_x` = -4218.229, `position_y` = -2337.5, `position_z` = 91.91666, `orientation` = 1.570796, `MovementType` = 2 WHERE `guid` = 14138;
DELETE FROM `creature_movement_template` WHERE `Entry` = 3421;
INSERT INTO `creature_movement_template` (`Entry`, `PathId`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`, `Comment`) VALUES
(3421, 0, 1, -4218.174, -2343.844, 91.79166, 100, 1000, 0, NULL),
(3421, 0, 2, -4218.229, -2337.5, 91.91666, 100, 2000, 0, NULL);

-- q.857 'The Tear of the Moons', end script: no turn and no move. Opening the quest dialog pauses the walk of Feegly,
-- so the scene plays where Feegly stands.
DELETE FROM `dbscripts_on_quest_end` WHERE `id` = 857 AND `command` = 3;
