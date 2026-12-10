# Smart Farm - UM módulo de plantação (coluna de 1 bloco de largura).
# Executado na posição do módulo: x = coluna do módulo, y = chão (L0), z = linha da cana.
# O mesmo arquivo é reutilizado para os 8 módulos (reutilização de componentes).

# L2: solo da cana (por cima do trilho) e água ao lado
setblock ~ ~2 ~ minecraft:grass_block
setblock ~ ~2 ~1 minecraft:water
# L3: base da cana (nunca é colhida) e apoio do pistão
setblock ~ ~3 ~ minecraft:sugar_cane
setblock ~ ~3 ~1 minecraft:stone_bricks
setblock ~ ~3 ~2 minecraft:stone_bricks
# L4: espaço do 2º bloco da cana, pistão virado para a cana (norte) e bloco condutor
setblock ~ ~4 ~ minecraft:air
setblock ~ ~4 ~1 minecraft:piston[facing=north]
setblock ~ ~4 ~2 minecraft:smooth_stone
# L5: espaço do 3º bloco, observador com a face para a cana (norte) e redstone atrás dele
setblock ~ ~5 ~ minecraft:air
setblock ~ ~5 ~1 minecraft:observer[facing=north]
setblock ~ ~5 ~2 minecraft:redstone_wire[east=side,west=side]
