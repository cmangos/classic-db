-- Disenchant loot 50 (rare, ilvl 71-74: ZG/AQ blues) only had Nexus Crystal 0.5%,
-- so 99.5% of disenchants returned empty loot. Add the missing Large Brilliant Shard (same as entry 49).
DELETE FROM `disenchant_loot_template` WHERE `entry`=50 AND `item`=14344;
INSERT INTO `disenchant_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`groupid`,`mincountOrRef`,`maxcount`,`condition_id`,`comments`) VALUES
(50,14344,99.5,1,1,1,0,'Large Brilliant Shard');
