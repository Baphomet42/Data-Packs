function 42:portal/match_id
execute as @e[tag=42.tag.portal.laser.beam,predicate=42:portal/match_id] at @s run function 42:portal/laser/beam/fizzle
kill @e[tag=42.tag.portal.laser.emitter.group,predicate=42:portal/match_id]