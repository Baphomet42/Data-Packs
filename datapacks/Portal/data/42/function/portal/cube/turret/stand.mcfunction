function 42:portal/match_id
execute as @e[tag=42.tag.portal.cube.dis,predicate=42:portal/match_id] at @s run rotate @s ~ 0
execute as @e[tag=42.tag.portal.cube.hit,predicate=42:portal/match_id] run data merge entity @s {width:1.01,height:1.51}