-- The Slag Pit, Searing Gorge: Heavy War Golem 5854 and Fire Beetle 9699 of the upper walkway, none in the lava below
DELETE FROM `creature` WHERE `guid` = 5608 AND `id` = 5854;
UPDATE `creature` SET `position_x` = -6688.857, `position_y` = -1315.966, `position_z` = 242.2013, `orientation` = 3.9408, `spawndist` = 10, `MovementType` = 1 WHERE `guid` = 5687 AND `id` = 5854; -- Heavy War Golem
UPDATE `creature` SET `position_x` = -6710.4165, `position_y` = -1304.2191, `position_z` = 241.8473, `orientation` = 5.6881 WHERE `guid` = 5638 AND `id` = 9699; -- Fire Beetle
