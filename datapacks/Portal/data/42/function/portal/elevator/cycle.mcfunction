tag @s remove 42.tag.portal.temp
execute if entity @s[tag=42.tag.portal.elevator.exit_only] run tag @s add 42.tag.portal.temp
tag @s add 42.tag.portal.elevator.exit_only
execute if entity @s[tag=42.tag.portal.temp] run tag @s remove 42.tag.portal.elevator.exit_only
tag @s remove 42.tag.portal.temp

function 42:portal/match_id
execute at @e[tag=42.tag.portal.elevator.car,limit=1,predicate=42:portal/match_id] run particle flash{color:[1,1,1,1]}
execute at @e[tag=42.tag.portal.elevator.car,limit=1,predicate=42:portal/match_id] positioned ~ ~.5 ~ run function 42:portal/tools/notif
execute if entity @s[tag=!42.tag.portal.elevator.exit_only] at @e[tag=42.tag.portal.elevator.car,limit=1,predicate=42:portal/match_id] run data merge entity @e[tag=42.tag.portal.notif,limit=1,sort=nearest] {CustomName:"Exit Only: Off"}
execute if entity @s[tag=42.tag.portal.elevator.exit_only] at @e[tag=42.tag.portal.elevator.car,limit=1,predicate=42:portal/match_id] run data merge entity @e[tag=42.tag.portal.notif,limit=1,sort=nearest] {CustomName:"Exit Only: On"}