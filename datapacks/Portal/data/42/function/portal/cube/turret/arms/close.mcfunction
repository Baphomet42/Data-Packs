function 42:portal/match_id
execute at @s run playsound minecraft:entity.player.breath hostile @a ~ ~ ~ 2.5 1.8
tag @s remove 42.tag.portal.turret.open
execute as @e[tag=42.tag.portal.turret.arm_l,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[.1875f,.625f,-.125f]},interpolation_duration:6,start_interpolation:-1}
execute as @e[tag=42.tag.portal.turret.arm_r,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[-.25f,.625f,-.125f]},interpolation_duration:6,start_interpolation:-1}
execute as @e[tag=42.tag.portal.turret.arm_l2,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[.125f,.875f,-.09375f]},interpolation_duration:6,start_interpolation:-1}
execute as @e[tag=42.tag.portal.turret.arm_r2,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[-.1875f,.875f,-.09375f]},interpolation_duration:6,start_interpolation:-1}
execute as @e[tag=42.tag.portal.turret.arm_m,predicate=42:portal/match_id] run data merge entity @s {transformation:{translation:[-.1875f,1f,-.0625f],scale:[.375f,.0625f,.0625f]},interpolation_duration:6,start_interpolation:-1}