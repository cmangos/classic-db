-- Supplies for the Crossroads (5041) requires Disrupt the Attacks (871).
-- https://www.wowhead.com/classic/quest=5041/supplies-for-the-crossroads
UPDATE `quest_template` SET `PrevQuestId` = 871 WHERE `entry` = 5041;
