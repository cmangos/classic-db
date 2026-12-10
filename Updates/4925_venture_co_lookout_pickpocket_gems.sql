-- Venture Co. Lookout 7307: Moss Agate 1206 and Lesser Moonstone 1705 in its pickpocket loot, chances guessed from humanoids of level 22-24
-- Fixes cmangos/issues#4261
DELETE FROM `pickpocketing_loot_template` WHERE `entry` = 7307 AND `item` IN (1206, 1705);
INSERT INTO `pickpocketing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `comments`) VALUES
(7307, 1206, 0.3, 0, 1, 1, 0, 'Moss Agate'),
(7307, 1705, 0.3, 0, 1, 1, 0, 'Lesser Moonstone');
