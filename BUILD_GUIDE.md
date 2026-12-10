# Guia de construção: Smart Farm

Este guia monta a estufa **camada por camada**, de baixo para cima. Cada camada tem:
- um diagrama visto de cima;
- a lista de blocos com coordenadas relativas;
- a direção correta dos blocos que têm "frente".

> **Dica:** se preferir, o datapack (`/function smart_farm:build`) constrói tudo isso automaticamente. Este guia é para construir à mão, entender cada peça ou ensinar passo a passo.

---

## 1. Sistema de coordenadas

Tudo é medido a partir de uma **origem O**: o bloco **embaixo do trilho do módulo 1**.

| Eixo | Direção no jogo | No guia |
|---|---|---|
| **x** | Leste (+) / Oeste (−) | Os módulos 1 a 8 ficam em **x = 0 a 7** |
| **y** | Para cima | Camadas **L0** (chão) até **L6** (telhado) |
| **z** | Sul (+) / Norte (−) | A frente de vidro fica no **norte (z = −1)** |

- Para saber para onde você está olhando, aperte **F3** e veja `Facing`.
- **Módulo n** = coluna `x = n − 1`. O módulo 1 fica em x = 0 e o módulo 8 em x = 7.
- O piso onde você pisa fica em **y = −1**. A camada **L0** fica na altura dos seus pés.

---

## 2. Como um módulo funciona (corte lateral)

Visto do **leste**, olhando para o oeste. O norte (frente da estufa) fica à esquerda.

```
          z = -1      z = 0           z = 1              z = 2             z = 3
  L6     telhado     claraboia       telhado            telhado           telhado
  L5     vidro       (3º bloco) ◄─── OBSERVADOR ▸ saída ▸ PÓ DE REDSTONE   vidro
  L4     vidro       (2º bloco) ◄─── PISTÃO             PEDRA LISA        vidro
  L3     vidro       CANA (base)     tijolo             tijolo            tijolo
  L2     madeira     GRAMA           ÁGUA               tijolo            tijolo
  L1     vidro       TRILHO + 🛒     tijolo             tijolo            tijolo
  L0     tijolo      pedra lisa      tijolo             tijolo            tijolo
```

- **Observador** (L5, z = 1): o rosto olha para o **norte**, para o espaço do 3º bloco da cana. A saída (ponto vermelho) aponta para o **sul**, direto no pó de redstone.
- **Pistão** (L4, z = 1): a cabeça aponta para o **norte**, para o 2º bloco da cana.
- **Redstone** (L5, z = 2): fica em cima da pedra lisa. Quando liga, energiza a pedra lisa, que está colada no pistão.
- **Carrinho com funil** (L1): corre embaixo da grama e puxa os itens que caem em cima dela, atravessando o bloco.

---

## 3. Legenda dos diagramas

| Símbolo | Bloco | Símbolo | Bloco |
|---|---|---|---|
| `#` | Tijolos de pedra | `P` | **Pistão** (cabeça → norte) |
| `=` | Pedra lisa | `O` | **Observador** (rosto → norte) |
| `G` | Vidro | `-` | Pó de redstone |
| `\|` | Tronco de abeto | `L` | Lâmpada de redstone |
| `w` | Tábuas de abeto | `R` | Bloco de redstone |
| `_` | Laje de abeto | `r` | Trilho energizado |
| `g` | Bloco de grama | `H` | Funil (→ norte, para o baú) |
| `~` | Água (fonte) | `C` | Baú |
| `c` | Cana-de-açúcar | `b` | Botão de pedra |
| `f` | Cerca de abeto | `s` | Escada de abeto (sobe para o oeste) |
| `*` | Lanterna | `$` | Placa |
| `.` | Andesito polido (piso) | (espaço) | Ar |

Nos diagramas, o **norte fica em cima** e o **leste à direita**. A régua de cima mostra o **x** (`-` para x negativo); cada linha mostra o **z**.

---

## 4. Camada por camada

### Piso (y = −1)

Andesito polido de **x −4 a 12** e **z −5 a 7**, com um caminho de tábuas de abeto na frente (**x −1 a 9**, **z −5 a −2**).

### L0: base, funil e baú (y = 0)

```
        ---012345678901      (x)
z=-1      |C#########|
z= 0      #H====R====#
z= 1      ############
z= 2      ############
z= 3      |##########|
z= 4      #############s
z= 5      #############s
z= 6      ############
```

| Posição | Bloco | Observação |
|---|---|---|
| x −2..9, z −1..3 | Tijolos de pedra | Base da estufa |
| x 0..8, z 0 | Pedra lisa | Apoio do trilho |
| **x 4, z 0** | **Bloco de redstone** | Energiza todos os trilhos |
| **x −1, z −1** | **Baú** (virado para o norte) | Coloque antes do funil |
| **x −1, z 0** | **Funil → norte** | Agache (Shift) e clique na face sul do baú |
| x −2 e 9, z −1 e 3 | Tronco de abeto | Pilares dos cantos |
| x −2..9, z 4..6 | Tijolos de pedra | Base do mezanino |
| x 11, z 4..5 | Escada de abeto (sobe para o oeste) | 1º degrau |

> Aviso: O **funil** precisa apontar para o baú. Se ele apontar para baixo, a colheita não chega.
> Aviso 2: O **bloco de redstone** fica no meio (x = 4) e não pode encostar no funil. Funil energizado **trava**.

### L1: trilho do carrinho com funil (y = 1)

```
        ---012345678901
z=-2       $  $                 placas: BAÚ (x -1) e CARRINHO (x 2)
z=-1      |GGGGGGGGGG|
z= 0      #rrrrrrrrrr#
z= 1      ############
z= 2      ############
z= 3      |##########|
z= 4      ############s
z= 5      ############s
z= 6      ############f
```

| Posição | Bloco | Observação |
|---|---|---|
| **x −1..8, z 0** | **Trilho energizado** (leste ↔ oeste) | 10 trilhos em linha reta |
| x −2 e x 9, z 0 | Tijolos de pedra | "Para-choques": o carrinho bate e volta |
| x −1..8, z −1 | Vidro | Janela para ver o carrinho |
| x 10, z 4..5 | Escada de abeto (sobe para o oeste) | 2º degrau (com tijolo embaixo em L0) |

**Carrinho com funil:** coloque-o no trilho de **x = −1**, encostado no para-choque. O trilho energizado empurra para longe do bloco, e o carrinho começa a ir e voltar sozinho.

### L2: solo e canal de água (y = 2)

```
        ---012345678901
z=-2             $              placa: SMART FARM (x 4)
z=-1      |wwwwwwwwww|
z= 0      ##gggggggg##
z= 1      ##~~~~~~~~##
z= 2      ############
z= 3      |##########|
z= 4      wwwwwwwwwwww          (piso do mezanino)
z= 5      wwwwwwwwwwww
z= 6      wwwwwwwwwwww
```

| Posição | Bloco | Observação |
|---|---|---|
| **x 0..7, z 0** | **Bloco de grama** | Fica **em cima do trilho**. Coloque depois dos trilhos |
| **x 0..7, z 1** | **Água** | Um balde por bloco; encosta no solo da cana |
| x −1 e 8, z 0..1 | Tijolos de pedra | Fecham o canal de água |
| x −1..8, z −1 | Tábuas de abeto | Faixa decorativa da frente |
| x −2..9, z 4..6 | Tábuas de abeto | Piso do mezanino |

> A água precisa ficar **ao lado** do bloco de grama, na mesma altura. Sem água, a cana não pode ser plantada.

### L3: base da cana (y = 3)

```
        ---012345678901
z=-2               $            placa: CANA (x 6)
z=-1      |GGGGGGGGGG|
z= 0      GGccccccccGG
z= 1      G##########G
z= 2      G##########G
z= 3      |##########|
z= 4      f$$ $ $ $ $           placas do mezanino (x -1, 0, 2, 4, 6, 8)
z= 5      f
z= 6      ffffffffffff
```

| Posição | Bloco | Observação |
|---|---|---|
| **x 0..7, z 0** | **Cana-de-açúcar** | A base, que **nunca é colhida** |
| x 0..7, z 1 | Tijolos de pedra | Tampa da água e apoio do pistão |
| x 0..7, z 2 | Tijolos de pedra | Apoio da pedra lisa |
| x −1 e 8, z 0 | Vidro | Segura os itens dentro da linha |
| x −2 e 9, z 0..2 | Vidro | Paredes laterais |
| x −2..9, z 6 | Cerca de abeto | Parapeito do mezanino |

### L4: pistões (y = 4)

```
        ---012345678901
z=-1      |GGGGGGGGGG|
z= 0      GG        GG          (ar: espaço do 2º bloco da cana)
z= 1      G#PPPPPPPP#G
z= 2      G==========G
z= 3      |GGGGGGGGGG|
z= 6      *     *    *          lanternas sobre a cerca
```

| Posição | Bloco | Direção |
|---|---|---|
| **x 0..7, z 1** | **Pistão normal (não grudento)** | **Cabeça → NORTE** (para a cana) |
| x −1..8, z 2 | **Pedra lisa** | Bloco que conduz o sinal para o pistão |
| x 0..7, z 0 | **Ar** | Deixe livre: é aqui que a cana cresce e é cortada |
| x −1..8, z 3 | Vidro | Janela da seção educativa |

**Como colocar o pistão virado para o norte:** o pistão sempre aponta a cabeça **para você**. Fique **ao norte** da posição (no lado da cana), **olhe para o SUL** com a mira na horizontal e coloque.

### L5: observadores e linha de redstone (y = 5)

```
        ---012345678901
z=-2       *    *   *           lanternas penduradas
z=-1      |GGGGGGGGGG|
z= 0      GG        GG          (ar: espaço do 3º bloco da cana)
z= 1      G#OOOOOOOO#G
z= 2      L----------G
z= 3      |GGGGGGGGGw|
z= 4                b           botão de teste manual
```

| Posição | Bloco | Direção |
|---|---|---|
| **x 0..7, z 1** | **Observador** | **Rosto → NORTE** (olhando para a cana); ponto vermelho → sul |
| **x −1..8, z 2** | **Pó de redstone** | Linha reta leste ↔ oeste, em cima da pedra lisa |
| **x −2, z 2** | **Lâmpada de redstone** | Na ponta oeste da linha (saída visual) |
| **x 8, z 3** | Tábuas de abeto | Bloco do botão (no lugar do vidro) |
| **x 8, z 4** | **Botão de pedra** | Na face sul das tábuas (teste manual) |

**Como colocar o observador virado para o norte:** o rosto do observador olha **para onde você está olhando**. Fique **ao sul** (no mezanino), **olhe para o NORTE** e coloque. O ponto vermelho deve ficar virado para você.

> Observação: Coloque os observadores **antes** da cana crescer, ou eles disparam assim que colocados. Não tem problema, é só um pulso extra.

### L6: telhado (y = 6)

```
        ---012345678901
z=-2     ______________
z=-1     ______________
z= 0     __GGGGGGGGGG__         claraboia de vidro sobre a cana
z= 1     ______________
  ...    (lajes até z = 5)
```

| Posição | Bloco | Observação |
|---|---|---|
| x −3..10, z −2..5 | Laje de abeto (metade de baixo) | Telhado com beiral |
| x −1..8, z 0 | Vidro | Claraboia; também impede um 4º bloco de cana |
| x −1, 4 e 8, z −2 (L5) | Lanterna pendurada | Penduradas no beiral da frente |

---

## 5. Ordem recomendada de montagem

1. **Piso e base (L0):** baú, depois o funil (com Shift no baú), pedra lisa e o bloco de redstone por último.
2. **Trilhos (L1):** 10 trilhos energizados e os para-choques. Teste o carrinho.
3. **Solo e água (L2):** grama sobre os trilhos e a água ao lado.
4. **Cana (L3):** plante uma muda em cada grama.
5. **Pistões e pedra lisa (L4).**
6. **Observadores, redstone, lâmpada e botão (L5).**
7. **Paredes de vidro, telhado, mezanino, lanternas e placas.**

---

## 6. Construindo um módulo e expandindo para oito

Um **módulo** é uma fatia de 1 bloco de largura com estas 8 peças:

| Camada | z = 0 | z = 1 | z = 2 |
|---|---|---|---|
| L5 | ar | Observador (→ norte) | Pó de redstone |
| L4 | ar | Pistão (→ norte) | Pedra lisa |
| L3 | Cana | Tijolo | Tijolo |
| L2 | Grama | Água | – |

**Para começar com um módulo só:** construa a estrutura e o sistema de coleta completos (trilho de x −1 a 8), mas apenas o módulo 1 (x = 0). Nas posições dos outros módulos, deixe tijolos no lugar da grama e da água, para o canal ficar fechado.

**Para expandir:** troque os tijolos de cada posição pela fatia do módulo, em x = 1, 2, …, 7. Não muda nada na lógica: todos os módulos se ligam à mesma linha de redstone. Com o datapack, use `/function smart_farm:build_one` e depois `/function smart_farm:add_modules`.

---

## 7. Placas explicativas

**Na frente** (viradas para o norte):

| Local | Texto |
|---|---|
| x 4, L2 | **SMART FARM** / Estufa de / cana-de-açúcar / por Davi Costa |
| x −1, L1 | **BAÚ** / a colheita / chega aqui / embaixo |
| x 2, L1 | **CARRINHO** / COM FUNIL / recolhe a cana / pelo subsolo |
| x 6, L3 | **CANA** / cresce até / 3 blocos |

**No mezanino** (viradas para o sul, na ordem do processo):

| Local | Texto |
|---|---|
| x 0 | **1. OBSERVADOR** / vê a cana / chegar ao / 3º bloco |
| x 2 | **2. REDSTONE** / leva o sinal / para todos / os pistões |
| x 4 | **3. PISTÃO** / colhe o 2º / bloco e deixa / a base |
| x 6 | **4. CARRINHO** / recolhe e / leva ao baú |
| x 8 | **TESTE MANUAL** / aperte o / botão acima |
| x −1 | **LÂMPADA** / pisca a cada / colheita / (saída) |
