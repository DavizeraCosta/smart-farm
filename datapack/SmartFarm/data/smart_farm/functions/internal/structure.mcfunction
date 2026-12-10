# Smart Farm - estrutura (estufa, coleta e linha de redstone), sem os módulos de plantação.
# Executado a partir da ORIGEM da farm (canto do módulo 1, na altura do chão).
# Eixos: x = leste (módulos 1..8 em x=0..7) | y = altura (L0..L6) | z = sul (frente da estufa em z=-1).

# ---------- Limpeza e piso ----------
fill ~-4 ~ ~-5 ~12 ~7 ~7 minecraft:air
fill ~-4 ~-1 ~-5 ~12 ~-1 ~7 minecraft:polished_andesite
fill ~-1 ~-1 ~-5 ~9 ~-1 ~-2 minecraft:spruce_planks

# ---------- L0 : base, funil e baú ----------
fill ~-2 ~ ~-1 ~9 ~ ~3 minecraft:stone_bricks
fill ~0 ~ ~0 ~8 ~ ~0 minecraft:smooth_stone
setblock ~-1 ~ ~0 minecraft:hopper[facing=north]
setblock ~-1 ~ ~-1 minecraft:chest[facing=north]

# ---------- L1 : trilho do carrinho com funil (visível pela janela da frente) ----------
fill ~-2 ~1 ~-1 ~9 ~1 ~3 minecraft:stone_bricks
fill ~-1 ~1 ~-1 ~8 ~1 ~-1 minecraft:glass
fill ~-1 ~1 ~0 ~8 ~1 ~0 minecraft:powered_rail[shape=east_west]

# ---------- L2 : solo e canal de água (os módulos substituem as posições 0..7) ----------
fill ~-2 ~2 ~-1 ~9 ~2 ~3 minecraft:stone_bricks
fill ~-1 ~2 ~-1 ~8 ~2 ~-1 minecraft:spruce_planks

# ---------- L3 : base da cana ----------
fill ~-1 ~3 ~-1 ~8 ~3 ~-1 minecraft:glass
setblock ~-1 ~3 ~0 minecraft:glass
setblock ~8 ~3 ~0 minecraft:glass
fill ~-1 ~3 ~1 ~8 ~3 ~3 minecraft:stone_bricks

# ---------- L4 : pistões e blocos condutores ----------
fill ~-1 ~4 ~-1 ~8 ~4 ~-1 minecraft:glass
setblock ~-1 ~4 ~0 minecraft:glass
setblock ~8 ~4 ~0 minecraft:glass
fill ~-1 ~4 ~1 ~8 ~4 ~1 minecraft:stone_bricks
fill ~-1 ~4 ~2 ~8 ~4 ~2 minecraft:smooth_stone
fill ~-1 ~4 ~3 ~8 ~4 ~3 minecraft:glass

# ---------- L5 : observadores e linha de redstone ----------
fill ~-1 ~5 ~-1 ~8 ~5 ~-1 minecraft:glass
setblock ~-1 ~5 ~0 minecraft:glass
setblock ~8 ~5 ~0 minecraft:glass
fill ~-1 ~5 ~1 ~8 ~5 ~1 minecraft:stone_bricks
fill ~-1 ~5 ~2 ~8 ~5 ~2 minecraft:redstone_wire[east=side,west=side]
fill ~-1 ~5 ~3 ~8 ~5 ~3 minecraft:glass

# ---------- Paredes laterais e pilares de madeira ----------
fill ~-2 ~3 ~0 ~-2 ~5 ~2 minecraft:glass
fill ~9 ~3 ~0 ~9 ~5 ~2 minecraft:glass
fill ~-2 ~ ~-1 ~-2 ~5 ~-1 minecraft:spruce_log
fill ~9 ~ ~-1 ~9 ~5 ~-1 minecraft:spruce_log
fill ~-2 ~ ~3 ~-2 ~5 ~3 minecraft:spruce_log
fill ~9 ~ ~3 ~9 ~5 ~3 minecraft:spruce_log
setblock ~-2 ~1 ~0 minecraft:stone_bricks
setblock ~9 ~1 ~0 minecraft:stone_bricks

# ---------- Saída visual e teste manual ----------
setblock ~-2 ~5 ~2 minecraft:redstone_lamp
setblock ~8 ~5 ~3 minecraft:spruce_planks
setblock ~8 ~5 ~4 minecraft:stone_button[face=wall,facing=south]

# ---------- Telhado com claraboia ----------
fill ~-3 ~6 ~-2 ~10 ~6 ~5 minecraft:spruce_slab[type=bottom]
fill ~-1 ~6 ~0 ~8 ~6 ~0 minecraft:glass

# ---------- Mezanino de observação (atrás, para ver a redstone) ----------
fill ~-2 ~ ~4 ~9 ~1 ~6 minecraft:stone_bricks
fill ~-2 ~2 ~4 ~9 ~2 ~6 minecraft:spruce_planks
fill ~-2 ~3 ~6 ~9 ~3 ~6 minecraft:spruce_fence
fill ~-2 ~3 ~4 ~-2 ~3 ~5 minecraft:spruce_fence
setblock ~10 ~ ~4 minecraft:stone_bricks
setblock ~10 ~ ~5 minecraft:stone_bricks
fill ~10 ~1 ~4 ~10 ~1 ~5 minecraft:spruce_stairs[facing=west]
fill ~11 ~ ~4 ~11 ~ ~5 minecraft:spruce_stairs[facing=west]
setblock ~10 ~1 ~6 minecraft:spruce_fence

# ---------- Iluminação ----------
setblock ~-1 ~5 ~-2 minecraft:lantern[hanging=true]
setblock ~4 ~5 ~-2 minecraft:lantern[hanging=true]
setblock ~8 ~5 ~-2 minecraft:lantern[hanging=true]
setblock ~-2 ~4 ~6 minecraft:lantern
setblock ~4 ~4 ~6 minecraft:lantern
setblock ~9 ~4 ~6 minecraft:lantern

# ---------- Placas da frente (viradas para o norte) ----------
setblock ~4 ~2 ~-2 minecraft:spruce_wall_sign[facing=north]{Text1:'{"text":"SMART FARM","bold":true}',Text2:'{"text":"Estufa de"}',Text3:'{"text":"cana-de-açúcar"}',Text4:'{"text":"por Davi Costa"}'}
setblock ~-1 ~1 ~-2 minecraft:spruce_wall_sign[facing=north]{Text1:'{"text":"BAÚ","bold":true}',Text2:'{"text":"a colheita"}',Text3:'{"text":"chega aqui"}',Text4:'{"text":"embaixo"}'}
setblock ~2 ~1 ~-2 minecraft:spruce_wall_sign[facing=north]{Text1:'{"text":"CARRINHO","bold":true}',Text2:'{"text":"COM FUNIL"}',Text3:'{"text":"recolhe a cana"}',Text4:'{"text":"pelo subsolo"}'}
setblock ~6 ~3 ~-2 minecraft:spruce_wall_sign[facing=north]{Text1:'{"text":"CANA","bold":true}',Text2:'{"text":"cresce até"}',Text3:'{"text":"3 blocos"}'}

# ---------- Placas do mezanino (viradas para o sul) ----------
setblock ~0 ~3 ~4 minecraft:spruce_wall_sign[facing=south]{Text1:'{"text":"1. OBSERVADOR","bold":true}',Text2:'{"text":"vê a cana"}',Text3:'{"text":"chegar ao"}',Text4:'{"text":"3º bloco"}'}
setblock ~2 ~3 ~4 minecraft:spruce_wall_sign[facing=south]{Text1:'{"text":"2. REDSTONE","bold":true}',Text2:'{"text":"leva o sinal"}',Text3:'{"text":"para todos"}',Text4:'{"text":"os pistões"}'}
setblock ~4 ~3 ~4 minecraft:spruce_wall_sign[facing=south]{Text1:'{"text":"3. PISTÃO","bold":true}',Text2:'{"text":"colhe o 2º"}',Text3:'{"text":"bloco e deixa"}',Text4:'{"text":"a base"}'}
setblock ~6 ~3 ~4 minecraft:spruce_wall_sign[facing=south]{Text1:'{"text":"4. CARRINHO","bold":true}',Text2:'{"text":"recolhe e"}',Text3:'{"text":"leva ao baú"}'}
setblock ~8 ~3 ~4 minecraft:spruce_wall_sign[facing=south]{Text1:'{"text":"TESTE MANUAL","bold":true}',Text2:'{"text":"aperte o"}',Text3:'{"text":"botão acima"}'}
setblock ~-1 ~3 ~4 minecraft:spruce_wall_sign[facing=south]{Text1:'{"text":"LÂMPADA","bold":true}',Text2:'{"text":"pisca a cada"}',Text3:'{"text":"colheita"}',Text4:'{"text":"(saída)"}'}
