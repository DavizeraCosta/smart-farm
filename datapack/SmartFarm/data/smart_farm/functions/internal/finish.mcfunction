# Liga os trilhos e coloca o carrinho com funil em movimento.
setblock ~4 ~ ~0 minecraft:redstone_block
kill @e[type=minecraft:hopper_minecart,distance=..16]
summon minecraft:hopper_minecart ~3.5 ~1.1 ~0.5 {Motion:[0.4d,0.0d,0.0d]}
