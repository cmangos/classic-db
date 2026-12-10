-- Andonisus, Reaper of Souls 22736: Stratholme only, conjured, lasts 5 minutes, sheathed on the back, 177-329 damage
-- Fixes cmangos/issues#3075
UPDATE `item_template` SET `Flags` = `Flags`|2, `dmg_min1` = 177, `dmg_max1` = 329, `sheath` = 1, `area` = 2017, `Duration` = 300 WHERE `entry` = 22736;
