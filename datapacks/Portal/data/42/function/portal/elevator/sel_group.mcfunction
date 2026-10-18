function 42:portal/match_id

execute at @e[tag=42.tag.portal.elevator.selgroup,limit=1,predicate=42:portal/match_id] run summon area_effect_cloud ~ ~ ~ {Tags:["42.tag.summon"],Duration:10,DurationOnUse:0,custom_particle:{type:"minecraft:flash",color:[1,1,1,1]},Radius:.25d,RadiusOnUse:0,RadiusPerTick:0,WaitTime:0}

scoreboard players operation @e[tag=42.tag.portal.elevator.main,limit=1,predicate=42:portal/match_id] 42.obj.portal.sel = @s 42.obj.portal.sel
execute as @e[tag=42.tag.portal.elevator.main,limit=1,predicate=42:portal/match_id] at @s run function 42:portal/tools/sel_new
