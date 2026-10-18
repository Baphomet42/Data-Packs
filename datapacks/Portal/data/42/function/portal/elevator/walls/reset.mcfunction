execute as @e[tag=42.tag.portal.elevator.wall,predicate=42:portal/match_id] at @s run function 42:portal/elevator/walls/clear

execute at @e[tag=42.tag.portal.elevator.main,predicate=42:portal/match_id] run fill ~-2 ~ ~-2 ~2 ~2 ~2 air replace barrier
execute at @e[tag=42.tag.portal.elevator.end,predicate=42:portal/match_id] run fill ~-2 ~ ~-2 ~2 ~2 ~2 air replace barrier
execute if entity @s[tag=42.tag.portal.elevator.at_start] at @e[tag=42.tag.portal.elevator.main,predicate=42:portal/match_id] run fill ~-2 ~ ~-2 ~2 ~2 ~2 barrier replace #42:portal/portal_replace
execute if entity @s[tag=42.tag.portal.elevator.at_start] at @e[tag=42.tag.portal.elevator.main,predicate=42:portal/match_id] run fill ~-1 ~ ~-1 ~1 ~2 ~1 air replace barrier
execute if entity @s[tag=42.tag.portal.elevator.at_end] at @e[tag=42.tag.portal.elevator.end,predicate=42:portal/match_id] run fill ~-2 ~ ~-2 ~2 ~2 ~2 barrier replace #42:portal/portal_replace
execute if entity @s[tag=42.tag.portal.elevator.at_end] at @e[tag=42.tag.portal.elevator.end,predicate=42:portal/match_id] run fill ~-1 ~ ~-1 ~1 ~2 ~1 air replace barrier
execute if entity @s[tag=!42.tag.portal.elevator.shut] at @e[tag=42.tag.portal.elevator.main,predicate=42:portal/match_id] run fill ^-1 ^ ^-1 ^1 ^2 ^2 air replace barrier
execute if entity @s[tag=!42.tag.portal.elevator.shut] at @e[tag=42.tag.portal.elevator.end,predicate=42:portal/match_id] run fill ^-1 ^ ^-1 ^1 ^2 ^2 air replace barrier