function 42:portal/match_id

scoreboard players set @s 42.obj.portal.time 1
function 42:portal/elevator/move/set/test_distance
execute unless entity @e[tag=42.tag.portal.elevator.marker,predicate=42:portal/match_id] as @e[tag=42.tag.portal.elevator.main,predicate=42:portal/match_id] at @s run function 42:portal/elevator/move/set/final
