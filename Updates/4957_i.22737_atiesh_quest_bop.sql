-- The quest-use Atiesh item is bind on pickup.
UPDATE `item_template`
SET `bonding` = 1
WHERE `entry` = 22737
  AND `bonding` = 0;
