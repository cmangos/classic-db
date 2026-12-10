-- getting around no where clause
-- now merged into the core
DELETE FROM spell_affect WHERE effectId IN(0,1,2);
UPDATE spell_proc_event SET SpellFamilyMask0=0,SpellFamilyMask1=0,SpellFamilyMask2=0,procFlags=0 WHERE procFlags > 0 OR SpellFamilyMask0 > 0 OR SpellFamilyMask1 > 0 OR SpellFamilyMask2 > 0;

