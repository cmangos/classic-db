-- q.857 'The Tear of the Moons', end script: Feegly the Exiled 3421 casts Trogg Form 5142 on itself.
-- The aura turns Feegly into a Berserk Trogg 1393, shows on Feegly and fades at death: no death script is needed to undo it.
UPDATE `dbscripts_on_quest_end` SET `command` = 15, `datalong` = 5142, `data_flags` = 4, `comments` = 'Feegly the Exiled - Cast Trogg Form'
WHERE `id` = 857 AND `delay` = 15000 AND `command` = 23;
DELETE FROM `dbscripts_on_creature_death` WHERE `id` = 3421;
