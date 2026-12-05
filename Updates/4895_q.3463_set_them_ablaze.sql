-- q.3463 'Set Them Ablaze!'
-- Kalaran the Deceiver 8480: scene on quest turn-in
DELETE FROM dbscripts_on_quest_start WHERE id = 3463;
DELETE FROM dbscripts_on_quest_end WHERE id = 3463;
INSERT INTO `dbscripts_on_quest_end` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `comments`) VALUES
(3463, 1000, 0, 31, 8479, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Abort Script if Kalaran Windblade is Not Spawned'),
(3463, 2000, 0, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Squire Maltrake - Set ActiveObject'),
(3463, 2000, 0, 18, 0, 0, 0, 8479, 5921, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran Windblade - Despawn'),
(3463, 3000, 0, 10, 8480, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -6679.93, -1194.36, 240.297, 2.96706, 'Set Them Ablaze!: Summon Kalaran the Deceiver'),
(3463, 4000, 0, 36, 0, 0, 0, 8480, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Turn to Player'),
(3463, 4000, 0, 21, 1, 0, 0, 8480, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Set ActiveObject'),
(3463, 4000, 0, 0, 0, 0, 0, 8480, 30, 0, 4456, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 10000, 0, 0, 0, 0, 0, 8480, 30, 0, 4458, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 10000, 0, 0, 0, 0, 0, 8480, 30, 0, 4457, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 16000, 0, 0, 0, 0, 0, 0, 0, 0, 4459, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Squire Maltrake - Say Text'),
(3463, 16000, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1.59286, 'Set Them Ablaze!: Squire Maltrake - Set Orientation'),
(3463, 16000, 0, 1, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Squire Maltrake - Emote OneShotQuestion'),
(3463, 20000, 0, 1, 35, 0, 0, 8480, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Emote OneShotAttackUnarmed'),
(3463, 20000, 0, 3, 0, 0, 0, 8480, 30, 0, 0, 0, 0, 0, 0, 0, 0, 4.73446, 'Set Them Ablaze!: Kalaran the Deceiver - Set Orientation'),
(3463, 22000, 0, 1, 35, 0, 0, 8480, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Emote OneShotAttackUnarmed'),
(3463, 23000, 0, 1, 35, 0, 0, 8480, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Emote OneShotAttackUnarmed'),
(3463, 25000, 0, 0, 0, 0, 0, 8480, 30, 0, 4460, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 31000, 0, 0, 0, 0, 0, 8480, 30, 0, 4461, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 38000, 0, 0, 0, 0, 0, 8480, 30, 0, 4462, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 38000, 0, 0, 0, 0, 0, 0, 0, 0, 4468, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Squire Maltrake - Say Text'),
(3463, 44000, 0, 0, 0, 0, 0, 8480, 30, 0, 4464, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 47000, 0, 0, 0, 0, 0, 8480, 30, 0, 4463, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 54000, 0, 0, 0, 0, 0, 8480, 30, 0, 4465, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Say Text'),
(3463, 54000, 0, 20, 2, 0, 0, 8480, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Kalaran the Deceiver - Start Waypoints'),
(3463, 54000, 0, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Set Them Ablaze!: Squire Maltrake - Remove ActiveObject');
UPDATE quest_template SET StartScript = 0, CompleteScript = 3463 WHERE entry = 3463;
