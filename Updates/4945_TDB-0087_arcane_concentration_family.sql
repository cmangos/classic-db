-- Arcane Concentration (11213, its ranks 12574-12577 through the chain): only spells of the mage family can proc it.
UPDATE `spell_proc_event` SET `SpellFamilyName` = 3 WHERE `entry` = 11213;

