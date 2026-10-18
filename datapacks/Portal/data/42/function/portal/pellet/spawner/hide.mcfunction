function 42:portal/match_id
tag @s remove 42.tag.portal.pellet.spawner.show
execute as @e[tag=42.tag.portal.pellet.spawner.group,predicate=42:portal/match_id] run data modify entity @s view_range set value 0f