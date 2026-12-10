-- Alterac Valley: the generals and Captain Galvangar yell to the whole zone when their leash sends them home
UPDATE `broadcast_text` SET `ChatTypeID` = 6 WHERE `Id` IN (10373, 10377, 10378); -- Vanndar Stormpike 11948, Drek'Thar 11946, Captain Galvangar 11947
