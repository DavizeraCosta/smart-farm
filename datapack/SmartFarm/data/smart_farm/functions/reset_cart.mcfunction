# /function smart_farm:reset_cart  ->  recoloca o carrinho com funil caso ele tenha sido removido.
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run kill @e[type=minecraft:hopper_minecart,distance=..16]
execute at @e[type=minecraft:armor_stand,tag=sf_origin,limit=1] run summon minecraft:hopper_minecart ~3.5 ~1.1 ~0.5 {Motion:[0.4d,0.0d,0.0d]}
