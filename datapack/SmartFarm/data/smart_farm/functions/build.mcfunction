# Smart Farm - por Davi Costa (github.com/DavizeraCosta)
# /function smart_farm:build  ->  constrói a estufa completa com 8 módulos.
function smart_farm:internal/new_origin
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run function smart_farm:internal/structure
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run function smart_farm:internal/modules_all
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run function smart_farm:internal/finish
tellraw @s [{"text":"[Smart Farm] ","color":"green","bold":true},{"text":"Estufa com 8 módulos construída ao sul.","color":"white","bold":false}]
