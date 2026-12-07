-- UNIT_FLAG_PET_RENAME (0x10) is a hunter pet state: the core sets it on a pet that can still be renamed.
UPDATE `creature_template` SET `UnitFlags` = `UnitFlags`&~16 WHERE `Entry` IN (
1713, -- Elder Shadowmaw Panther
4789, -- Fallenroot Rogue
10038); -- Night Watch Guard
