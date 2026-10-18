function 42:portal/match_id
scoreboard players set @a[predicate=42:portal/match_id] 42.obj.portal.id 0
tp @e[tag=42.tag.portal.cube.collision,predicate=42:portal/match_id] ~ -512 ~
kill @e[tag=42.tag.portal.cube.group,predicate=42:portal/match_id]