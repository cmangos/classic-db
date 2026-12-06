-- also applies to wotlk
UPDATE spell_proc_event SET SpellFamilyName=0 WHERE entry IN(27774); -- its marked as paladin spell, only check schoolmask
UPDATE spell_proc_event SET SpellFamilyName=0 WHERE entry IN(26119); -- has paladin mask but is shaman spell and spell already has correct one

