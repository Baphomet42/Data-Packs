function 42:portal/match_id
kill @e[tag=42.tag.portal.pellet.spawner.group,predicate=42:portal/match_id]
execute if entity @s[tag=42.tag.portal.pellet,tag=42.tag.portal.pellet.super] at @s run function 42:portal/pellet/spawner/setup_super