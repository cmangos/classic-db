-- Fix for item 9398 (Worn Running Boots) bonding
-- should be BoP (https://www.wowhead.com/classic/item=9398/worn-running-boots)
UPDATE `item_template`
SET `bonding` = 1
WHERE `entry` = 9398
  AND `bonding` = 0;
