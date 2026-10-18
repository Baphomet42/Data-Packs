execute at @e[tag=42.tag.portal.elevator.main,predicate=42:portal/match_id] run tp @e[tag=42.tag.portal.elevator.car,limit=1,predicate=42:portal/match_id] ~ ~.5 ~
tag @s add 42.tag.portal.elevator.at_start
tag @s remove 42.tag.portal.elevator.at_end
function 42:portal/elevator/walls/reset
function 42:portal/elevator/move/snap_rider