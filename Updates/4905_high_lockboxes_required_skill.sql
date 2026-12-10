-- No item requirement: the lock (LockId 62) asks a rogue for Lockpicking; once picked, anyone opens the box.
UPDATE `item_template` SET `RequiredSkill` = 0, `RequiredSkillRank` = 0 WHERE `entry` IN (
5758, -- Mithril Lockbox
5759, -- Thorium Lockbox
5760); -- Eternium Lockbox
