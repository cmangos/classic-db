-- William 2533 and Donna 2532, Stormwind - chances guessed from retail counts
-- At the scripted points of William's path, William says one random line and Donna answers at once.
-- William, template 914: 693, 706, 709 or 710 in about 21% of William's lines each (no chance: they share
-- what 705, 707, 708 and 711 leave); 705, 707, 708 or 711 in 4% each (chance 4).
-- Donna, template 915: 694 in 3 answers out of 5 (chance 60); 695 to 701 share the other 40% (about 6% each).
DELETE FROM `dbscript_random_templates` WHERE `id` IN (914, 915);
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(914, 0, 693, 0, 'William 2533 - Random Text'), -- Ha ha! I have Betsy!
(914, 0, 706, 0, 'William 2533 - Random Text'), -- I have your dolly! Nyah nyah!
(914, 0, 709, 0, 'William 2533 - Random Text'), -- Crybaby! Crybaby!
(914, 0, 710, 0, 'William 2533 - Random Text'), -- Baby wants her dolly!
(914, 0, 705, 4, 'William 2533 - Random Text'), -- I wonder if your dolly can swim!
(914, 0, 707, 4, 'William 2533 - Random Text'), -- What happens when I do this?!
(914, 0, 708, 4, 'William 2533 - Random Text'), -- If you want her back you're gonna have to beg!
(914, 0, 711, 4, 'William 2533 - Random Text'), -- Oops!
(915, 0, 694, 60, 'Donna 2532 - Random Text'), -- Gimme my dolly!!
(915, 0, 695, 0, 'Donna 2532 - Random Text'), -- Betsy! Give me Betsy back!
(915, 0, 696, 0, 'Donna 2532 - Random Text'), -- Don't hurt Betsy, you meanie!
(915, 0, 697, 0, 'Donna 2532 - Random Text'), -- WAAAHHH!!!
(915, 0, 698, 0, 'Donna 2532 - Random Text'), -- I'm telling Mommy!
(915, 0, 699, 0, 'Donna 2532 - Random Text'), -- Stop pulling her hair out!
(915, 0, 700, 0, 'Donna 2532 - Random Text'), -- You're hurting her!
(915, 0, 701, 0, 'Donna 2532 - Random Text'); -- Stop! You'll pull her head off!

-- William's path: 253301 at the first point, 253304 at the last talking point, 253302 at the other talking points
UPDATE `creature_movement_template` SET `ScriptId` = 253302 WHERE `Entry` = 2533 AND `ScriptId` = 253303;

-- Priority orders the steps of the same second: William's line, the check that Donna (spawn 79721) is near,
-- then Donna's answer
DELETE FROM `dbscripts_on_creature_movement` WHERE `id` BETWEEN 253301 AND 253304;
INSERT INTO `dbscripts_on_creature_movement` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `datafloat`, `x`, `y`, `z`, `o`, `speed`, `condition_id`, `comments`) VALUES
(253301, 0, 0, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - RUN ON'),
(253301, 0, 0, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - active'),
(253301, 0, 0, 21, 1, 0, 0, 2532, 79721, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Donna - active'),
(253301, 1000, 0, 0, 914, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - Random Text'),
(253301, 1000, 1, 31, 2532, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - Terminate Script if Donna is not alive nearby'),
(253301, 1000, 2, 0, 915, 0, 0, 2532, 79721, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Donna - Random Text'),
(253302, 1000, 0, 0, 914, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - Random Text'),
(253302, 1000, 1, 31, 2532, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - Terminate Script if Donna is not alive nearby'),
(253302, 1000, 2, 0, 915, 0, 0, 2532, 79721, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Donna - Random Text'),
(253304, 1000, 0, 0, 914, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - Random Text'),
(253304, 1000, 1, 31, 2532, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - Terminate Script if Donna is not alive nearby'),
(253304, 1000, 2, 0, 915, 0, 0, 2532, 79721, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Donna - Random Text'),
(253304, 3000, 0, 21, 0, 0, 0, 2532, 79721, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Donna - unactive'),
(253304, 4000, 0, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'William - unactive');
