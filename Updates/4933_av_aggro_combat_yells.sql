-- Alterac Valley: the generals and captains yell to the whole zone when pulled, the generals yell a combat line to the whole zone every minute
-- Fixes cmangos/issues#2977
UPDATE `broadcast_text` SET `ChatTypeID` = 6 WHERE `Id` IN (10054, 10055, 10243, 10245); -- aggro: Captain Balinda Stonehearth 11949, Captain Galvangar 11947, Vanndar Stormpike 11948, Drek'Thar 11946
UPDATE `broadcast_text` SET `ChatTypeID` = 6 WHERE `Id` IN (8838, 8839, 8840, 8841, 8843, 8844, 8845, 8846, 8847, 8848); -- combat: Vanndar Stormpike 11948, Drek'Thar 11946
DELETE FROM `dbscript_random_templates` WHERE `id` IN (1194601, 1194801);
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(1194601, 0, 8844, 0, 'Drek''Thar 11946 - Combat Yell'),
(1194601, 0, 8845, 0, 'Drek''Thar 11946 - Combat Yell'),
(1194601, 0, 8846, 0, 'Drek''Thar 11946 - Combat Yell'),
(1194601, 0, 8847, 0, 'Drek''Thar 11946 - Combat Yell'),
(1194601, 0, 8848, 0, 'Drek''Thar 11946 - Combat Yell'),
(1194801, 0, 8838, 0, 'Vanndar Stormpike 11948 - Combat Yell'),
(1194801, 0, 8839, 0, 'Vanndar Stormpike 11948 - Combat Yell'),
(1194801, 0, 8840, 0, 'Vanndar Stormpike 11948 - Combat Yell'),
(1194801, 0, 8841, 0, 'Vanndar Stormpike 11948 - Combat Yell'),
(1194801, 0, 8843, 0, 'Vanndar Stormpike 11948 - Combat Yell');
