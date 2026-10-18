function 42:portal/pellet/emitter/kill_pellets
fill ^-1 ^ ^ ^1 ^ ^ air replace iron_chain
fill ^ ^-1 ^ ^ ^1 ^ air replace iron_chain
fill ~ ~ ~ ~ ~ ~ air replace barrier
function 42:portal/match_id
kill @e[tag=42.tag.portal.pellet.emitter.group,predicate=42:portal/match_id]