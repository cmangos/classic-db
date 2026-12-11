-- Apothecary Keever 5734 and the Caged Human Male 45218 of the Apothecarium, Undercity - emotes of the weary man and the squirrel, toad poke guessed
-- Fixes cmangos/issues#2895
-- One caged subject only: the Caged Squirrel spawned in the same cage goes, the subject changes entry instead.
DELETE FROM `creature` WHERE `guid` = 45216 AND `id` = 5739;

-- Each time the Caged Human Male 45218 spawns, its relay 573601 starts the experiment: weary man, toad, squirrel,
-- rabbit, then sheep, one every 34-35 seconds; the sheep explodes and disappears, and the next subject comes 50 seconds later.
-- Keever (spawn 31870) kneels to poke and feed each subject and makes talking gestures.
UPDATE `creature` SET `spawntimesecsmin` = 50, `spawntimesecsmax` = 50 WHERE `guid` = 45218 AND `id` = 5736;
DELETE FROM `creature_spawn_data_template` WHERE `Entry` = 573601;
INSERT INTO `creature_spawn_data_template` (`Entry`, `NpcFlags`, `UnitFlags`, `Faction`, `ModelId`, `EquipmentId`, `CurHealth`, `CurMana`, `SpawnFlags`, `RelayId`, `StringId`, `Name`) VALUES
(573601, -1, -1, 0, 0, -1, 0, 0, 0, 573601, 0, 'Caged Human Male (5736) - RelayScript (573601)');
DELETE FROM `creature_spawn_data` WHERE `Guid` = 45218;
INSERT INTO `creature_spawn_data` (`Guid`, `Id`) VALUES
(45218, 573601);

-- The subject stays out of reach in every form, as the weary man and the squirrel
UPDATE `creature_template` SET `UnitFlags` = 768 WHERE `entry` IN (5741, 5742, 5743);

-- Keever's lines with %s are emotes
UPDATE `broadcast_text` SET `ChatTypeID` = 2 WHERE `Id` IN (2064, 2065, 2066, 2068, 2069, 2071, 2073, 2075);

-- Explode 7670 stuns the sheep only
DELETE FROM `spell_script_target` WHERE `entry` = 7670;
INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`, `inverseEffectMask`) VALUES
(7670, 1, 5743, 0);

-- Source: the subject; Keever is found by spawn 31870 (data_flags 23: Keever does it)
DELETE FROM `dbscripts_on_relay` WHERE `id` BETWEEN 573601 AND 573606;
INSERT INTO `dbscripts_on_relay` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `datafloat`, `x`, `y`, `z`, `o`, `speed`, `condition_id`, `comments`) VALUES
(573601, 0, 0, 28, 0, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Stand Up'),
(573601, 1000, 0, 0, 0, 0, 0, 5734, 31870, 23, 2075, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote'),
(573601, 5000, 0, 44, 5742, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Human Male - Update Template to Caged Toad'),
(573601, 5000, 1, 45, 573602, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Toad - Start Relay Script'),
(573602, 3000, 0, 28, 8, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Kneel'),
(573602, 3000, 1, 0, 0, 0, 0, 5734, 31870, 23, 2064, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote'),
(573602, 13000, 0, 28, 0, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Stand Up'),
(573602, 17000, 0, 1, 1, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote Talk'),
(573602, 21000, 0, 28, 8, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Kneel'),
(573602, 23000, 0, 0, 0, 0, 0, 5734, 31870, 23, 2065, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote'),
(573602, 34000, 0, 28, 0, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Stand Up'),
(573602, 35000, 0, 44, 5739, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Toad - Update Template to Caged Squirrel'),
(573602, 35000, 1, 45, 573603, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Squirrel - Start Relay Script'),
(573603, 3000, 0, 28, 8, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Kneel'),
(573603, 3000, 1, 0, 0, 0, 0, 5734, 31870, 23, 2066, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote'),
(573603, 14000, 0, 28, 0, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Stand Up'),
(573603, 17000, 0, 1, 1, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote Talk'),
(573603, 21000, 0, 28, 8, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Kneel'),
(573603, 23000, 0, 0, 0, 0, 0, 5734, 31870, 23, 2068, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote'),
(573603, 33000, 0, 28, 0, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Stand Up'),
(573603, 34000, 0, 44, 5741, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Squirrel - Update Template to Caged Rabbit'),
(573603, 34000, 1, 45, 573604, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Rabbit - Start Relay Script'),
(573604, 3000, 0, 28, 8, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Kneel'),
(573604, 3000, 1, 0, 0, 0, 0, 5734, 31870, 23, 2069, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote'),
(573604, 14000, 0, 28, 0, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Stand Up'),
(573604, 17000, 0, 1, 1, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote Talk'),
(573604, 21000, 0, 28, 8, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Kneel'),
(573604, 23000, 0, 0, 0, 0, 0, 5734, 31870, 23, 2071, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote'),
(573604, 34000, 0, 28, 0, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Stand Up'),
(573604, 34000, 1, 44, 5743, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Rabbit - Update Template to Caged Sheep'),
(573604, 34000, 2, 45, 573605, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Sheep - Start Relay Script'),
(573605, 4000, 0, 1, 6, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote Question'),
(573605, 8000, 0, 1, 1, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote Talk'),
(573605, 20000, 0, 15, 7670, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Sheep - Cast Explode'),
(573605, 21000, 0, 1, 11, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote Laugh'),
(573605, 23000, 0, 45, 573606, 0, 0, 5734, 31870, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Start Relay Script'),
(573605, 23000, 1, 18, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Caged Sheep - Despawn'),
(573606, 37000, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Apothecary Keever - Emote Talk');
