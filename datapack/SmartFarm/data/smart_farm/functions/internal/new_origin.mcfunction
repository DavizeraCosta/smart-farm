# Marca a origem da farm 4 blocos a oeste e 6 blocos ao sul do jogador (a farm fica à sua frente olhando para o SUL).
kill @e[type=minecraft:armor_stand,tag=sf_origin]
execute align xyz positioned ~-4 ~ ~6 run summon minecraft:armor_stand ~ ~ ~ {Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Tags:["sf_origin"]}
