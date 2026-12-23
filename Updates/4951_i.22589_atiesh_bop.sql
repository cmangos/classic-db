-- Atiesh was not binding. Set to BoP.
UPDATE `item_template`
SET `bonding` = 1
WHERE `entry` IN (22589, 22630, 22631, 22632);
