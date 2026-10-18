function 42:portal/match_id
tag @s remove 42.tag.portal.zone.show
kill @e[tag=42.tag.portal.zone.group,tag=!42.tag.portal.zone,predicate=42:portal/match_id]
data modify entity @s view_range set value 0f
execute if score @s 42.obj.portal.var.x matches 1 if score @s 42.obj.portal.lvl matches ..0 run function 42:portal/zone/show