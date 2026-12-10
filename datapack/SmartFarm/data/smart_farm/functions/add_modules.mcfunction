# /function smart_farm:add_modules  ->  adiciona os módulos 2 a 8 a uma estufa criada com build_one.
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] positioned ~1 ~ ~ run function smart_farm:internal/module
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] positioned ~2 ~ ~ run function smart_farm:internal/module
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] positioned ~3 ~ ~ run function smart_farm:internal/module
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] positioned ~4 ~ ~ run function smart_farm:internal/module
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] positioned ~5 ~ ~ run function smart_farm:internal/module
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] positioned ~6 ~ ~ run function smart_farm:internal/module
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] positioned ~7 ~ ~ run function smart_farm:internal/module
tellraw @s [{"text":"[Smart Farm] ","color":"green","bold":true},{"text":"Módulos 2 a 8 adicionados.","color":"white","bold":false}]
