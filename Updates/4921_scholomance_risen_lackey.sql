-- Scholomance Dark Summoner 11582: Summon Risen Lackey 17618 puts the Risen Lackey 10482 on its own caster, not at the nearest Frail Skeleton 11258 - position guessed
-- Fixes cmangos/issues#4305
DELETE FROM `spell_script_target` WHERE `entry` = 17618;
INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`, `inverseEffectMask`) VALUES
(17618, 1, 11582, 0); -- Scholomance Dark Summoner: the nearest one is the caster itself
