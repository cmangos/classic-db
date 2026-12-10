-- Laris Geardawdle 9616: greeting and ooze questions of A Little Slime Goes a Long Way
-- Greeting 3098 once 4512 is rewarded, 3077 before
-- The three questions open their answers 3100, 3101 and 3102, while 4513 is in the quest log
-- Questions while 4513 is in the quest log: guessed, its objectives send the player to Laris for more clues
-- Evidence found: 3077 without questions while 4512 is available or complete, 3098 without questions while 4513 is available
DELETE FROM `conditions` WHERE `condition_entry` IN (3748, 3749);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`, `comments`) VALUES
(3748, 8, 4512, 0, 0, 0, 0, 'Quest ID 4512 Rewarded'),
(3749, 9, 4513, 0, 0, 0, 0, 'Quest ID 4513 Taken');

UPDATE `gossip_menu` SET `condition_id` = 3748 WHERE `entry` = 2405 AND `text_id` = 3098;

DELETE FROM `gossip_menu` WHERE `entry` IN (2406, 2407, 2408);
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES
(2406, 3100, 0, 0),
(2407, 3101, 0, 0),
(2408, 3102, 0, 0);

UPDATE `gossip_menu_option` SET `action_menu_id` = 2406, `condition_id` = 3749 WHERE `menu_id` = 2405 AND `id` = 0;
UPDATE `gossip_menu_option` SET `action_menu_id` = 2407, `condition_id` = 3749 WHERE `menu_id` = 2405 AND `id` = 1;
UPDATE `gossip_menu_option` SET `action_menu_id` = 2408, `condition_id` = 3749 WHERE `menu_id` = 2405 AND `id` = 2;
