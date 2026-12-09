# Especificação Técnica para Modelagem 3D (OpenSCAD)
**Projeto:** Mesa de Computador em Metalon com Torre Desmontável e Suporte Pantográfico Duplo para TV 55" + Soundbar  
**Objetivo no OpenSCAD:** Modelar a estrutura paramétrica completa, simular a cinemática do pantógrafo (de $+75^\circ$ a $-20^\circ$) e validar possíveis colisões com os 3 monitores, cabos, pistões a gás e borda da mesa antes da soldagem.

---

## 1. Sistema de Coordenadas e Convenções (OpenSCAD)

Para facilitar o espelhamento (`mirror([1,0,0])`) e a checagem de colisões, recomenda-se adotar o seguinte referencial em **milímetros (`mm`)**:

* **Eixo `X` (Largura):** Centralizado em `X = 0` (da esquerda `-575` até a direita `+575`).
* **Eixo `Y` (Profundidade):** `Y = 0` na **parede traseira**, crescendo para a frente do usuário até `Y = 610` (borda frontal da mesa).
* **Eixo `Z` (Altura):** `Z = 0` no **piso**, crescendo para cima.
  * Topo da estrutura metálica da mesa: `Z = 700`.
  * Face superior do tampo de MDF (`15 mm`): `Z_tampo = 715`.
  * *(Obs.: cotas relativas ao tampo serão indicadas como `Z_rel`, onde `Z = Z_tampo + Z_rel`.)*

---

## 2. Variáveis Paramétricas Sugeridas (Cabeçalho `.scad`)

```openscad
// --- PARÂMETROS GERAIS (mm) ---
mesa_larg = 1150;
mesa_prof = 610;
mesa_alt_metal = 700;
tampo_esp = 15;
z_tampo = mesa_alt_metal + tampo_esp; // 715 mm

// --- TORRE DESMONTÁVEL ---
torre_alt = 1250;          // Acima do tampo (Z_topo = 1965 mm)
torre_prof = 155;          // Y = 0 até Y = 155
sapata_prof = 400;         // Y = 0 até Y = 400 (pode testar 350 mm)
sapata_mao_h = 120;        // Altura da mão francesa na coluna

// --- PANTÓGRAFO DUPLO ---
braco_len = 380;           // Comprimento entre-centros dos furos
pino_y = 140;              // Lateral do tubo dianteiro da torre
pino_inf_z_rel = 950;      // Acima do tampo
pino_sup_z_rel = 1200;     // Acima do tampo (Hp = 250 mm)
quadro_drop = 500;         // Prolongamento do quadro abaixo do pino inferior

// --- CINEMÁTICA (ANIMAR PARA TESTE DE COLISÃO) ---
// +75 = Modo PC (recolhido) | -20 = Modo TV (abaixado)
angulo_braco = -20;        // Variar entre -20 e +75 (ou usar $t)

// --- PISTÃO A GÁS (PORTA-MALAS ~500 mm / 350-400 N) ---
pistao_base_z_rel = 900;   // 50 mm abaixo do pino inferior (dH = 300 mm)
pistao_furo_dist = 210;    // Furos de regulagem no braço superior: 190, 210, 230
```

---

## 3. Especificação dos Subconjuntos

### 3.1. Mesa Inferior (Já Cortada — Não Alterar Dimensões)
* **Perfil:** Metalon `20 × 30 mm` (chapa 18 / 1,2 mm).
* **Dimensões externas:** `1150 (X) × 610 (Y) × 700 (Z) mm`.
* **Vão interno:** `1110 (X) × 590 (Y) mm`.
* **Reforços já existentes no projeto:**
  * 4 mãos francesas superiores nos cantos (plano `X-Z`).
  * 1 travessa central sob o tampo (`X = 0`, de `Y = 20` a `Y = 590`).
  * 2 travessas laterais inferiores a `Z = 300 mm` (plano `Y-Z`).
  * Prateleira inferior esquerda para o gabinete do PC (com mãos francesas).
* **Única adição obrigatória:** 2 cantoneiras de aço (`espessura 3 mm`) soldadas nas costas dos pés traseiros (`Y = 0`) a `Z = 120 mm` do chão (acima do rodapé), para fixação na parede com bucha `S8` ou `S10` (trabalhando em cisalhamento contra tombamento).

### 3.2. Torre Desmontável (Estrutura Enxuta)
* **Perfis:** Metalon `30 × 20 mm` (novo, 2 barras de 6 m, chapa 16 ou 18) + `20 × 20 mm` (reaproveitado das sobras já cortadas).
* **Dimensões:** `1150 (X) × 155 (Y) × 1250 (Z_rel) mm`.
* **4 Colunas Verticais (`30 × 20 mm`):** Orientadas com o lado de **`30 mm` na profundidade (`Y`)** e `20 mm` na largura (`X`).
* **Travamentos mínimos (enxutos):**
  * **Laterais (`Y = 0` a `155`):** Apenas 2 diagonais simples em `20 × 20 mm` por lado (fechando os triângulos).
  * **Traseira (`Y = 0`):** 2 travessas horizontais simples em `30 × 20 mm` (vão de `1110 mm`) + 2 mãos francesas curtas (`200 mm`) em `20 × 20 mm` nos cantos superiores.
* **Sapatas Avançadas na Base (2 unidades, `X = ±565`):**
  * Tubo `30 × 20 mm` correndo sobre o tampo de `Y = 0` até `Y = 400 mm` (avaliar redução para `350 mm` no SCAD).
  * 1 mão francesa em `20 × 20 mm` por lado ligando a ponta frontal da sapata até `Z_rel = 120 mm` na coluna dianteira.
  * **Fixação Torre ↔ Mesa:** 4 parafusos passantes `M8` (2 por lado, entre-eixos de `365 mm`, em `Y = 20` e `Y = 385`) atravessando sapata + MDF `15 mm` + longarina `20 × 30` da mesa, com arruelas largas de funileiro e porcas parlock.

### 3.3. Pantógrafo Duplo Lateral (Esquerdo e Direito)
* **Conceito:** Dois paralelogramos articulados montados diretamente na face lateral das colunas dianteiras da torre (`Y = 140 mm`), eliminando o esforço concentrado no meio do vão de `1110 mm`.
* **Geometria dos pinos traseiros:**
  * Pino inferior: `Y = 140`, `Z_rel = 950`.
  * Pino superior: `Y = 140`, `Z_rel = 1200`.
  * Altura do paralelogramo: $H_p = 250\text{ mm}$.
* **4 Braços Paralelos (2 por lado):**
  * Comprimento entre-centros: $L_b = 380\text{ mm}$.
  * Material: Barra chata `38 × 4,75 mm` (`1.1/2" × 3/16"`) em pé *(ou metalon `30 × 20` em pé com buchas de tubo redondo soldadas internamente nos furos)*.
* **8 Articulações:** Parafusos `M10` classe `8.8` + arruelas de nylon/tecnil entre as chapas + porcas parlock.
* **Pistões a Gás (1 par de porta-malas automotivo):**
  * Especificação alvo: **~500 mm aberto / ~300 mm fechado** (curso ~200 mm), força de **350 N a 400 N (~35 a 40 kgf)** por unidade.
  * Ancoragem inferior na torre: `Z_rel = 900 mm` (deslocada ~20 mm lateralmente para não raspar no braço inferior).
  * Ancoragem superior no braço superior: 3 furos de regulagem a `190 mm`, `210 mm` e `230 mm` do pino traseiro superior.
  * Comprimentos teóricos no furo central (`210 mm`): **`506 mm` em $+75^\circ$** e **`302 mm` em $-20^\circ$** (curso `204 mm`).
* **Travas Mecânicas Obrigatórias:**
  * **Modo PC ($+75^\circ$):** 2 pinos trava / ferrolhos mecânicos (impedem queda da TV caso um pistão perca pressão).
  * **Modo TV ($-20^\circ$):** 2 batentes de borracha limitando o fim de curso.

### 3.4. Quadro Frontal Móvel ("H" Rígido) + Suporte ELG
* **Função:** Conectar os dois paralelogramos na frente, obrigando ambos os lados a subirem e descerem nivelados.
* **Material:** Metalon `30 × 20 mm`.
* **Largura:** `1110 mm` (entre os braços).
* **Montantes verticais:** Unem os pinos frontais (`Hp = 250 mm`) e descem **`500 mm`** abaixo do pino inferior.
* **Travessa intermediária (`30 × 20` em pé):** Recebe no centro a chapa do **suporte fixo ultra-slim ELG** já existente (largura ~445 mm, furação VESA `300 × 200 mm`).
* **Travessa inferior:** Recebe 2 apoios em "L" para a **Soundbar Samsung** e 1 **alça central inferior** para puxar/subir o conjunto sem tocar na tela OLED.

---

## 4. Volumes de Envelope e Colisão (Modelar como Semitransparentes no SCAD)

Para validar o projeto visualmente e numericamente no OpenSCAD, incluir estes sólidos de referência (`%` ou `color(..., 0.3)`):

1. **TV LG OLED C1 55":**
   * Dimensões: `1230 (X) × 47 (Y) × 710 (Z) mm`.
   * Massa: `18,9 kg`.
   * Furação VESA `300 × 200 mm` concentrada na **metade inferior** da traseira.
   * Offset da traseira do quadro móvel até a traseira da TV (espessura do quadro `20 mm` + suporte ELG `30 mm`): **`~50 mm`**.
2. **Soundbar Samsung 11.1.4:**
   * Dimensões: `1230 (X) × 138 (Y) × 70 (Z) mm`.
   * Massa: `7,7 kg`.
   * Posicionada logo abaixo da borda inferior da TV.
3. **Conjunto de 3 Monitores (Central Ultrawide Horizontal + 2 Laterais Verticais em Ângulo):**
   * Largura total estimada: `1180 a 1220 mm` (centrado em `X = 0`).
   * Altura máxima do topo acima do tampo: **`Z_rel = 650 mm`**.
   * Projeção frontal máxima (das costas do monitor central até a ponta dianteira dos laterais verticais): **`300 mm`**.
   * Testar dois cenários de posicionamento no SCAD:
     * *Cenário 1 (recuado):* costas do central em `Y = 100` → pontas em **`Y = 400 mm`**.
     * *Cenário 2 (à frente da torre):* costas do central em `Y = 160` → pontas em **`Y = 460 mm`**.
4. **Área de Teclado e Mouse:**
   * Bloco de referência sobre o tampo (`Z_rel = 0` a `50 mm`, `Y = 350` a `580 mm`).

---

## 5. Resumo de Engenharia (Cargas e Validações)

* **Massa total suspensa no quadro móvel:** ~`32,0 kg` (TV `18,9 kg` + Soundbar `7,7 kg` + ELG/quadro `5,4 kg`) + `4,0 kg` dos braços/pistões.
* **Momento estático na torre (TV abaixada a $-20^\circ$):** $M_{\text{est}} \approx 140\text{ N}\cdot\text{m}$ ($14{,}2\text{ kgf}\cdot\text{m}$).
* **Esforço nos 4 parafusos M8 da sapata (`400 mm`, entre-eixos `365 mm`):**
  * TV parada: tração de `~3,7 kgf` por parafuso traseiro; compressão de `~26 kgf` por lado na ponta frontal.
  * Puxão dinâmico (`10 kgf` na alça): tração de `~16 kgf` por parafuso traseiro.
* **Estabilidade (eixo nos pés frontais em `Y = 610 mm`):**
  * **TV parada:** centro de massa da TV + Soundbar fica em `Y ≈ 570–580 mm` (**30 a 40 mm para dentro da borda da mesa**). Momento tombador = **zero**.
  * **Puxão forte (`20 kgf` na alça):** as 2 cantoneiras baixas na parede seguram `~4,5 kgf` por bucha em cisalhamento.

---

## 6. Checklist de Falhas para Identificar no OpenSCAD

Ao animar `angulo_braco` de `+75` até `-20` no OpenSCAD, verificar especificamente:

1. **Colisão na descida (Soundbar/Alça × Monitores):** No instante em que a base da soundbar/alça cruza `Z_rel = 650 mm`, qual é a folga real em `Y` em relação às pontas dos monitores (`Y = 400` e `Y = 460`)?
2. **Colisão lateral (Braços/Pistões × Colunas e Monitores):** Os pistões deslocados `20 mm` lateralmente raspam nos braços paralelos, nas orelhas dos pinos ou nos monitores verticais durante o curso?
3. **Curso real do pistão:** Medir a distância exata entre os pontos de ancoragem do pistão em `+75°` e `-20°` para os 3 furos (`190`, `210`, `230 mm`), garantindo que não dê fim de curso antes dos batentes.
4. **Conflito da sapata com os braços dos monitores:** A sapata de `400 mm` e a mão francesa (`h = 120 mm`) interferem nos grampos/bases dos braços articulados dos 3 monitores sobre o tampo?
5. **Passagem de cabos:** Verificar o caminho dos cabos HDMI e força da TV/Soundbar acompanhando um dos braços do pantógrafo sem dobrar seco nos pinos.