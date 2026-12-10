-- Southshore Guard 2386: potion, food and gem of humanoids of level 44-46 in its pickpocket loot, chances guessed from these humanoids
-- Fixes cmangos/issues#4248
DELETE FROM `pickpocketing_loot_template` WHERE `entry` = 2386 AND `item` IN (3927, 3928, 4601, 7909);
INSERT INTO `pickpocketing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `comments`) VALUES
(2386, 3927, 2.5, 0, 1, 1, 0, 'Fine Aged Cheddar'),
(2386, 3928, 3, 0, 1, 1, 0, 'Superior Healing Potion'),
(2386, 4601, 3, 0, 1, 1, 0, 'Soft Banana Bread'),
(2386, 7909, 0.3, 0, 1, 1, 0, 'Aquamarine');
