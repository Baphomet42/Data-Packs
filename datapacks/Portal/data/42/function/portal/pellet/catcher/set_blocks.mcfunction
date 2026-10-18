function 42:portal/match_id
execute if score @s 42.obj.portal.var.z matches 0 as @e[tag=42.tag.portal.pellet.catcher.group,predicate=42:portal/match_id] run rotate @s 0 -90
execute if score @s 42.obj.portal.var.z matches 1 as @e[tag=42.tag.portal.pellet.catcher.group,predicate=42:portal/match_id] run rotate @s 0 90
execute if score @s 42.obj.portal.var.z matches 2 as @e[tag=42.tag.portal.pellet.catcher.group,predicate=42:portal/match_id] run rotate @s 0 0
execute if score @s 42.obj.portal.var.z matches 3 as @e[tag=42.tag.portal.pellet.catcher.group,predicate=42:portal/match_id] run rotate @s 180 0
execute if score @s 42.obj.portal.var.z matches 4 as @e[tag=42.tag.portal.pellet.catcher.group,predicate=42:portal/match_id] run rotate @s 90 0
execute if score @s 42.obj.portal.var.z matches 5 as @e[tag=42.tag.portal.pellet.catcher.group,predicate=42:portal/match_id] run rotate @s -90 0

execute at @s if score @s 42.obj.portal.var.z matches 0..1 run fill ^-1 ^ ^ ^1 ^ ^ iron_chain[axis=y] replace #42:portal/portal_replace
execute at @s if score @s 42.obj.portal.var.z matches 0..1 run fill ^ ^-1 ^ ^ ^1 ^ iron_chain[axis=y] replace #42:portal/portal_replace
execute at @s if score @s 42.obj.portal.var.z matches 2..3 run fill ^-1 ^ ^ ^1 ^ ^ iron_chain[axis=z] replace #42:portal/portal_replace
execute at @s if score @s 42.obj.portal.var.z matches 2..3 run fill ^ ^-1 ^ ^ ^1 ^ iron_chain[axis=z] replace #42:portal/portal_replace
execute at @s if score @s 42.obj.portal.var.z matches 4..5 run fill ^-1 ^ ^ ^1 ^ ^ iron_chain[axis=x] replace #42:portal/portal_replace
execute at @s if score @s 42.obj.portal.var.z matches 4..5 run fill ^ ^-1 ^ ^ ^1 ^ iron_chain[axis=x] replace #42:portal/portal_replace
fill ~ ~ ~ ~ ~ ~ barrier replace iron_chain