# /function smart_farm:build_one  ->  constrói a estufa com apenas o MÓDULO 1 (para aula passo a passo).
function smart_farm:internal/new_origin
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run function smart_farm:internal/structure
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run function smart_farm:internal/module
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run function smart_farm:internal/finish
tellraw @s [{"text":"[Smart Farm] ","color":"green","bold":true},{"text":"Estufa com 1 módulo construída. Use smart_farm:add_modules para expandir.","color":"white","bold":false}]
