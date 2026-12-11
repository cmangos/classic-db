-- Pilot Bellowfiz 1378 and Pilot Stonegear 1377, Steelgrill's Depot: their four dialogues
-- Fixes cmangos/issues#4282
-- Bellowfiz starts one of the four dialogues at random (EventAI 137801, random template 137801);
-- each dialogue alternates Bellowfiz and Stonegear (spawn 4079), one line every 6 seconds.
UPDATE `creature_template` SET `AIName` = 'EventAI' WHERE `entry` = 1378;

DELETE FROM `dbscript_random_templates` WHERE `id` = 137801;
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(137801, 1, 137801, 0, 'Pilot Bellowfiz 1378 & Pilot Stonegear 1377 - RP - Random Script 1'),
(137801, 1, 137802, 0, 'Pilot Bellowfiz 1378 & Pilot Stonegear 1377 - RP - Random Script 2'),
(137801, 1, 137803, 0, 'Pilot Bellowfiz 1378 & Pilot Stonegear 1377 - RP - Random Script 3'),
(137801, 1, 137804, 0, 'Pilot Bellowfiz 1378 & Pilot Stonegear 1377 - RP - Random Script 4');

-- Each dialogue first ends if Stonegear is not alive near Bellowfiz
DELETE FROM `dbscripts_on_relay` WHERE `id` BETWEEN 137801 AND 137804;
INSERT INTO `dbscripts_on_relay` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `datafloat`, `x`, `y`, `z`, `o`, `speed`, `condition_id`, `comments`) VALUES
(137801, 0, 0, 31, 1377, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Terminate Script if Pilot Stonegear is not alive nearby'),
(137801, 0, 1, 0, 0, 0, 0, 0, 0, 0, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137801, 6000, 0, 0, 0, 0, 0, 1377, 4079, 23, 233, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137801, 12000, 0, 0, 0, 0, 0, 0, 0, 0, 234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137801, 18000, 0, 0, 0, 0, 0, 1377, 4079, 23, 235, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137801, 24000, 0, 0, 0, 0, 0, 0, 0, 0, 236, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137802, 0, 0, 31, 1377, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Terminate Script if Pilot Stonegear is not alive nearby'),
(137802, 0, 1, 0, 0, 0, 0, 1377, 4079, 23, 237, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137802, 6000, 0, 0, 0, 0, 0, 0, 0, 0, 238, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137802, 12000, 0, 0, 0, 0, 0, 1377, 4079, 23, 239, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137802, 18000, 0, 0, 0, 0, 0, 0, 0, 0, 240, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137802, 24000, 0, 0, 0, 0, 0, 1377, 4079, 23, 241, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137803, 0, 0, 31, 1377, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Terminate Script if Pilot Stonegear is not alive nearby'),
(137803, 0, 1, 0, 0, 0, 0, 0, 0, 0, 242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137803, 6000, 0, 0, 0, 0, 0, 1377, 4079, 23, 244, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137803, 12000, 0, 0, 0, 0, 0, 0, 0, 0, 245, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137803, 18000, 0, 0, 0, 0, 0, 1377, 4079, 23, 246, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137803, 24000, 0, 0, 0, 0, 0, 0, 0, 0, 247, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137803, 30000, 0, 0, 0, 0, 0, 1377, 4079, 23, 248, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137804, 0, 0, 31, 1377, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Terminate Script if Pilot Stonegear is not alive nearby'),
(137804, 0, 1, 0, 0, 0, 0, 0, 0, 0, 249, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137804, 6000, 0, 0, 0, 0, 0, 1377, 4079, 23, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say'),
(137804, 12000, 0, 0, 0, 0, 0, 0, 0, 0, 251, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Bellowfiz - Say'),
(137804, 18000, 0, 0, 0, 0, 0, 1377, 4079, 23, 252, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pilot Stonegear - Say');
