-- Sleeby 2764, Znort 2765, Feeboz 4063, Arathi Highlands - 811 and even odds guessed
-- On aggro each of them says one of the seven Drywhisker texts (ACID 276401, 276501, 406301).
-- No chance: the seven share the draw, each text in about one aggro out of seven.
DELETE FROM `dbscript_random_templates` WHERE `id` = 916;
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(916, 0, 807, 0, 'Sleeby 2764, Znort 2765, Feeboz 4063 - Random Aggro Text'), -- Die!  You will not free Myzrael!
(916, 0, 808, 0, 'Sleeby 2764, Znort 2765, Feeboz 4063 - Random Aggro Text'), -- The Great One will smash you!
(916, 0, 810, 0, 'Sleeby 2764, Znort 2765, Feeboz 4063 - Random Aggro Text'), -- My life means nothing!  Our sacred task is all!
(916, 0, 811, 0, 'Sleeby 2764, Znort 2765, Feeboz 4063 - Random Aggro Text'), -- If you mean to free Myzrael, you will be sorry!
(916, 0, 812, 0, 'Sleeby 2764, Znort 2765, Feeboz 4063 - Random Aggro Text'), -- Stand firm, brothers.  And don't worry!  Size is on our side!
(916, 0, 814, 0, 'Sleeby 2764, Znort 2765, Feeboz 4063 - Random Aggro Text'), -- Take that!  The Drywhiskers will prevail!
(916, 0, 815, 0, 'Sleeby 2764, Znort 2765, Feeboz 4063 - Random Aggro Text'); -- No!  Leave us!  We must not fail our task!
