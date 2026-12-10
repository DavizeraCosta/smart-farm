# Smart Farm: estufa automática de cana-de-açúcar

**Autor:** [Davi Costa](https://github.com/DavizeraCosta)
**Plataforma:** Minecraft Java Edition 1.16.5 (OptiFine), modo criativo, 100% vanilla

A Smart Farm é uma estufa que planta, vigia, colhe e armazena cana-de-açúcar sozinha. Por fora parece uma pequena estufa medieval de madeira, pedra e vidro. Por dentro é um laboratório de automação: cada etapa do processo (**sensor → sinal → ação → coleta → armazenamento**) fica à vista, com placas explicando cada parte.

---

## O que a farm faz

| Etapa | Componente | O que acontece |
|---|---|---|
| 1. Sensor | **Observador** | Detecta quando a cana cresce até o 3º bloco |
| 2. Sinal | **Redstone** | Leva o pulso do observador até todos os pistões |
| 3. Ação | **Pistão** | Quebra o 2º bloco da cana e **preserva a base**, que volta a crescer |
| 4. Coleta | **Carrinho com funil** | Passa por baixo do solo e recolhe a cana caída |
| 5. Armazenamento | **Funil + baú** | Descarrega o carrinho e guarda tudo no baú |
| Teste manual | **Botão** | Colhe na hora, sem atrapalhar o modo automático |
| Saída visual | **Lâmpada de redstone** | Pisca a cada colheita |

**Critérios de conclusão atendidos pelo projeto:**
- colhe automaticamente;
- preserva a base da plantação;
- armazena os recursos no baú;
- foi feita em módulos e expande para 8 módulos sem mudar a lógica.

---

## Visão geral da estufa

```
                   FRENTE (norte)                                  FUNDO (sul)
  ┌──────────────────────────────────────────┐   ┌──────────────────────────────────────────┐
  │  telhado de madeira + claraboia de vidro │   │  janela de vidro: redstone à mostra      │
  │  [vidro] cana cana cana cana ... (x8)    │   │  observadores ▸ linha de redstone ▸ botão│
  │  [madeira] placa "SMART FARM"            │   │  pistões  ▸ blocos condutores            │
  │  [vidro] carrinho com funil passando     │   │  placas 1-2-3-4 explicando o processo    │
  │  [baú] colheita                          │   │  mezanino com escada para os alunos      │
  └──────────────────────────────────────────┘   └──────────────────────────────────────────┘
```

- **Frente:** vidro para ver a cana crescer e o carrinho passar, baú acessível e placa de título.
- **Fundo (seção educativa):** um mezanino elevado deixa os alunos na altura exata da redstone. Atrás do vidro ficam os observadores, a linha de redstone e os pistões.
- **Iluminação:** lanternas penduradas na frente e sobre o parapeito do mezanino.

---

## Arquivos do projeto

| Arquivo | Conteúdo |
|---|---|
| [BUILD_GUIDE.md](BUILD_GUIDE.md) | Construção camada por camada, com diagramas, coordenadas e direção dos blocos |
| [MATERIALS.md](MATERIALS.md) | Lista de materiais por módulo, por sistema e da estufa completa |
| [REDSTONE_LOGIC.md](REDSTONE_LOGIC.md) | Como o sinal percorre o circuito, tempos, forças e por que a base é preservada |
| [TESTING.md](TESTING.md) | Roteiro de testes, resultados esperados e solução de problemas |
| [TEACHING_GUIDE.md](TEACHING_GUIDE.md) | Plano de aula, analogias para cada conceito e três desafios práticos |
| `datapack/SmartFarm/` | Datapack **opcional** que constrói a estufa automaticamente |
| `screenshots/` | Capturas de tela para o portfólio |

---

## Construção rápida com o datapack (opcional)

O datapack serve **apenas para construir**. A farm funciona só com blocos vanilla: depois de construída, continua funcionando mesmo se o datapack for removido.

1. Copie a pasta `datapack/SmartFarm` para `.minecraft/saves/<seu mundo>/datapacks/`.
2. No jogo, digite `/reload`.
3. Fique em um terreno plano **olhando para o SUL** (F3 → `Facing: south`).
4. Digite `/function smart_farm:build`.

| Comando | Função |
|---|---|
| `/function smart_farm:build` | Estufa completa com 8 módulos |
| `/function smart_farm:build_one` | Estufa com apenas o módulo 1 (ideal para aula passo a passo) |
| `/function smart_farm:add_modules` | Adiciona os módulos 2 a 8 |
| `/function smart_farm:demo_on` | Acelera o crescimento para demonstração |
| `/function smart_farm:demo_off` | Volta o crescimento ao normal |
| `/function smart_farm:reset_cart` | Recoloca o carrinho com funil |
| `/function smart_farm:clear` | Remove a estufa |
| `/function smart_farm:help` | Lista os comandos |

---

## Conceitos de programação demonstrados

| Na farm | Na programação |
|---|---|
| A cana cresce e o observador percebe | **Evento** (`quando algo acontecer...`) |
| Cresceu → pistão empurra | **Causa e efeito** / **condicional** (`se... então...`) |
| Observador e botão entram; pistão e lâmpada saem | **Entradas e saídas** |
| Ninguém precisa colher à mão | **Automação** |
| O mesmo módulo copiado 8 vezes | **Reutilização de componentes** / **funções** |
| Qualquer observador **ou** o botão disparam a colheita | **Lógica OU** |
| Testar, encontrar o erro, ajustar | **Resolução de problemas** / **depuração** |

---

## Capturas de tela

Capturas feitas no jogo (Minecraft 1.16.5 + OptiFine), na pasta `screenshots/`:

| Imagem | O que mostra |
|---|---|
| `01-estufa-frente.png` | Fachada da estufa: cana, observadores, pistões e janela do carrinho |
| `02-estufa-diagonal.png` | Vista geral com o mezanino e a escada |
| `03-cana-pistoes-observadores.png` | Os 8 módulos de perto |
| `04-redstone-visivel.png` | A linha de redstone vista do mezanino |
| `05-mezanino-placas.png` | Seção educativa com as placas 1-2-3 |
| `06-carrinho-com-funil.png` | O carrinho com funil chegando ao ponto de descarga |
| `07-bau-placa.png` | O baú de armazenamento |
| `08-teste-manual.png` | O botão de teste manual no mezanino |
| `09-colheita-em-acao.png` | Os pistões colhendo: canas saltando como itens |
| `10-bau-com-colheita.png` | O baú com **121 canas** colhidas automaticamente |

![Estufa Smart Farm](screenshots/01-estufa-frente.png)

---

## Autor e licença

Projeto desenvolvido por **[Davi Costa](https://github.com/DavizeraCosta)**.

© 2026 Davi Costa. **Todos os direitos reservados.** Este repositório pode ser visualizado para avaliação do trabalho do autor; cópia, modificação, distribuição ou uso, total ou parcial, dependem de autorização prévia por escrito. Veja o arquivo [LICENSE](LICENSE).

---

*Smart Farm: projeto autoral de [Davi Costa](https://github.com/DavizeraCosta) para testar automações em jogos.*
