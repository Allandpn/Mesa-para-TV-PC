# Lista de Corte, Gabarito de Furação e Lista de Materiais
**Projeto:** Mesa PC + Torre Desmontável + Suporte Pantográfico Duplo (TV 55" OLED + Soundbar Samsung)  
**Configuração Aprovada (OpenSCAD):** `braco_len = 360 mm` | `pino_inf_z_rel = 950 mm` (`torre_alt = 1250 mm`) | `elg_z_offset = -140 mm` | Curso `+75°` a `-45°` | Pistões externos `390–400 N` (`500 / 295 mm`) | Padrão **`M8` (estrutural/pivôs)** + **`M6` porca rebite (acessórios)**.

---

## 1. Resumo da Revisão Geométrica (Ajustes Aplicados nos `.scad`)

Antes de gerar a lista abaixo, todos os módulos em `scad/` foram auditados e 4 ajustes foram aplicados:
1. **Degrau de `20 cm` do monitor central (`torre.scad`):** adicionados **2 pés verticais `20 × 20 mm` (`155 mm`)** ligando a travessa traseira inferior ao tampo, dando ancoragem real para as 2 mãos francesas do degrau.
2. **Travessa inferior do Quadro "H" (`main.scad` / `pantografo.scad`):** reposicionada para ficar alinhada à furação superior dos suportes em "L" originais da Soundbar (`sb_base_z + 25..45 mm`), escondendo o fundo do quadro atrás da Soundbar.
3. **Padronização para `M8` (`pantografo.scad` / `params.scad`):** todos os 8 pivôs do pantógrafo e pinos dos pistões foram atualizados para **`M8` classe `8.8`** (fator de segurança > 16× e maior parede útil no metalon `30 × 20`).
4. **Pistões externos + alças laterais:** confirmada folga de `+6 mm` do toco superior em `+75°` frente à coluna dianteira (`Y = 171 mm` vs `155 mm`), e alças laterais proeminentes em `X = ±639 mm` (`+24 mm` além da Soundbar).

---

## 2. Lista de Corte — Perfis Metálicos (Torre + Pantógrafo + Quadro "H")

> **Nota:** A **mesa inferior** (`20 × 30 mm`, `1150 × 610 × 700 mm`) já está cortada conforme o SketchUp e **não** entra nas somas abaixo (apenas as 2 cantoneiras de parede entram na seção 3).

### 2.1. Metalon `30 × 20 mm` *(Recomendado Chapa 16 / 1,5 mm — ou Chapa 18 com reforço nos furos)*

| Item | Peça | Qtd | Comprimento (mm) | Subtotal (mm) | Observação de Montagem |
| :---: | :--- | :---: | :---: | :---: | :--- |
| A1 | Colunas verticais da torre (2 tras. + 2 diant.) | 4 | `1220` | `4880` | Montar sobre a sapata (`30 mm` em `Y`, `20 mm` em `X`) |
| A2 | Sapatas avançadas da base da torre | 2 | `400` | `800` | Em pé (`30 mm` em `Z`, `20 mm` em `X`) |
| A3 | Fechamentos superiores laterais da torre | 2 | `95` | `190` | Entre colunas tras. e diant. no topo (`155 - 60`) |
| A4 | Travessas traseiras horizontais da torre | 2 | `1110` | `2220` | Em pé (`30 mm` em `Z`), vão interno entre colunas |
| A5 | Braços paralelos do pantógrafo | 4 | `404` | `1616` | Em pé (`30 mm` altura); `360 mm` entre-centros + `22 mm`/ponta |
| A6 | Travessa principal do Quadro "H" (suporte ELG) | 1 | `1018` | `1018` | Em pé (`30 mm` em `Z`), vão interno do quadro `1058 mm` |
| A7 | Orelhas externas da base dos pistões | 2 | `110` | `220` | Soldadas na face externa das colunas dianteiras (`+80 mm` em `Y`) |
| | **TOTAL `30 × 20 mm`** | **17** | | **`10.944 mm` (`10,94 m`)** | **Comprar: 2 barras de `6 m`** *(sobra `~1,05 m`)* |

### 2.2. Metalon `20 × 20 mm` *(Chapa 18 / 1,2 mm — descontar sobras já existentes)*

| Item | Peça | Qtd | Comprimento (mm) | Subtotal (mm) | Observação de Montagem |
| :---: | :--- | :---: | :---: | :---: | :--- |
| B1 | Montantes verticais do Quadro "H" | 2 | `815` | `1630` | Vão do pino sup. (`+25 mm`) até travessa da Soundbar |
| B2 | Travessas do Quadro "H" (sup., reforço ELG, inf. Soundbar) | 3 | `1018` | `3054` | Vão interno entre os 2 montantes (`1058 - 40`) |
| B3 | Diagonais laterais inferiores da torre | 2 | `550` | `1100` | Corte em ângulo fechando triângulo entre colunas |
| B4 | Diagonais laterais superiores da torre | 2 | `570` | `1140` | Corte em ângulo fechando triângulo superior |
| B5 | Mãos francesas superiores traseiras da torre | 2 | `290` | `580` | Corte 45° nos cantos superiores (`200 × 200 mm`) |
| B6 | Mãos francesas das sapatas da torre | 2 | `260` | `520` | Liga ponta da sapata (`Y = 385`) à coluna (`Z_rel = 120`) |
| B7 | Degrau `20 cm`: pés verticais traseiros | 2 | `155` | `310` | Em `X = ±90 mm`, `Y = 0..20`, do tampo até travessa inf. |
| B8 | Degrau `20 cm`: apoios horizontais sob MDF | 2 | `140` | `280` | Em `X = ±90 mm`, `Y = 20..160` |
| B9 | Degrau `20 cm`: mãos francesas inclinadas | 2 | `195` | `390` | Corte 45° ligando pé B7 ao apoio B8 |
| B10 | Tocos externos no braço superior (pivô pistão) | 2 | `45` | `90` | Soldados a `120 mm` do pivô traseiro, apontando para fora |
| B11 | Barra sincronizadora desmontável entre braços sup. | 1 | `1058` | `1058` | Descontados `2×3 mm` das chapinhas de flange nas pontas |
| | **TOTAL `20 × 20 mm`** | **22** | | **`10.152 mm` (`10,15 m`)** | **Comprar: 2 barras de `6 m`** *(sobra `~1,85 m`, descontar sobras)* |

---

## 3. Outros Metais e MDF

| Material | Dimensão / Especificação | Qtd | Aplicação |
| :--- | :--- | :---: | :--- |
| **Tubo redondo aço (buchas `M8`)** | `Ø1/2"` (`12,7 mm`), parede `2 mm` (furo interno `~8,7 mm`) | `1 m` *(cortar 12 buchas de `20 mm`)* | Soldar internamente nos **8 furos dos braços** + **4 furos das colunas** (evita amassar metalon ao apertar parlock!) |
| **Ferro redondo / tubo `Ø12 mm`** | `Ø12 mm` (`1/2"`), ~`350 mm` por alça | `1 m` | 2 alças laterais do Quadro "H" (`110 mm` proj. × `130 mm` pega) |
| **Cantoneira de aço `3 mm`** | Abas `35 × 35 mm`, comprimento `50 mm` | 2 pçs | Soldar nos pés traseiros da mesa (`Z = 120 mm`, parede) |
| **Chapa de aço `3 mm` (flanges)** | `60 × 25 × 3 mm` (2 furos `Ø6,5 mm` a `40 mm`) | 2 pçs | Soldar nas pontas da barra sincronizadora B11 (fixação desmontável nos braços) |
| **MDF `15 mm` (degrau central)** | `240 × 160 × 15 mm` | 1 pç | Degrau elevado `20 cm` para o braço do monitor 29" |

---

## 4. Lista de Compras — Pistões, Parafusos e Acessórios

### 4.1. Pistões a Gás (Sistema de Flutuação `+75°` a `-45°`)
* **2× Pistões a gás de porta-malas automotivo:**
  * **Comprimento aberto:** **`500 mm`** (entre-centros dos olhais/pivôs)
  * **Comprimento fechado:** **`290` a `295 mm`** (curso útil `≥ 205 mm`)
  * **Força nominal:** **`390 N` a `400 N`** (~39 a 40 kgf por unidade)
  * **4× Pinos esféricos (ball-studs) `M8`** compatíveis com os terminais dos pistões (muitos kits já acompanham).

### 4.2. Parafusos Estruturais `M8` (Classe `8.8` — Aço Carbono / Zincado)
* **8× Parafusos `M8 × 60 mm` (classe 8.8)** — 8 pivôs do pantógrafo *(atravessam `20 + 3 + 20 = 43 mm` + arruelas + parlock)*
* **4× Parafusos `M8 × 100 mm` (classe 8.8)** — fixação Torre ↔ Mesa *(atravessam sapata `30` + MDF `15` + longarina `30` = `75 mm`)*
* **2× Pinos / parafusos `M8 × 60 mm` (ou ferrolhos)** — trava mecânica de segurança no Modo PC (`+75°`)
* **16× Porcas parlock `M8`** *(12 estruturais + 4 para os pinos esféricos dos pistões)*
* **16× Arruelas lisas `M8` de aço** + **8× Arruelas largas (funileiro) `M8`** *(para as 4 fixações da sapata)*
* **16× Arruelas de nylon / tecnil `Ø8 × 24 × 3 mm`** *(2 por pivô — entre coluna/braço e braço/quadro, gerando atrito suave sem riscar pintura)*

### 4.3. Fixações Estáticas com **Porca Rebite `M6`** (Usando seu alicate + buchas insert)
* **20× Porcas rebite `M6`** (aço zincado, aba plana ou recartilhada):
  * `6×` para o suporte ELG na travessa principal `30 × 20` do Quadro "H"
  * `4×` para os 2 suportes em "L" Samsung na travessa inferior `20 × 20`
  * `4×` para a **barra sincronizadora desmontável** (2 por braço superior, espaçadas `40 mm`)
  * `4×` para os 4 batentes de borracha (`+75°` e `-45°`) nas colunas
  * `2×` (ou mais) para abraçadeiras de passagem de cabos no braço inferior e torre
* **20× Parafusos `M6 × 20 mm`** (cabeça sextavada ou allen) + **20× arruelas `M6`**

### 4.4. Batentes, Parede e Acabamento
* **4× Coxins / batentes cilíndricos de borracha `Ø20–25 mm` com rosca `M6`** *(2 superiores em `+75°` + 2 inferiores em `-45°`)*
* **2× Buchas `S8` ou `S10` + parafusos sextavados `Ø6 × 50 mm`** *(fixação das 2 cantoneiras baixas na parede contra tombamento)*
* **Conduíte corrugado ou malha náutica (`~1,5 m`) + abraçadeiras plásticas** *(para guiar cabos HDMI/energia ao longo de um braço inferior)*
* **Ponteiras plásticas:** `4×` para `30 × 20 mm` + `6×` para `20 × 20 mm` (acabamento das pontas abertas).

---

## 5. Gabarito de Furação (Furar ANTES da Soldagem!)

> **Dica de ouro:** Faça todos os furos `Ø8 mm` dos 4 braços e das 2 colunas dianteiras **com as peças presas juntas em par (grampo sargento)** na furadeira de bancada — isso garante paralelismo perfeito para a TV subir e descer nivelada sem enjambrar!

1. **4 Braços do Pantógrafo (`30 × 20`, comprimento `404 mm`):**
   * Furo traseiro (`Ø12,7 mm` p/ soldar bucha `M8`): a **`22 mm`** da ponta, centralizado na altura (`15 mm`).
   * Furo frontal (`Ø12,7 mm` p/ soldar bucha `M8`): a **`382 mm`** da ponta (**`360 mm` exatos entre-centros**).
   * **Somente nos 2 braços superiores:**
     * Marcar o centro do toco externo `20 × 20` (B10) a **`120 mm`** do furo traseiro.
     * Cravar **2 porcas rebite `M6`** na face interna em **`160 mm`** e **`200 mm`** do furo traseiro (`40 mm` entre-centros) para aparafusar as flanges da barra sincronizadora desmontável B11.
2. **2 Colunas Dianteiras (`30 × 20`, comprimento `1220 mm` sobre a sapata de `30 mm`):**
   * Furos `Ø12,7 mm` (p/ bucha `M8`) centralizados na face lateral (`15 mm` em `Y`):
     * **Pino inferior:** a **`920 mm`** da base da coluna (`Z_rel = 950 mm` somando a sapata de `30 mm`).
     * **Pino superior:** a **`1170 mm`** da base da coluna (`250 mm` acima do inferior, `Z_rel = 1200 mm`).
   * **Furo da trava de segurança (`+75°`, `Ø8,5 mm`):** a **`1215 mm`** da base da coluna (`45 mm` acima do pino superior).
   * **Posição da orelha externa do pistão (A7):** centro a **`790 mm`** da base da coluna (`Z_rel = 820 mm`), com **3 furos `Ø8 mm`** na orelha em **`+60`, `+80` (padrão) e `+100 mm`** à frente do eixo da coluna (`Y = 200, 220, 240 mm`) para ajuste fino do equilíbrio!
3. **2 Sapatas Avançadas (`30 × 20`, comprimento `400 mm`):**
   * Furos verticais passantes `Ø8,5 mm` (atravessando a face de `20 mm` de cima a baixo) em **`Y = 20 mm`** e **`Y = 385 mm`** (`365 mm` entre-eixos).
4. **2 Montantes do Quadro "H" (`20 × 20`, comprimento `815 mm`):**
   * Furo superior (`Ø8,5 mm`): a **`25 mm`** do topo.
   * Furo inferior (`Ø8,5 mm`): a **`275 mm`** do topo (`250 mm` exatos entre-centros, igual às colunas!).
