-- Mad Scientist 16020 - creature_spell_list
-- due to remaining diff with tbcmangos
DELETE FROM `creature_template_spells` WHERE `entry` = 16020; -- 16020	0	28301	28306	0	0	0	0	0	0	0	0

DELETE FROM `creature_spell_list_entry` WHERE `Id` IN (1602001);
INSERT INTO `creature_spell_list_entry` (`Id`, `Name`, `ChanceSupportAction`, `ChanceRangedAttack`) VALUES
(1602001, 'Naxxramas - Mad Scientist (16020)', 0, 0);

DELETE FROM `creature_spell_list` WHERE `Id` IN (1602001);
INSERT INTO `creature_spell_list` (`Id`, `Position`, `SpellId`, `Flags`, `CombatCondition`, `TargetId`, `ScriptId`, `Availability`, `Probability`, `InitialMin`, `InitialMax`, `RepeatMin`, `RepeatMax`, `Comments`) VALUES
(1602001, 0, 28301, 0, -1, 105, 0, 100, 0, 0, 10000, 5000, 15000, 'Mad Scientist - Mana Burn - random player mana user'),
(1602001, 1, 28306, 0, -1, 201, 0, 100, 0, 5000, 10000, 7000, 14000, 'Mad Scientist - Great Heal - missing 50% including self'); -- targeting unsure
UPDATE `creature_template` SET `SpellList` = 1602001 WHERE `entry` = 16020;

