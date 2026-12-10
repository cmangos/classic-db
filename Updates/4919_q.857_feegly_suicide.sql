-- q.857 'The Tear of the Moons', end script: Feegly the Exiled 3421 dies 3 s after its transformation,
-- by its own Suicide 7 - spell guessed.
UPDATE `dbscripts_on_quest_end` SET `datalong` = 7, `data_flags` = 4, `comments` = 'Feegly the Exiled - Cast Suicide'
WHERE `id` = 857 AND `delay` = 18000 AND `command` = 15 AND `datalong` = 5;
