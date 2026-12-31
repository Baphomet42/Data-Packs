scoreboard players reset @s hat
execute unless items entity @s weapon.mainhand * unless items entity @s armor.head * run return fail

item override entity @s {type:"minecraft:group",terms:[{type:"minecraft:slot_range",source:"this",slots:"weapon.mainhand"},{type:"minecraft:slot_range",source:"this",slots:"armor.head"}]} from entity @s {type:"minecraft:group",terms:[{type:"minecraft:slot_range",source:"this",slots:"armor.head"},{type:"minecraft:slot_range",source:"this",slots:"weapon.mainhand"}]}
playsound minecraft:item.armor.equip_generic player @s