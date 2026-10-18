function 42:portal/match_id
execute as @e[tag=42.tag.portal.cube.dis,predicate=42:portal/match_id] at @s run rotate @s ~ 0
tag @e[tag=42.tag.portal.cube.main,predicate=42:portal/match_id] remove 42.tag.portal.turret.off
tag @e[tag=42.tag.portal.cube.main,predicate=42:portal/match_id] remove 42.tag.portal.turret.malfunction
data merge entity @e[tag=42.tag.portal.turret.eye,limit=1,predicate=42:portal/match_id] {block_state:"minecraft:red_shulker_box",brightness:{block:12,sky:12}}
execute if entity @s[tag=42.tag.portal.turret.oracle] run function 42:portal/cube/turret/setup_oracle