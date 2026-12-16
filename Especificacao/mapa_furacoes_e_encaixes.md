# Mapa Completo de Furações, Alturas e Encaixes (Fabricação)

**Projeto:** Mesa de Computador em Metalon + Torre Desmontável + Pantógrafo Duplo para TV 55" + Soundbar  
**Modelos de validação no SketchUp:**
- `sketchup/mesa_tv_pc_pantografo.stl` — Montagem completa em Modo TV (`-45°`) com buchas `Ø12,7`, parafusos, pistões e clevis 2 furos funcional (`90 / 105 mm`).
- `sketchup/mesa_tv_pc_pecas_furadas.stl` — Somente estrutura metálica + MDF com **todos os furos abertos** e braços horizontais (`0°`), pronto para conferir e cotar cada furo diretamente com a trena no SketchUp.

> **Regra de ouro de fabricação:** Para os 8 pivôs do pantógrafo, **gabarite e fure as peças aos pares/conjuntos** (os 4 braços juntos; as 2 colunas dianteiras juntas; os 2 montantes do quadro "H" juntos) antes de soldar as buchas. Qualquer erro de `1–2 mm` no entre-centros (`360 mm` ou `250 mm`) faz o paralelogramo prender no movimento.

---

## 1. Resumo das Brocas e Buchas

| Aplicação | Diâmetro da Furação | Bucha / Encaixe | Parafuso | Qtd. Furos |
| :--- | :--- | :--- | :--- | :---: |
| 8 Pivôs do Pantógrafo (colunas, braços, quadro "H") | **`Ø13,0 mm`** | Tubo redondo `1/2" × 1,2 mm` (`Ø12,7 × Ø10,3 mm`) soldado internamente | `M10 × 70` classe 8.8 (corpo liso) + Parlock | 16 tubos (8 juntas) |
| Fixação Torre ↔ Mesa (sapatas + MDF + longarinas) | **`Ø13,2 mm`** | Bucha espaçadora contínua `Ø13 × Ø8,4 × 75 mm` (aço-aço) | `M8 × 100` classe 8.8 + arruela larga + Parlock | 4 passantes (12 faces) |
| Ancoragem dos Pistões (clevis inf. e sup. 2 furos em barra chata `1 1/4" × 1/4"`) | **`Ø10,5 mm`** | Duplo cisalhamento (2 abas `31,75 × 6,35 mm`, vão interno `16 mm`) | `M10` classe 8.8 + Parlock | 12 abas (6 pontos) |
| Guia do Pino Trava Rápida (orelha na coluna dianteira) | **`Ø16,2 mm`** | Bucha guia soldada `Ø16 × Ø10,4 × 20 mm` | Pino trava rápida `Ø10 mm` | 2 orelhas |
| Suporte ELG e Suportes "L" Samsung (quadro "H") | **`Ø6,5 mm`** | Furo passante direto no metalon (face frontal → traseira) | `M6 × 45` + arruela + Parlock | 6 passantes |

---

## 2. Mesa Inferior + Tampo MDF (Fixação Torre ↔ Mesa)

Peças já cortadas (`1150 × 610 × 700 mm`, tampo MDF `15 mm` → topo em `Z = 715 mm`):

* **Longarinas laterais (`20 × 30 mm`, `X = ±555..±575 mm`) e Tampo MDF (`15 mm`):**
  * **Furos verticais passantes:** `Ø13,2 mm` (eixo Z).
  * **Posição em X:** **`10 mm`** a partir das bordas externas esquerda e direita (`X = ±565 mm`, centro do tubo de `20 mm`).
  * **Furo traseiro (`Y1`):** **`55 mm`** a partir da face traseira da mesa (`Y = 0`), ou **`35 mm`** a partir da face interna da travessa traseira.
  * **Furo dianteiro (`Y2`):** **`380 mm`** a partir da face traseira da mesa (`230 mm` antes da borda frontal).
  * **Entre-eixos:** **`325 mm`**.
  * **Encaixe:** A bucha espaçadora `Ø13 × Ø8,4 × 75 mm` atravessa sem folga vertical `sapata (30) + MDF (15) + longarina (30)` — transfere aperto aço-aço sem esmagar o MDF.

---

## 3. Torre Desmontável (`1150 × 155 × 1250 mm` acima do tampo)

### 3.1. Sapatas Avançadas (`2× Metalon 30×20 mm` em pé, `L = 400 mm`)
* **2 furos verticais passantes `Ø13,2 mm`** por sapata, centrados na largura de `20 mm` (**`10 mm`** da lateral):
  * Furo traseiro: **`55 mm`** da ponta traseira (`Y = 0`).
  * Furo dianteiro: **`380 mm`** da ponta traseira (**`20 mm`** da ponta frontal; entre-eixos **`325 mm`**).
* **Mão francesa frontal (`20 × 20 mm`):** soldar da sapata em **`Y = 345 mm`** (deixa `35 mm` livres até o furo `Y = 380` p/ arruela larga e chave 13 mm) até **`Z_rel = 120 mm`** acima do tampo na coluna dianteira (`90 mm` acima do topo da sapata).

### 3.2. Colunas Dianteiras (`2× Metalon 30×20 mm`, `L = 1220 mm` acima da sapata)
Orientação: lado de **`30 mm` na profundidade (`Y = 125..155 mm`)**, lado de **`20 mm` na largura (`X = ±555..±575 mm`)**.

| Elemento | Furo / Medida | Distância da base da coluna (`Z_rel = 30`) | Altura acima do tampo (`Z_rel`) | Altura do piso (`Z`) | Profundidade (`Y`) |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Pivô Inferior (`M10`)** | **`Ø13,0 mm`** (eixo X) | **`920 mm`** (`300 mm` do topo) | `950 mm` | `1665 mm` | `140 mm` (`15 mm` da face frontal) |
| **Pivô Superior (`M10`)** | **`Ø13,0 mm`** (eixo X) | **`1170 mm`** (`50 mm` do topo) | `1200 mm` | `1915 mm` | `140 mm` (`15 mm` da face frontal) |
| **Entre-eixos dos pivôs (`Hp`)** | — | **`250,0 mm` exatos** | — | — | Mesma linha vertical (`Y = 140`) |
| **Orelha Trava Rápida (`Ø10`)** | **`Ø16,2 mm`** (eixo X) | **`967,6 mm`** | `997,6 mm` | `1712,6 mm` | `175 mm` (**`20 mm`** à frente da coluna) |
| **Clevis Inferior do Pistão (`M10`)** | **`Ø10,5 mm`** (eixo X) | **`790 mm`** (`130 mm` abaixo pivô inf.) | `820 mm` | `1535 mm` | `250 mm` (**`95 mm`** à frente da face frontal) |
| **Batente Inferior (`-45°`)** | Borracha `Ø20 × 12 mm` | Contato a **`870,5 mm`** | `900,5 mm` | `1615,5 mm` | `168,3 mm` (face interna da coluna) |
| **Batente Superior (`+75°`)** | Borracha `Ø20 × 12 mm` | Contato a **`1210,6 mm`** | `1240,6 mm` | `1955,6 mm` | `135,3 mm` (face interna da coluna) |

* **Apoio inferior do pistão em barra chata laminada `1 1/4" × 1/4"` (`31,75 × 6,35 mm`, por lado):**
  * **Peça 1 (braço/aba interna):** `L = 141 mm` (`Y = 125..266 mm`), soldada rente à face externa da coluna (`X = ±575,0..±581,35 mm`), furo `Ø10,5 mm` no centro da altura a **`16 mm`** da ponta frontal (`Y = 250 mm`, `Z_rel = 820 mm`).
  * **Peça 2 (aba externa da clevis):** `L = 56 mm` (`Y = 210..266 mm`), em `X = ±597,35..±603,70 mm` (vão interno exato **`16,0 mm`** → centro do pistão em **`X = ±589,35 mm`**), furo `Ø10,5 mm` a **`16 mm`** da ponta frontal.
  * **Peça 3 (fundo do "U"):** `L = 16 mm` (`Y = 210..216,35 mm`), fechando o vão interno atrás do olhal do pistão.
  * **Peça 4 (mão francesa diagonal):** `L ≈ 105 mm` (pontas chanfradas em ângulo), apoiando da face frontal da coluna (`Z_rel = 740 mm`, `50 mm` acima do monitor 24") até sob o braço interno (`Y ≈ 228 mm`).

---

## 4. Pantógrafo Duplo (Braços, Clevis 2 Furos e Sincronizador)

### 4.1. 4 Braços Paralelos (`4× Metalon 30×20 mm` em pé, `L_total = 404 mm`)
* **2 furos passantes `Ø13,0 mm`** (eixo X) por braço, centrados na face de `30 mm` (**`15 mm`** das bordas superior e inferior):
  * Furo traseiro: **`22 mm`** da ponta traseira.
  * Furo dianteiro: **`22 mm`** da ponta dianteira (**`382 mm`** da ponta traseira).
  * **Entre-centros:** **`360,0 mm` exatos**.
* **Buchas soldadas:** tubo redondo `1/2" × 1,2 mm` (`Ø12,7 × Ø10,3 mm`), cortado com `21,2 mm` de comprimento (fica `0,6 mm` saliente em cada face para acabamento da solda e encosto limpo na arruela de Tecnil).

### 4.2. Ancoragem Superior do Pistão em Barra Chata `1 1/4" × 1/4"` (`31,75 × 6,35 mm`, por lado)
* **Alinhamento lateral:** mesmo plano **`X = ±589,35 mm`** da clevis inferior (vão livre de **`23,0 mm`** entre a face externa do braço `±552` e a aba interna `±575`, permitindo colocar a cabeça do parafuso `M10` pelo lado interno e a porca parlock por fora).
* **Lista de cortes em barra chata `31,75 × 6,35 mm` (por braço superior):**
  * **Peça 1 (ponte superior deitada):** `L = 71,7 mm` (`X = 532..603,7 mm`), soldada deitada em cima do topo do braço superior (`Z_local = +15..+21,35 mm`), centrada em `u = 97,5 mm` (cobre de `81,6` a `113,4 mm` do pivô traseiro).
  * **Peças 2 e 3 (2 nervuras de travamento):** `L = 23 mm` cada, soldadas em pé entre a face externa do braço e a aba interna em `u = 71..77,35 mm` e `u = 117,65..124 mm` (deixando **`40,3 mm`** livres atrás dos 2 furos para chave `17 mm`).
  * **Peças 4 e 5 (2 abas paralelas da clevis):** `L = 53 mm` cada (`u = 71..124 mm`, encostadas sob a ponte superior em `Z_local = +15 mm`), vão interno **`16,0 mm`**, com **2 furos reais `Ø10,5 mm`** centrados na linha do eixo do braço (`15,0 mm` abaixo da borda superior da chapa / `16,75 mm` acima da borda inferior):
    * Furo 1 (mais leve — caso pistão venha acima de `500 N` ou uso sem Soundbar): **`90 mm`** do pivô traseiro (`19 mm` da ponta traseira da aba / `112 mm` da ponta do braço) — pistão `474,9 mm` (`+75°`) / `319,7 mm` (`-45°`).
    * Furo 2 (**Padrão 480–500 N**): **`105 mm`** do pivô traseiro (`19 mm` da ponta dianteira da aba / `127 mm` da ponta do braço) — pistão `488,5 mm` (`+75°`) / `307,8 mm` (`-45°`).
    * Parede sólida entre furos: **`4,5 mm`** em aço `6,35 mm`.

### 4.3. Barra Sincronizadora (`1× Metalon 20×20 mm`, `L = 1064 mm`)
* Soldada entre as faces internas dos 2 braços superiores exatamente no ponto médio: **`180 mm`** do centro do pivô traseiro (**`202 mm`** das pontas).

---

## 5. Quadro Frontal Móvel ("H" Rígido — `1058 × 865 mm`, montantes `+5 cm`)

### 5.1. 2 Montantes Verticais (`20 × 20 mm`, `L = 865 mm`)
Os montantes foram prolongados **`+50 mm`** acima do pivô superior para que a travessa superior fique acima da porca/arruela do parafuso `M10` do braço superior. Todas as medidas abaixo são tomadas a partir da **extremidade inferior do montante**:
* **Furo pivô inferior frontal (`M10`):** **`Ø13,0 mm`** (eixo X, centrado em `10 mm` da face) a **`540 mm`** da base (`325 mm` do topo).
* **Furo pivô superior frontal (`M10`):** **`Ø13,0 mm`** (eixo X, centrado em `10 mm` da face) a **`790 mm`** da base (**`75 mm`** do topo; entre-eixos **`Hp = 250,0 mm` exatos**).

### 5.2. Travessas Horizontais (vão livre interno `1018 mm` entre montantes — 100% em metalon `20 × 20 mm`)

| Travessa | Perfil | Altura do centro (a partir da base do quadro) | Furação (`Ø6,5 mm` eixo Y) | Posição dos furos em X |
| :--- | :--- | :---: | :---: | :--- |
| **Superior (elevada +5 cm)** | `20 × 20 mm` | **`855 mm`** (`845..865 mm`, rente ao topo — **`55 mm`** livre acima do eixo do pivô `M10`) | Sem furos | — |
| **ELG E600 Superior** | `20 × 20 mm` | **`422,5 mm`** (`412,5..432,5 mm` — `+22,5 mm` do eixo ELG) | **2 furos `Ø6,5 mm`** | **`X = ±250 mm`** (entre-eixos `500 mm`, `259 mm` da face interna do montante) |
| **ELG E600 Inferior** | `20 × 20 mm` | **`377,5 mm`** (`367,5..387,5 mm` — `45 mm` abaixo da superior) | **2 furos `Ø6,5 mm`** | **`X = ±250 mm`** (entre-eixos `500 mm`, `259 mm` da face interna do montante) |
| **3 Uniões Verticais ELG** | `20 × 20 mm` (`L = 25 mm`) | Preenchem o vão de `25 mm` entre as 2 barras ELG (`387,5..412,5 mm`) | Sem furos | Soldadas em **`X = 0`** (centro) e **`X = ±330 mm`** (`70 mm` para fora dos parafusos) |
| **Inferior (Soundbar)** | `20 × 20 mm` | **`10 mm`** (`0..20 mm`, rente à base) | **2 furos `Ø6,5 mm`** | **`X = ±350 mm`** (entre-eixos `700 mm`, `159 mm` da face interna do montante) |

> **Dica de bancada (ELG E600):** Antes de pontear a barra inferior do ELG, encoste a chapa real do **ELG E600 (`700 × 113 mm`)** sobre as duas barras `20×20` para confirmar se o entre-eixos real das duas fileiras de furos é exatamente `45 mm` (ajustando `1–2 mm` no vão das 3 travessinhas verticais se necessário) e use a própria chapa como gabarito de furação.

---

## 6. Empilhamento Lateral das 8 Articulações `M10` (Eixo `X`)

De fora para dentro (simétrico nos dois lados):

```text
[Coluna 20 mm: X=555..575] — [Tecnil 3 mm: 552..555] — [Braço 20 mm: 532..552] — [Tecnil 3 mm: 529..532] — [Quadro "H" 20 mm: 509..529]
```

* **Pivô traseiro (Coluna ↔ Braço):** `20 + 3 + 20 = 43 mm` → parafuso `M10 × 70` classe 8.8 + 2 arruelas aço + porca parlock.
* **Pivô frontal (Braço ↔ Quadro "H"):** `20 + 3 + 20 = 43 mm` → parafuso `M10 × 70` classe 8.8 + 2 arruelas aço + porca parlock.
* **Folga lateral total garantida:** `1110 mm` (vão interno da torre) = `2 × (3 + 20 + 3) + 1058 mm` (largura externa do quadro "H").
