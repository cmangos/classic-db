-- Ulathek 14523, Felwood: the option that makes Ulathek attack closes the gossip window (-1), then script 56002 starts the attack
UPDATE `gossip_menu_option` SET `action_menu_id` = -1 WHERE `menu_id` = 56002 AND `id` = 0;
