-- Undead mage, level 1: intellect 21, spirit 27 (undead base 18 / 25, mage +3 / +2)
UPDATE `player_levelstats` SET `inte` = 21, `spi` = 27 WHERE `race` = 5 AND `class` = 8 AND `level` = 1;
