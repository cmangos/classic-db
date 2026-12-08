-- Stratholme: gates and doors with a key lock stay locked until opened with their key or a lockpick
-- Evidence found: all of them have GO_FLAG_LOCKED and GO_FLAG_NODESPAWN (34) until opened, like King's Square Gate 175352
UPDATE `gameobject_template` SET `flags` = 34 WHERE `entry` IN (
175353, -- King's Square Gate (Key to the City)
175356, -- Gauntlet Gate (Key to the City)
175357, -- Gauntlet Gate (Key to the City)
175968, -- Hoard Door (The Scarlet Key)
176194); -- Hall of the High Command (The Scarlet Key)
