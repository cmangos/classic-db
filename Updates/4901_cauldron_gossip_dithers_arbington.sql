-- Apothecary Dithers 11057 (Horde) and Alchemist Arbington 11056 (Alliance): the cauldron gossip opens cauldron by cauldron
-- Greeting, Vitreous Focuser, Arcane Quickener and Felstone Field: Return to the Bulwark 5230 / Return to Chillwind Camp 5217 rewarded
-- Dalson's Tears: 5232 / 5220, the Writhing Haunt: 5234 / 5223, Gahrron's Withering: 5236 / 5226 rewarded
-- Vitreous Focuser: only while the player has none
-- Dithers (Horde quests) and Gahrron's Withering: guessed, same steps as the others
-- Evidence found: Arbington shows 3985 with the focuser, the quickener and Felstone Field once 5217 is rewarded,
-- then Dalson's Tears once 5220 is, the Writhing Haunt once 5223 is; before 5217 only 3984
DELETE FROM `conditions` WHERE `condition_entry` IN (3746, 3747);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`, `comments`) VALUES
(3746, -1, 3734, 121, 0, 0, 0, '(Quest ID 5230 Rewarded AND Player Has Less Than 1 of Item ID 13370 in Inventory/Bank)'),
(3747, -1, 3738, 121, 0, 0, 0, '(Quest ID 5217 Rewarded AND Player Has Less Than 1 of Item ID 13370 in Inventory/Bank)');

-- Apothecary Dithers
UPDATE `gossip_menu` SET `condition_id` = 3734 WHERE `entry` = 3223 AND `text_id` = 3979;
UPDATE `gossip_menu_option` SET `condition_id` = 3746 WHERE `menu_id` = 3223 AND `id` = 0;
UPDATE `gossip_menu_option` SET `condition_id` = 3734 WHERE `menu_id` = 3223 AND `id` IN (1, 2);
UPDATE `gossip_menu_option` SET `condition_id` = 3735 WHERE `menu_id` = 3223 AND `id` = 3;
UPDATE `gossip_menu_option` SET `condition_id` = 3736 WHERE `menu_id` = 3223 AND `id` = 4;
UPDATE `gossip_menu_option` SET `condition_id` = 3737 WHERE `menu_id` = 3223 AND `id` = 5;

-- Alchemist Arbington
UPDATE `gossip_menu` SET `condition_id` = 3738 WHERE `entry` = 3228 AND `text_id` = 3985;
UPDATE `gossip_menu_option` SET `condition_id` = 3747 WHERE `menu_id` = 3228 AND `id` = 0;
UPDATE `gossip_menu_option` SET `condition_id` = 3738 WHERE `menu_id` = 3228 AND `id` IN (1, 2);
UPDATE `gossip_menu_option` SET `condition_id` = 3739 WHERE `menu_id` = 3228 AND `id` = 3;
UPDATE `gossip_menu_option` SET `condition_id` = 3740 WHERE `menu_id` = 3228 AND `id` = 4;
UPDATE `gossip_menu_option` SET `condition_id` = 3741 WHERE `menu_id` = 3228 AND `id` = 5;
