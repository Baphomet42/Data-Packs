function 42:portal/match_id
execute as @e[tag=42.tag.portal.laser.emitter.glass,predicate=42:portal/match_id] run data modify entity @s block_state set value "minecraft:gray_stained_glass"
tag @s[tag=42.tag.portal.laser.emitter] remove 42.tag.portal.laser.emitter.on

execute as @e[tag=42.tag.portal.laser.beam,predicate=42:portal/match_id] at @s run function 42:portal/laser/beam/fizzle