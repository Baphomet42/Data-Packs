execute as @e[tag=42.tag.portal.elevator.door_l,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[-1.375f,-1.225f,1.375f],scale:[1.375f,2.35f,.125f]},interpolation_duration:10,start_interpolation:-1}
execute as @e[tag=42.tag.portal.elevator.door_r,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[0f,-1.225f,1.375f],scale:[1.375f,2.35f,.125f]},interpolation_duration:10,start_interpolation:-1}
execute as @e[tag=42.tag.portal.elevator.main,predicate=42:portal/match_id] at @s run fill ^-1 ^1 ^2 ^1 ^1 ^2 barrier replace #42:portal/portal_replace
execute at @e[tag=42.tag.portal.elevator.car,predicate=42:portal/match_id] run playsound minecraft:entity.player.breath block @a ~ ~ ~ 1 1.5
tag @e[tag=42.tag.portal.elevator.main,limit=1,predicate=42:portal/match_id] add 42.tag.portal.elevator.shut
function 42:portal/elevator/walls/reset