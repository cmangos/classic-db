-- Alchemist Arbington (11056) and Apothecary Dithers (11057)
-- The vendor/cauldron gossip options were gated on the wrong faction's
-- "Mission Accomplished!" quest after q.5237/q.5238 were corrected.
-- Arbington is the Alliance NPC and must check q.5237; Dithers is the
-- Horde NPC and must check q.5238.
--
-- Condition 277 = q.5237 rewarded (Alliance)
-- Condition 278 = q.5238 rewarded (Horde)
-- Condition 279 = item 13370 missing AND q.5237 rewarded
-- Condition 280 = item 13370 missing AND q.5238 rewarded

-- Alchemist Arbington (Alliance, menu 3228)
UPDATE `gossip_menu_option` SET `condition_id` = 277 WHERE `menu_id` = 3228 AND `condition_id` = 278;
UPDATE `gossip_menu_option` SET `condition_id` = 279 WHERE `menu_id` = 3228 AND `condition_id` = 280;
UPDATE `gossip_menu` SET `condition_id` = 277 WHERE `entry` = 3228 AND `condition_id` = 278;

-- Apothecary Dithers (Horde, menu 3223)
UPDATE `gossip_menu_option` SET `condition_id` = 278 WHERE `menu_id` = 3223 AND `condition_id` = 277;
UPDATE `gossip_menu_option` SET `condition_id` = 280 WHERE `menu_id` = 3223 AND `condition_id` = 279;
UPDATE `gossip_menu` SET `condition_id` = 278 WHERE `entry` = 3223 AND `condition_id` = 277;
