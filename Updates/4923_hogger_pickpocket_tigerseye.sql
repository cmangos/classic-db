-- Hogger 448: Tigerseye 818 in its pickpocket loot, chance guessed from humanoids of level 10-12
-- Fixes cmangos/issues#4271
DELETE FROM `pickpocketing_loot_template` WHERE `entry` = 448 AND `item` = 818;
INSERT INTO `pickpocketing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `comments`) VALUES
(448, 818, 1, 0, 1, 1, 0, 'Tigerseye');
