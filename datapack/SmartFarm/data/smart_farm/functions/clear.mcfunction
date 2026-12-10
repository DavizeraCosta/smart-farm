# /function smart_farm:clear  ->  remove a estufa, o carrinho e os itens soltos, devolvendo o chão de grama.
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run kill @e[type=minecraft:hopper_minecart,distance=..16]
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run kill @e[type=minecraft:item,distance=..16]
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run fill ~-4 ~ ~-5 ~12 ~7 ~7 minecraft:air
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run fill ~-4 ~-1 ~-5 ~12 ~-1 ~7 minecraft:grass_block
kill @e[type=minecraft:armor_stand,tag=sf_origin]
tellraw @s [{"text":"[Smart Farm] ","color":"green","bold":true},{"text":"Estufa removida.","color":"white","bold":false}]
