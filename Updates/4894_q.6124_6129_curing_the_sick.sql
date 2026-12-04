-- q.6124 / q.6129 'Curing the Sick'
-- Sickly Gazelle 12296, Sickly Deer 12298: flee when the salve (19512) puts them in combat (NO_MELEE_FLEE)
UPDATE `creature_template` SET `StaticFlags1` = `StaticFlags1` | 0x00100000 WHERE `Entry` IN (12296, 12298);
