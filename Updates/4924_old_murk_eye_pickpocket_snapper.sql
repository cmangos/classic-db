-- Old Murk-Eye 391: Raw Longjaw Mud Snapper 6289 (1-2) in its pickpocket loot, chance guessed from murlocs and nagas of level 15-22
-- Fixes cmangos/issues#4270
DELETE FROM `pickpocketing_loot_template` WHERE `entry` = 391 AND `item` = 6289;
INSERT INTO `pickpocketing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `comments`) VALUES
(391, 6289, 8, 0, 1, 2, 0, 'Raw Longjaw Mud Snapper');
