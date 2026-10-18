function 42:portal/vent/fizzle_cube
function 42:portal/match_id
fill ~-1 ~ ~-1 ~1 ~ ~1 air replace smooth_quartz
fill ~-1 ~-2 ~-1 ~1 ~-2 ~1 air replace smooth_quartz_slab
fill ~-1 ~-2 ~-1 ~1 ~ ~1 air replace #42:portal/portal_replace
kill @e[tag=42.tag.portal.vent.group,predicate=42:portal/match_id]