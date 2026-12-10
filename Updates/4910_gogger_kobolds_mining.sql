-- Gogger Rock Keeper 11915, Gogger Geomancer 11917, Gogger Stonepounder 11918: relay 1191501, started out of combat (EventAI)
-- 1 to 2 s after spawn, then every 20 to 26 s. A kobold within 4 yards of a Resonite Crystal stops where it is, if it was walking,
-- and strikes three times, 1.5 s apart, each strike with the mining sound 3782 and emote 36; 2.5 s after the last strike its own
-- random or waypoint movement goes on. A kobold farther from every crystal does nothing.

-- Resonite Crystal 178104, 178105, 178106: one StringId for the three, so that a single search finds the nearest of them
DELETE FROM `string_id` WHERE `Id` = 18015;
INSERT INTO `string_id` (`Id`, `Name`) VALUES
(18015, 'STONETALON_RESONITE_CRYSTAL');
UPDATE `gameobject_template` SET `StringId` = 18015 WHERE `entry` IN (178104, 178105, 178106);

-- Pause Waypoints stops a walking kobold at its exact place and holds a patrolling one until the unpause at 6 s.
-- The timed random movement with wander distance 0 around that place then keeps any kobold, a wandering one too, there for 6 s.
DELETE FROM `dbscripts_on_relay` WHERE `id` = 1191501;
INSERT INTO `dbscripts_on_relay` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `comments`) VALUES
(1191501, 0, 0, 31, 0, 0, 0, 18015, 4, 2048, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Terminate Script if no Resonite Crystal within 4 yards'),
(1191501, 0, 1, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Pause Waypoints'),
(1191501, 0, 2, 20, 1, 0, 6000, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Stand Still for 6 s (Timed Random Movement, Wander Distance 0)'),
(1191501, 500, 0, 16, 3782, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Play Sound Mining'),
(1191501, 500, 1, 1, 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Emote OneShotAttack1H'),
(1191501, 2000, 0, 16, 3782, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Play Sound Mining'),
(1191501, 2000, 1, 1, 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Emote OneShotAttack1H'),
(1191501, 3500, 0, 16, 3782, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Play Sound Mining'),
(1191501, 3500, 1, 1, 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Emote OneShotAttack1H'),
(1191501, 6000, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gogger Kobold - Unpause Waypoints');
