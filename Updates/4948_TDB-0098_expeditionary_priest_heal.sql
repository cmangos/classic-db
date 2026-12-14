-- Expeditionary Priest 14393: Holy Smite, and Heal 11642 on a friend below 50% health (Heal timers guessed)
DELETE FROM `creature_template_spells` WHERE `entry` = 14393;

DELETE FROM `creature_spell_list_entry` WHERE `Id` = 1439301;
INSERT INTO `creature_spell_list_entry` (`Id`, `Name`, `ChanceSupportAction`, `ChanceRangedAttack`) VALUES
(1439301, 'Burning Steppes - Expeditionary Priest', 75, 75);

DELETE FROM `creature_spell_list` WHERE `Id` = 1439301;
INSERT INTO `creature_spell_list` (`Id`, `Position`, `SpellId`, `Flags`, `CombatCondition`, `TargetId`, `ScriptId`, `Availability`, `Probability`, `InitialMin`, `InitialMax`, `RepeatMin`, `RepeatMax`, `Comments`) VALUES
(1439301, 1, 9734, 2, -1, 1, 0, 100, 1, 0, 0, 0, 0, 'Expeditionary Priest - Holy Smite'),
(1439301, 2, 11642, 0, -1, 201, 0, 100, 1, 3000, 9000, 10000, 20000, 'Expeditionary Priest - Heal - Missing 50% including self'), -- https://www.wowhead.com/tbc/npc=14393/expeditionary-priest#abilities
(1439301, 3, 8362, 0, -1, 201, 0, 100, 1, 3000, 9000, 10000, 20000, 'Expeditionary Priest - Renew - Missing 50% including self'); -- https://www.wowhead.com/classic/npc=14393/expeditionary-priest#abilities

UPDATE `creature_template` SET `SpellList` = 1439301 WHERE `entry` = 14393;
