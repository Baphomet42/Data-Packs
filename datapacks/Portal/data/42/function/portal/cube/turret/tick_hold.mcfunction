execute as @e[tag=42.tag.portal.cube.dis,predicate=42:portal/match_id] at @s rotated as @p[predicate=42:portal/match_id] run rotate @s ~ ~
execute as @e[tag=42.tag.portal.cube.dis,x_rotation=0.1..90,predicate=42:portal/match_id] at @s run rotate @s ~ 0

#TODO optimize turret hitbox change
execute unless entity @e[tag=42.tag.portal.cube.dis,x_rotation=-90..-30,predicate=42:portal/match_id] as @e[tag=42.tag.portal.cube.hit,predicate=42:portal/match_id] run data merge entity @s {width:1.01,height:1.51}
execute if entity @e[tag=42.tag.portal.cube.dis,x_rotation=-90..-30,predicate=42:portal/match_id] as @e[tag=42.tag.portal.cube.hit,predicate=42:portal/match_id] run data merge entity @s {width:1.5,height:1.01}