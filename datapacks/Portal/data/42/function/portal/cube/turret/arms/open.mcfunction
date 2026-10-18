function 42:portal/match_id
execute at @s run playsound minecraft:entity.player.breath hostile @a ~ ~ ~ 2.5 2
tag @s add 42.tag.portal.turret.open
execute as @e[tag=42.tag.portal.turret.arm_l,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[.4375f,.625f,-.125f]},interpolation_duration:3,start_interpolation:-1}
execute as @e[tag=42.tag.portal.turret.arm_r,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[-.5f,.625f,-.125f]},interpolation_duration:3,start_interpolation:-1}
execute as @e[tag=42.tag.portal.turret.arm_l2,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[.375f,.875f,-.09375f]},interpolation_duration:3,start_interpolation:-1}
execute as @e[tag=42.tag.portal.turret.arm_r2,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[-.4375f,.875f,-.09375f]},interpolation_duration:3,start_interpolation:-1}
execute as @e[tag=42.tag.portal.turret.arm_m,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[-.4375f,1f,-.0625f],scale:[.875f,.0625f,.0625f]},interpolation_duration:3,start_interpolation:-1}