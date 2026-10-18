function 42:xltt/match_id

execute positioned ~ ~8 ~ rotated ~ 0 run tp @e[limit=1,type=item_display,tag=42.tag.xltt.titan.hit_tp,predicate=42:xltt/match_id] ^ ^ ^-.66
execute if entity @s[scores={42.obj.xltt.titan_time=3},predicate=42:on_ground,predicate=42:xltt/titan_speed_test] at @s run playsound entity.hoglin.step hostile @a ~ ~ ~ 4 .5
data modify entity @s Fire set value 0s

execute as @e[limit=1,tag=42.tag.xltt.titan.hit,predicate=42:xltt/match_id] run function 42:xltt/titan/hurt
execute if entity @s[tag=42.tag.xltt.titan.kill] run function 42:xltt/titan/death

scoreboard players add @s 42.obj.xltt.titan_time 1
scoreboard players set @s[scores={42.obj.xltt.titan_time=5..}] 42.obj.xltt.titan_time 0