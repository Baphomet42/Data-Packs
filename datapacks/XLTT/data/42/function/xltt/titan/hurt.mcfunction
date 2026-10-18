execute on attacker if items entity @s weapon.mainhand *[custom_data~{42data:{xltt:{odm:{}}}}] run tag @e[limit=1,tag=42.tag.xltt.titan,predicate=42:xltt/match_id] add 42.tag.xltt.titan.kill
execute on attacker if entity @s[type=player,gamemode=creative] run tag @e[limit=1,tag=42.tag.xltt.titan,predicate=42:xltt/match_id] add 42.tag.xltt.titan.kill
data remove entity @s attack