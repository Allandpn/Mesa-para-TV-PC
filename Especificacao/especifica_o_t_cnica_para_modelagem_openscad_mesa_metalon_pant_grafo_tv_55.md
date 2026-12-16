# Especificação Técnica para Modelagem 3D (OpenSCAD)
**Projeto:** Mesa de Computador em Metalon com Torre Desmontável e Suporte Pantográfico Duplo para TV 55" + Soundbar  
**Objetivo no OpenSCAD:** Modelar a estrutura paramétrica completa com conexões/encaixes realistas, simular a cinemática do pantógrafo (de $+75^\circ$ a $-45^\circ$), calcular o equilíbrio real dos pistões a gás e validar colisões com os 3 monitores, cabos, pistões e borda da mesa antes da soldagem.

---

## 1. Sistema de Coordenadas e Convenções (OpenSCAD)

Para facilitar o espelhamento (`mirror([1,0,0])`) e a checagem de colisões, adota-se o seguinte referencial em **milímetros (`mm`)**:

* **Eixo `X` (Largura):** Centralizado em `X = 0` (da esquerda `-575` até a direita `+575`).
* **Eixo `Y` (Profundidade):** `Y = 0` na **parede traseira**, crescendo para a frente do usuário até `Y = 610` (borda frontal da mesa).
* **Eixo `Z` (Altura):** `Z = 0` no **piso**, crescendo para cima.
  * Topo da estrutura metálica da mesa: `Z = 700`.
  * Face superior do tampo de MDF (`15 mm`): `Z_tampo = 715`.
  * *(Obs.: cotas relativas ao tampo serão indicadas como `Z_rel`, onde `Z = Z_tampo + Z_rel`.)*

---

## 2. Variáveis Paramétricas Principais (`scad/main.scad` e `scad/params.scad`)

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
sapata_prof = 400;         // Y = 0 até Y = 400
sapata_mao_h = 120;        // Altura da mão francesa na coluna (termina em Y = 345 mm)
parafuso_m8_y1 = 55;       // Acesso livre entre colunas (0..30 e 125..155)
parafuso_m8_y2 = 380;      // À frente da mão francesa (entre-eixos = 325 mm)

// --- PANTÓGRAFO DUPLO ---
braco_len = 360;           // Comprimento entre-centros dos furos
pino_y = 140;              // Centro da coluna dianteira da torre
pino_inf_z_rel = 950;      // Acima do tampo
pino_sup_z_rel = 1200;     // Acima do tampo (Hp = 250 mm)
elg_z_offset = -140;       // Deslocamento do eixo ELG abaixo do pino inferior frontal
quadro_drop = 540;         // Prolongamento do quadro "H" abaixo do pino inferior

// --- CINEMÁTICA (ANIMAR PARA TESTE DE COLISÃO) ---
// +75 = Modo PC (recolhido) | -45 = Modo TV (abaixado)
angulo_braco_manual = -45; // Variar entre -45 e +75 (ou usar_animacao = true)

// --- PISTÃO A GÁS (PORTA-MALAS 500 mm ABERTO / 300 mm FECHADO, 480-500 N) ---
pistao_base_z_rel = 820;   // 130 mm abaixo do pino inferior (dH = 380 mm)
pistao_base_y_off = 110;   // Orelha nervurada avançada +110 mm (Y = 250 mm)
pistao_furos = [90, 105];  // 2 furos (entre-centros 15 mm -> 4,5 mm parede sólida; padrão = 105 mm)
```

---

## 3. Especificação dos Subconjuntos

### 3.1. Mesa Inferior (Projeto Original Já Cortado — Não Alterar Dimensões)
* **Perfil:** Metalon `20 × 30 mm` (chapa 18 / 1,2 mm) com ponteiras/sapatas niveladoras de borracha nos 4 pés.
* **Dimensões externas:** `1150 (X) × 610 (Y) × 700 (Z) mm`.
* **Vão interno:** `1110 (X) × 590 (Y) mm`.
* **Reforços e itens do projeto original:**
  * 4 mãos francesas superiores nos cantos (plano `X-Z`).
  * 1 travessa central sob o tampo (`X = 0`, de `Y = 20` a `Y = 590`).
  * 2 travessas laterais inferiores a `Z = 300 mm` (plano `Y-Z`).
  * Prateleira inferior esquerda para o gabinete do PC (`275 mm` a partir da face externa do pé esquerdo, vão livre `855 mm`, profundidade `650 mm`, com mãos francesas e barra lateral de contenção `16 × 16 mm`).
* **Fixação obrigatória na parede (anti-tombamento dinâmico + travamento lateral):**
  * 2 cantoneiras de aço (`esp. 3 mm`) nos pés traseiros a `Z = 120 mm` (acima do rodapé) + **2 cantoneiras superiores a `Z = 655 mm`** (sob o tampo) + **2 cantoneiras no topo da torre (`Z_rel = 1200 mm`)**, todas com buchas `S10` e parafusos sextavados.

### 3.2. Torre Desmontável (Estrutura Enxuta)
* **Perfis:** Metalon `30 × 20 mm` (chapa 16 recomendada, 1,5 mm) + `20 × 20 mm` (reaproveitado das sobras já cortadas).
* **Dimensões:** `1150 (X) × 155 (Y) × 1250 (Z_rel) mm`.
* **4 Colunas Verticais (`30 × 20 mm`):** Orientadas com o lado de **`30 mm` na profundidade (`Y`)** e `20 mm` na largura (`X`). As colunas dianteiras recebem **buchas tubulares internas soldadas (`Ø12,7 × Ø10,3 mm (tubo redondo 1/2" × 1,2 mm, furo Ø13)`)** nos pivôs `M10`.
* **Travamentos mínimos (enxutos):**
  * **Laterais (`Y = 0` a `155`):** 2 diagonais simples em `20 × 20 mm` por lado (fechando os triângulos).
  * **Traseira (`Y = 0`):** 2 travessas horizontais em `30 × 20 mm` (vão `1110 mm`) + 2 mãos francesas curtas (`200 mm`) em `20 × 20 mm` nos cantos superiores + degrau de MDF a `Z_rel = 200 mm` para o monitor central 29".
* **Sapatas Avançadas na Base (2 unidades, `X = ±565`):**
  * Tubo `30 × 20 mm` correndo sobre o tampo de `Y = 0` até `Y = 400 mm`, com ponteiras frontais.
  * 1 mão francesa em `20 × 20 mm` por lado ligando `Y = 345 mm` na sapata até `Z_rel = 120 mm` na coluna dianteira (deixando espaço livre para o parafuso frontal).
  * **Fixação Torre ↔ Mesa (aço-aço):** 4 parafusos passantes `M8 × 100` classe `8.8` (2 por lado, em `Y = 55 mm` e `Y = 380 mm`, entre-eixos `325 mm`) atravessando **buchas espaçadoras metálicas internas (`Ø13 × Ø8,4 mm`)** contínuas por sapata (`30 mm`) + MDF (`15 mm`) + longarina (`30 mm`), com arruelas largas de funileiro e porcas parlock — evitando amassamento dos metalons e fluência do MDF ao longo do tempo.

### 3.3. Pantógrafo Duplo Lateral (Esquerdo e Direito)
* **Conceito:** Dois paralelogramos articulados montados na face interna das colunas dianteiras da torre (`Y = 140 mm`), unidos por uma **barra sincronizadora `20 × 20 mm`** no meio dos braços superiores.
* **Geometria dos pinos traseiros:**
  * Pino inferior: `Y = 140`, `Z_rel = 950`.
  * Pino superior: `Y = 140`, `Z_rel = 1200`.
  * Altura do paralelogramo: $H_p = 250\text{ mm}$.
* **4 Braços Paralelos (2 por lado):**
  * Comprimento entre-centros: $L_b = 360\text{ mm}$.
  * Material: Metalon `30 × 20 mm` em pé (chapa 16 / 1,5 mm recomendada) com **buchas tubulares internas soldadas (`Ø12,7 × Ø10,3 mm (tubo redondo 1/2" × 1,2 mm, furo Ø13)`)** em todas as pontas.
* **8 Articulações:** Parafusos `M10 × 70` classe `8.8` (corpo liso na região de giro) + **arruelas de nylon/tecnil (`Ø24 × Ø10,4 × 3 mm`)** entre peças rotativas + porcas parlock.
* **Pistões a Gás (1 par automotivo `500 mm` aberto / `300 mm` fechado):**
  * Especificação alvo: **500 mm aberto / 300 mm fechado** (curso `200 mm`), força nominal de **480 N a 500 N** por unidade (considerando fator de progressão real $K \approx 1{,}30$ na compressão).
  * Montagem correta: **cilindro em cima, haste cromada para baixo** (mantém o retentor lubrificado).
  * **Ancoragem inferior na torre (`Y = 250 mm`, `Z_rel = 820 mm`, `X = ±589,35 mm`):** clevis de duplo cisalhamento + mão francesa diagonal fabricados em **chapa laminada / barra chata `1 1/4" × 1/4"` (`31,75 × 6,35 mm`)**, com aba interna soldada rente à face externa da coluna (`X = ±575..±581,35 mm`), vão interno `16 mm` e pino `M10 8.8`.
  * **Ancoragem superior no braço superior (`X = ±589,35 mm`):** ponte superior deitada sobre o topo do braço + 2 nervuras de travamento + **clevis de duplo cisalhamento com 2 furos reais `Ø10,5 mm` a `90 mm` e `105 mm` (padrão)**, tudo em **barra chata `1 1/4" × 1/4"` (`31,75 × 6,35 mm`)** (`15 mm` entre centros → `4,5 mm` de parede de aço sólida entre furos) e pino `M10 8.8`.
  * **Comprimentos reais no furo padrão (`105 mm`):** **`488,5 mm` em $+75^\circ$** (`11,5 mm` de folga aberto) e **`307,8 mm` em $-45^\circ$** (`7,8 mm` de folga fechado), curso utilizado `180,7 mm`.
* **Batentes e Travas Mecânicas Obrigatórias:**
  * **Modo PC ($+75^\circ$):** 2 batentes cilíndricos de borracha tangentes ao braço superior em `+75°` + **2 pinos trava rápida `Ø10 mm`** em altura ergonômica no braço inferior (`Z = 1713 mm` do piso), passando por bucha soldada na face frontal da coluna `1,5 mm` abaixo do braço (impede queda mesmo se ambos os pistões falharem).
  * **Modo TV ($-45^\circ$):** 2 batentes cilíndricos de borracha tangentes à face inferior do braço inferior em `-45°`.

### 3.4. Quadro Frontal Móvel ("H" Rígido) + Suporte ELG E600
* **Função:** Conectar os dois paralelogramos na frente, obrigando ambos os lados a subirem e descerem nivelados.
* **Material:** 100% em metalon **`20 × 20 mm`** (montantes, travessas e 3 uniões verticais do ELG; buchas internas `Ø12,7 × Ø10,3 mm (tubo redondo 1/2" × 1,2 mm, furo Ø13)` nos pinos frontais).
* **Largura externa:** `1058 mm` (entre os braços internos e arruelas de tecnil).
* **Montantes verticais (`L = 865 mm`):** Unem os pinos frontais (`Hp = 250 mm`), descem **`540 mm`** abaixo do pino inferior (`quadro_drop`) e sobem **`75 mm`** acima do pino superior (`+50 mm` extras para que a travessa superior fique `55 mm` acima do eixo do parafuso `M10`, facilitando a fixação no braço superior).
* **Travessas intermediárias do ELG E600 (`2× 20 × 20 mm` + `3` uniões verticais `20 × 20 × 25 mm`):** Duas barras horizontais `20 × 20 mm` espaçadas **`45 mm` entre centros** (`elg_eixo_z ± 22,5 mm`), unidas por 3 pedaços verticais de `20 × 20 × 25 mm` (`X = 0` e `X = ±330 mm`, formando viga composta `~9,6×` mais rígida). Recebem a base do **suporte fixo ELG E600** (`700 × 113 × 29 mm`, hastes `430 mm`, VESA `100×100` a `600×400 mm`) com 4 parafusos passantes `M6` (`X = ±250 mm`, entre-eixos `500 mm`) + porcas parlock.
* **Travessa inferior:** Recebe os 2 apoios em "L" originais Samsung (com parafusos `M6` passantes e pads de borracha antivibração) e **2 alças laterais** (`Ø12 mm`, projeção `110 mm`, pega vertical `130 mm`).

---

## 4. Volumes de Envelope e Colisão (Modelar como Semitransparentes no SCAD)

1. **TV LG OLED C1 55":** `1230 (X) × 47 (Y) × 710 (Z) mm`, massa `18,9 kg`, eixo ELG a `340 mm` da base da TV, offset traseiro `~50 mm`.
2. **Soundbar Samsung 11.1.4:** `1230 (X) × 138 (Y) × 70 (Z) mm`, massa `7,7 kg`, `15 mm` abaixo da TV.
3. **Conjunto de 3 Monitores:**
   * Central LG 29" Ultrawide horizontal (`689 × 45 × 313 mm`, topo `Z_rel = 650 mm`).
   * 2 Laterais LG 24" verticais angulados a `25°` (`325 × 45 × 540 mm`, topo `Z_rel = 690 mm`).
   * Cenário 2 (padrão, à frente da torre): costas do central em `Y = 160 mm` → pontas dos laterais em `Y = 340 mm`.
4. **Área de Teclado e Mouse:** `720 × 230 × 50 mm` sobre o tampo (`Y = 350..580 mm`).

---

## 5. Resumo de Engenharia (Cargas, Momentos e Equilíbrio Real)

* **Massa total suspensa realista no quadro móvel:** ~`34,1 kg` (TV `18,9 kg` + Soundbar `7,7 kg` + quadro "H"/ELG/alças/ferragens `7,5 kg`) + `4,0 kg` dos braços/barra sincronizadora/pistões.
* **Momento estático máximo na torre (passagem por $0^\circ$, braços horizontais):** $M_{\text{est}} \approx 145{,}2\text{ N}\cdot\text{m}$ ($14{,}8\text{ kgf}\cdot\text{m}$); em Modo TV ($-45^\circ$): $107{,}9\text{ N}\cdot\text{m}$ ($11{,}0\text{ kgf}\cdot\text{m}$).
* **Equilíbrio na alça com 2 pistões `500 N` (`K = 1,30`, furo `105 mm`, base `+110 mm`):**
  * **Modo PC ($+75^\circ$):** **`+3,3 kgf`** (pressiona suavemente o batente superior, mantendo reserva positiva mesmo após perda de `15%` de gás com os anos; travado pelos 2 pinos `Ø10 mm`).
  * **Meio do curso ($+45^\circ$ a $-30^\circ$):** **`-2,2 kgf` a `0,0 kgf`** (movimento suave e leve com uma mão; atrito dos retentores e arruelas de tecnil segura na zona neutra).
  * **Modo TV ($-45^\circ$):** **`-1,8 kgf`** (repousa suavemente nos batentes inferiores de borracha sem jamais empurrar a TV para cima).
* **Esforço nos 4 parafusos `M8` da sapata (`Y = 55` e `Y = 380 mm`, entre-eixos `325 mm`):**
  * Em $0^\circ$ (pior caso estático): tração de `~2,9 kgf` por parafuso traseiro; compressão de `~28 kgf`/lado na ponta frontal. Em $-45^\circ$: tração traseira = `0 kgf`.
* **Estabilidade e Tombamento (eixo nos pés frontais em `Y = 610 mm`):**
  * **Repouso (sem parede):** CG suspenso fica no máximo em `Y = 553 mm` (em $0^\circ$) e `Y = 448 mm` (em $-45^\circ$). CG global da mesa fica em `Y = 254–357 mm` (margem estabilizadora `+23,8` a `+33,5 kgf·m`).
  * **Puxão dinâmico horizontal (`20 kgf` para frente na alça):** sem PC/monitores a mesa pode tender ao tombamento sem parede; com as **cantoneiras inferiores + superiores + topo da torre** na parede, o esforço fica mínimo e o balanço lateral é eliminado.

---

## 6. Checklist de Validação no OpenSCAD

Ao animar `angulo_braco` de `+75` até `-45` em `scad/main.scad` (telemetria automática no console):

1. **Colisão na descida (Soundbar/Braço × Monitores):** Folga mínima verificada no Cenário 2 = `+44 mm` em `Y` nas pontas dos monitores 24" e `+94 mm` em `Z` sob o braço inferior em `-45°`.
2. **Curso real do pistão:** Garantir folga mínima de `3 mm` em ambos os extremos (`488,5 mm` ≤ `500 mm` e `307,8 mm` ≥ `300 mm` no furo padrão `105 mm`).
3. **Folga dos batentes e pino trava:** Confirmar contato tangente nos batentes em `+75°` e `-45°` e engate livre (`+1,5 mm`) do pino trava no braço inferior em `+75°`.
4. **Acesso de montagem:** Parafusos `M8` da sapata (`Y = 55` e `380 mm`) livres para aperto com chave e buchas espaçadoras contínuas aço-aço.
5. **Passagem de cabos:** Guiar cabos HDMI e força da TV/Soundbar acompanhando um dos braços do pantógrafo com folga de curva junto aos pivôs `M10`.