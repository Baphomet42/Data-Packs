function 42:portal/match_id
kill @e[tag=42.tag.portal.gel.spawner.group,predicate=42:portal/match_id]
execute if entity @s[tag=42.tag.portal.gel.surface] at @s run function 42:portal/gel/spawner/setup