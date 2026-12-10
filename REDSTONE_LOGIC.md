# Lógica de redstone: Smart Farm

Este documento explica **por que** a farm funciona: o caminho do sinal, os tempos, a força da redstone e as decisões de projeto que garantem colheita automática, base preservada e armazenamento correto.

---

## 1. O fluxo completo

```
 ENTRADAS                    PROCESSAMENTO                 SAÍDAS / AÇÕES
 ────────                    ─────────────                 ──────────────
 Observador 1 ─┐
 Observador 2 ─┤
     ...       ├──►  LINHA DE REDSTONE  ──►  pedra lisa ──►  8 PISTÕES   ──► cana cai
 Observador 8 ─┤     (porta lógica OU)                          │
 Botão manual ─┘            │                                   ▼
                            └──────────────────────────►  LÂMPADA (pisca)
                                                                │
                                         ┌──────────────────────┘
                                         ▼
                 CARRINHO COM FUNIL (puxa através da grama) ──► FUNIL ──► BAÚ
```

**Em uma frase:** quando *qualquer* cana chega ao 3º bloco, ou quando alguém aperta o botão, *todos* os pistões cortam o 2º bloco. A cana cai sobre a grama, o carrinho com funil a recolhe por baixo e o funil a guarda no baú.

---

## 2. Passo a passo de uma colheita

| # | O que acontece | Bloco | Detalhe técnico |
|---|---|---|---|
| 1 | A cana cresce do 2º para o 3º bloco | Cana (L5, z 0) | O crescimento muda o bloco que o observador vigia |
| 2 | O observador detecta a mudança | Observador (L5, z 1) | Emite um **pulso curto** (2 ticks de jogo ≈ 0,1 s) pela **parte de trás** |
| 3 | O pulso entra na linha de redstone | Pó (L5, z 2) | O pó colado na saída do observador recebe força **15** |
| 4 | O sinal se espalha pela linha | Pó x −1..8 | Perde **1 de força por bloco**, mas chega a todos |
| 5 | Cada pó energiza o bloco embaixo dele | Pedra lisa (L4, z 2) | Um bloco sólido embaixo do pó fica energizado |
| 6 | O bloco energizado aciona o pistão ao lado | Pistão (L4, z 1) | Pistões ligam quando um bloco vizinho está energizado |
| 7 | O pistão empurra o 2º bloco da cana | Cana (L4, z 0) | Cana não pode ser empurrada: ela **quebra e vira item** |
| 8 | O 3º bloco perde o apoio e quebra também | Cana (L5, z 0) | Também vira item |
| 9 | Os itens caem sobre a grama | Grama (L2, z 0) | A base de cana não segura itens; eles passam por ela |
| 10 | O carrinho passa por baixo e puxa os itens | Carrinho (L1) | O carrinho com funil puxa itens que estão até 1 bloco acima dele, **mesmo através de um bloco sólido** |
| 11 | O carrinho passa sobre o funil | Funil (L0, x −1) | O funil puxa os itens do carrinho |
| 12 | O funil empurra para o baú | Baú (L0, x −1, z −1) | Colheita armazenada ✔ |
| 13 | A lâmpada pisca | Lâmpada (L5, x −2) | A ponta da linha aponta para ela |

---

## 3. Por que a base é preservada

```
  L6  ████ telhado/claraboia     ← impede um 4º bloco
  L5  [3º] ◄── observador olha aqui (gatilho)
  L4  [2º] ◄── pistão empurra aqui (corte)
  L3  [1º] BASE  ← nenhum pistão alcança esta altura
  L2  grama + água
```

- O pistão está **na altura do 2º bloco**, nunca na altura da base.
- Quando o 2º bloco quebra, a **base continua plantada** e volta a crescer sozinha.
- O telhado em L6 deixa a cana com no máximo 3 blocos. Mesmo que a colheita atrase, ela não cresce para fora da estufa.

---

## 4. Força do sinal ao longo da linha

A linha tem **10 pós** (x −1 a 8). A fonte é o observador que disparou (força 15). Cada bloco de distância tira 1 ponto de força.

| Pior caso | Distância | Força que chega | Funciona? |
|---|---|---|---|
| Observador do módulo 1 (x 0) até a ponta leste (x 8) | 8 | 7 | ✔ |
| Observador do módulo 8 (x 7) até a lâmpada (x −1 → x −2) | 8 | 7 | ✔ |
| Botão (x 8) até a ponta oeste (x −1) | 9 | 6 | ✔ |

Basta força **1** para energizar o bloco de baixo. O pior caso, força 6, tem folga de sobra. Por isso a linha é **contínua, sem repetidores**, o que a deixa mais simples de construir e de explicar.

---

## 5. A linha é uma porta lógica OU

| Algum observador disparou? | Botão apertado? | Pistões |
|---|---|---|
| Não | Não | Parados |
| **Sim** | Não | **Colhem** |
| Não | **Sim** | **Colhem** |
| **Sim** | **Sim** | **Colhem** |

**Consequências do projeto:**
- **O teste manual não interfere no automático.** O botão é só mais uma entrada da mesma porta OU. Apertá-lo apenas antecipa a colheita.
- **A colheita é sincronizada.** Quando uma cana chega ao 3º bloco, todas as que já têm 2º bloco também são colhidas. A produção total é a mesma e a coleta fica organizada.
- **Expandir não exige lógica nova.** Cada módulo novo só adiciona mais uma entrada (observador) e mais uma saída (pistão) à mesma linha.

---

## 6. Tempos

| Evento | Duração |
|---|---|
| Pulso do observador | 2 ticks de jogo (≈ 0,1 s) |
| Pulso do botão de pedra | 20 ticks de jogo (1 s): os pistões ficam esticados 1 s |
| Extensão do pistão | 2 ticks de jogo |
| Crescimento da cana (velocidade normal) | Em média vários minutos por bloco. Para demonstrar, use `/gamerule randomTickSpeed 300` |

**Pulso extra (é normal):** quando o 3º bloco quebra, o observador vê outra mudança e manda um segundo pulso. Os pistões empurram de novo o espaço já vazio. Isso é inofensivo e ajuda a mostrar que o observador reage a **qualquer** mudança, inclusive a quebra.

---

## 7. O sistema de coleta

### Por que carrinho com funil?

Um funil comum só puxa itens que estão **dentro ou logo em cima dele**, e nada através de blocos. O **carrinho com funil** puxa itens que estão até 1 bloco acima dele, **mesmo com um bloco sólido no meio**. Isso permite:
- colocar a grama (o solo da cana) **diretamente sobre o trilho**;
- recolher a cana que cai em cima da grama **sem nenhum funil à vista** e sem água carregando itens.

### Por que o carrinho anda sozinho?

- O **bloco de redstone** em x = 4 energiza o trilho logo acima dele.
- Trilhos energizados ligados em linha repassam a energia até 8 trilhos de distância. De x = 4, ela alcança x −1 até x 8 inteiro.
- Trilho energizado **acelera** o carrinho. Ao bater num **para-choque** (x −2 ou x 9), o carrinho **volta**. Ele fica indo e voltando para sempre.

### Por que o funil não trava?

**Funil energizado para de funcionar.** Por isso o bloco de redstone fica em x = 4, longe do funil (x = −1). Nenhuma fonte de energia encosta no funil.

---