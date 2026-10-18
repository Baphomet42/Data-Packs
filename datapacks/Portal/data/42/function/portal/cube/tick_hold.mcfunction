# tp
execute if entity @s[tag=42.tag.portal.cube.size_1] as @a[limit=1,x_rotation=-90..26,predicate=42:portal/match_id] at @s anchored eyes run function 42:portal/cube/hold
execute if entity @s[tag=42.tag.portal.cube.size_2] as @a[limit=1,x_rotation=-90..26,predicate=42:portal/match_id] at @s anchored eyes run function 42:portal/cube/radio/hold
# tp looking down
execute if entity @s[tag=42.tag.portal.cube.size_1] as @a[limit=1,x_rotation=26..90,predicate=42:portal/match_id] at @s anchored eyes rotated ~ 26 run function 42:portal/cube/hold
execute if entity @s[tag=42.tag.portal.cube.size_2] as @a[limit=1,x_rotation=26..90,predicate=42:portal/match_id] at @s anchored eyes rotated ~ 26 run function 42:portal/cube/radio/hold
# flip rotation
execute if entity @s[tag=42.tag.portal.radio] as @e[tag=42.tag.portal.cube.dis,predicate=42:portal/match_id] rotated as @a[limit=1,predicate=42:portal/match_id] run rotate @s ~180 0
execute if entity @s[tag=42.tag.portal.cube.laser] as @e[tag=42.tag.portal.cube.dis,predicate=42:portal/match_id] rotated as @a[limit=1,predicate=42:portal/match_id] run rotate @s ~ 0
execute if entity @s[tag=42.tag.portal.cube.laser] rotated as @a[limit=1,predicate=42:portal/match_id] run rotate @s ~ 0
# tilt turret
execute if entity @s[tag=42.tag.portal.turret] run function 42:portal/cube/turret/tick_hold
# reset motion
execute at @s run tp @s @s