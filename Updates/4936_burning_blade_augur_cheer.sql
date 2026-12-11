-- Burning Blade Augur 4663: the posted ones (emote state 27) cheer out of combat
-- Fixes cmangos/issues#4241
-- Spawn data 80 sends AI event A to the Augur on spawn: its EventAI enters phase 1, where it cheers.
DELETE FROM `creature_spawn_data` WHERE `Guid` IN (27608,27611,27615,27617,27619,27620,27622,27623,27624,27625,27626,27627,27628);
INSERT INTO `creature_spawn_data` (`Guid`, `Id`) VALUES
(27608, 80),
(27611, 80),
(27615, 80),
(27617, 80),
(27619, 80),
(27620, 80),
(27622, 80),
(27623, 80),
(27624, 80),
(27625, 80),
(27626, 80),
(27627, 80),
(27628, 80);
