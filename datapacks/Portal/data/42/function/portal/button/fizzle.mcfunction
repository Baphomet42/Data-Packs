fill ~ ~ ~ ~ ~ ~ air replace iron_trapdoor
tag @s remove 42.tag.portal.btn.on
function 42:portal/unpower

function 42:portal/match_id
kill @e[tag=42.tag.portal.btn.group,predicate=42:portal/match_id]