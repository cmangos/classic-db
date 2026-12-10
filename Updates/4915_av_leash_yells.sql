-- Alterac Valley: the generals and Captain Galvangar yell to the whole zone when their leash sends them home
-- Fixes cmangos/issues#2975
UPDATE `broadcast_text` SET `ChatTypeID` = 6 WHERE `Id` IN (10373, 10375, 10377, 10378); -- Vanndar Stormpike 11948, Captain Balinda Stonehearth 11949, Drek'Thar 11946, Captain Galvangar 11947

