-- q.8905-8912 'An Earnest Proposition' (Alliance): end script 8905, Deliana 16013 in Ironforge
-- q.8913-8920 'An Earnest Proposition' (Horde): end script 8913, Mokvar 16012 in Orgrimmar
-- On turn-in three Spectral Stalkers 16093 appear and threaten the quest giver, who answers them.
-- At 5 s they lose their immunity to NPCs (EventAI 1609301); at 7 s they lose their immunity to players and all of them
-- attack the quest giver, who fights back. Mokvar attacked like Deliana: guessed.
DELETE FROM `dbscripts_on_quest_end` WHERE `id` IN (8905, 8913);
INSERT INTO `dbscripts_on_quest_end` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `datafloat`, `x`, `y`, `z`, `o`, `speed`, `condition_id`, `comments`) VALUES
(8905, 0, 0, 10, 16093, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4836.73, -1056.37, 502.273, 3, 0, 0, 'An Earnest Proposition: Deliana - Summon Spectral Stalker'),
(8905, 1, 0, 10, 16093, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4833.58, -1059.59, 502.272, 2.77, 0, 0, 'An Earnest Proposition: Deliana - Summon Spectral Stalker'),
(8905, 2, 0, 10, 16093, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4834.76, -1054.37, 502.273, 3.1, 0, 0, 'An Earnest Proposition: Deliana - Summon Spectral Stalker'),
(8905, 100, 0, 0, 0, 0, 0, 16093, 50, 7, 11879, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Earnest Proposition: Spectral Stalker - Say Text'),
(8905, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 11895, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Earnest Proposition: Deliana - Say Text'),
(8905, 7000, 0, 48, 256, 0, 0, 16093, 50, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Earnest Proposition: all Spectral Stalkers - Remove UNIT_FLAG_IMMUNE_TO_PLAYER'),
(8905, 7000, 1, 26, 0, 0, 0, 16093, 50, 515, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Earnest Proposition: all Spectral Stalkers - Attack Deliana'),
(8913, 0, 0, 10, 16093, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1925.37, -4166.39, 40.9956, 3.56, 0, 0, 'An Earnest Proposition: Mokvar - Summon Spectral Stalker'),
(8913, 1, 0, 10, 16093, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1928.09, -4167.21, 41.0072, 3.56, 0, 0, 'An Earnest Proposition: Mokvar - Summon Spectral Stalker'),
(8913, 2, 0, 10, 16093, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1926.11, -4163.47, 40.6428, 3.56, 0, 0, 'An Earnest Proposition: Mokvar - Summon Spectral Stalker'),
(8913, 100, 0, 0, 0, 0, 0, 16093, 50, 7, 11893, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Earnest Proposition: Spectral Stalker - Say Text'),
(8913, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 11895, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Earnest Proposition: Mokvar - Say Text'),
(8913, 7000, 0, 48, 256, 0, 0, 16093, 50, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Earnest Proposition: all Spectral Stalkers - Remove UNIT_FLAG_IMMUNE_TO_PLAYER'),
(8913, 7000, 1, 26, 0, 0, 0, 16093, 50, 515, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'An Earnest Proposition: all Spectral Stalkers - Attack Mokvar');
