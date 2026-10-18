function 42:portal/match_id
execute as @e[tag=42.tag.portal.cube.dis,predicate=42:portal/match_id] at @s run rotate @s ~ -70
execute as @e[tag=42.tag.portal.cube.hit,predicate=42:portal/match_id] run data merge entity @s {width:1.5,height:1.01}
execute if entity @s[tag=!42.tag.portal.turret.off,tag=!42.tag.portal.turret.malfunction,tag=!42.tag.portal.cube.held] at @s run function 42:portal/cube/turret/malfunction