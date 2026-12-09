-- Azuregos 6109, Azshara: the option that makes Azuregos attack closes the gossip window (-1), then script 15000 starts the attack
UPDATE `gossip_menu_option` SET `action_menu_id` = -1 WHERE `menu_id` = 15000 AND `id` = 0;
