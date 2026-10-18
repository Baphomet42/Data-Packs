function 42:portal/match_id
execute if score @s 42.obj.portal.time matches 10 run playsound minecraft:block.lever.click block @a ~ ~ ~ 1 .3
execute if score @s 42.obj.portal.time matches 10 run data merge entity @e[tag=42.tag.portal.pedestal.dis,limit=1,predicate=42:portal/match_id] {transformation:{translation:[-.15f,1.05f,-.15f]},interpolation_duration:10,start_interpolation:-1}
execute if score @s 42.obj.portal.time matches 10 run data merge entity @e[tag=42.tag.portal.pedestal.hit,limit=1,predicate=42:portal/match_id] {response:true}
execute if score @s 42.obj.portal.time matches 1 run function 42:portal/unpower
execute if score @s 42.obj.portal.time matches 1.. run scoreboard players remove @s 42.obj.portal.time 1
execute if score @s 42.obj.portal.time matches 1.. run data remove entity @e[tag=42.tag.portal.pedestal.hit,limit=1,predicate=42:portal/match_id] interaction
execute if score @s 42.obj.portal.time matches 0 as @e[limit=1,sort=nearest,tag=42.tag.portal.pedestal.hit,predicate=42:portal/match_id] at @s if function 42:portal/cube/interact_test as @e[tag=42.tag.portal.pedestal,limit=1,predicate=42:portal/match_id] run function 42:portal/button/interact_pedestal