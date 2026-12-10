-- Crimson Templar 15209, Azure Templar 15211, Hoary Templar 15212, Earthen Templar 15307, Silithus - even odds guessed
-- On spawn the Templar called at a Lesser Wind Stone says one of these four texts to the player who called it (ACID 1520902, 1521102, 1521202, 1530702).
-- No chance: the four share the draw, each text on about one spawn out of four.
DELETE FROM `dbscript_random_templates` WHERE `id` = 917;
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(917, 0, 10686, 0, 'Templars 15209, 15211, 15212, 15307 - Random Spawn Text'), -- The Abyssal Council does not tolerate deceit!  Feel our wrath, little $r!
(917, 0, 10694, 0, 'Templars 15209, 15211, 15212, 15307 - Random Spawn Text'), -- My lord will be outraged to learn of this ambush.  Let us hope your death will appease him.
(917, 0, 10695, 0, 'Templars 15209, 15211, 15212, 15307 - Random Spawn Text'), -- It is my duty and honor to die for the Abyssal Council!
(917, 0, 10696, 0, 'Templars 15209, 15211, 15212, 15307 - Random Spawn Text'); -- Your life is a fitting sacrifice for my master, $c.
