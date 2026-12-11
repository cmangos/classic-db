-- Gameobject (Entry: 129 GoType: 6) have data3=41232 but Spell (Entry 41232) not exist.
-- Naxx Teleporter trap, linked trap (data12) of the Naxxramas Portals 181575-181578
-- 41232 'Teleport Visual Only' is tbc+, the 1.12 spell of this trap is unknown
UPDATE `gameobject_template` SET `data3` = 0 WHERE `entry` = 129;
