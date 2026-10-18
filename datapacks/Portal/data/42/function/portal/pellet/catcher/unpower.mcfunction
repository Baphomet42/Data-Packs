tag @s remove 42.tag.portal.pellet.catcher.on
function 42:portal/match_id
data merge entity @e[tag=42.tag.portal.pellet.catcher.glass,limit=1,sort=nearest,predicate=42:portal/match_id] {block_state:"minecraft:blue_stained_glass"}
function 42:portal/unpower