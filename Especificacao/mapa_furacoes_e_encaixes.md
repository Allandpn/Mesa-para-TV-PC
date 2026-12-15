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
| Ancoragem dos Pistões (clevis inferior e superior 2 furos) | **`Ø10,5 mm`** | Duplo cisalhamento (2 abas chapa `4 mm`, vão interno `16 mm`) | `M10` classe 8.8 + Parlock | 12 abas (6 pontos) |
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
| **Chapa Reforço Pistão (`4 mm`)** | `30 × 105 mm` (face ext.) | `710 mm` até `815 mm` | `740..845 mm` | `1455..1560 mm` | `125..155 mm` (alinhada à coluna) |
| **Batente Inferior (`-45°`)** | Borracha `Ø20 × 12 mm` | Contato a **`870,5 mm`** | `900,5 mm` | `1615,5 mm` | `168,3 mm` (face interna da coluna) |
| **Batente Superior (`+75°`)** | Borracha `Ø20 × 12 mm` | Contato a **`1210,6 mm`** | `1240,6 mm` | `1955,6 mm` | `135,3 mm` (face interna da coluna) |

* **Afastamento lateral (`X`) da clevis inferior do pistão:** centro do olhal do pistão em **`X = ±597 mm`** (**`22 mm`** para fora da face externa da coluna; abas de `4 mm` em `±585..±589` e `±605..±609`, vão interno `16 mm`).

---

## 4. Pantógrafo Duplo (Braços, Clevis 2 Furos e Sincronizador)

### 4.1. 4 Braços Paralelos (`4× Metalon 30×20 mm` em pé, `L_total = 404 mm`)
* **2 furos passantes `Ø13,0 mm`** (eixo X) por braço, centrados na face de `30 mm` (**`15 mm`** das bordas superior e inferior):
  * Furo traseiro: **`22 mm`** da ponta traseira.
  * Furo dianteiro: **`22 mm`** da ponta dianteira (**`382 mm`** da ponta traseira).
  * **Entre-centros:** **`360,0 mm` exatos**.
* **Buchas soldadas:** tubo redondo `1/2" × 1,2 mm` (`Ø12,7 × Ø10,3 mm`), cortado com `21,2 mm` de comprimento (fica `0,6 mm` saliente em cada face para acabamento da solda e encosto limpo na arruela de Tecnil).

### 4.2. Ancoragem Superior do Pistão — Clevis 2 Furos Funcional (nos 2 Braços Superiores)
* **Correção importante de fabricação:** Furos `Ø10,5 mm` espaçados `10 mm` (`95/105/115`) se sobrepunham (`0,5 mm` sem parede entre eles). O espaçamento foi ajustado para **`15,0 mm` entre centros (`90` e `105 mm`)**, garantindo **`4,5 mm` de parede de aço sólida** entre os furos e folga segura de fim de curso em ambos!
* **Chapa saddle lateral (`4 mm`, `49 × 42 mm`):** soldada na face externa do braço superior de **`73 mm` até `122 mm`** a partir do centro do pivô traseiro (ou `95..144 mm` da ponta traseira do braço).
* **2 Abas paralelas da clevis (`4 mm`, vão interno `16 mm`, centradas em `X = ±597 mm` = `45 mm` para fora da face externa do braço):**
  * **2 furos reais `Ø10,5 mm`** ao longo da linha de centro do braço, medidos a partir do **centro do pivô traseiro**:
    * Furo 1 (mais leve — caso o pistão venha acima de `500 N` ou para uso sem Soundbar): **`90 mm`** (`112 mm` da ponta traseira) — pistão `474,9 mm` (`+75°`) / `319,7 mm` (`-45°`).
    * Furo 2 (**Padrão 480–500 N**): **`105 mm`** (`127 mm` da ponta traseira) — pistão `488,5 mm` (`+75°`) / `307,8 mm` (`-45°`).
  * **Viga ponte superior:** posicionada **`+13 mm` acima** do centro dos furos (deixando a parte traseira da aba interna livre para encaixar porca parlock e chave `17 mm` em qualquer um dos 2 furos).

### 4.3. Barra Sincronizadora (`1× Metalon 20×20 mm`, `L = 1064 mm`)
* Soldada entre as faces internas dos 2 braços superiores exatamente no ponto médio: **`180 mm`** do centro do pivô traseiro (**`202 mm`** das pontas).

---

## 5. Quadro Frontal Móvel ("H" Rígido — `1058 × 815 mm`)

### 5.1. 2 Montantes Verticais (`20 × 20 mm`, `L = 815 mm`)
Todas as medidas tomadas a partir da **extremidade inferior do montante**:
* **Furo pivô inferior frontal (`M10`):** **`Ø13,0 mm`** (eixo X, centrado em `10 mm` da face) a **`540 mm`** da base (`275 mm` do topo).
* **Furo pivô superior frontal (`M10`):** **`Ø13,0 mm`** (eixo X, centrado em `10 mm` da face) a **`790 mm`** da base (`25 mm` do topo; entre-eixos **`Hp = 250,0 mm` exatos**).

### 5.2. Travessas Horizontais (vão livre interno `1018 mm` entre montantes)

| Travessa | Perfil | Altura do centro (a partir da base do quadro) | Furação (`Ø6,5 mm` eixo Y) | Posição dos furos em X |
| :--- | :--- | :---: | :---: | :--- |
| **Superior** | `20 × 20 mm` | **`790 mm`** (`780..800 mm`) | Sem furos | — |
| **ELG Principal** | `30 × 20 mm` em pé | **`400 mm`** (`385..415 mm`) | **2 furos `Ø6,5 mm`** | **`X = ±180 mm`** (entre-eixos `360 mm`, `329 mm` da face interna do montante) |
| **ELG Secundária** | `20 × 20 mm` | **`345 mm`** (`335..355 mm`, `55 mm` abaixo da principal) | **2 furos `Ø6,5 mm`** | **`X = ±180 mm`** (entre-eixos `360 mm`, `329 mm` da face interna do montante) |
| **Inferior (Soundbar)** | `20 × 20 mm` | **`10 mm`** (`0..20 mm`, rente à base) | **2 furos `Ø6,5 mm`** | **`X = ±350 mm`** (entre-eixos `700 mm`, `159 mm` da face interna do montante) |

---

## 6. Empilhamento Lateral das 8 Articulações `M10` (Eixo `X`)

De fora para dentro (simétrico nos dois lados):

```text
[Coluna 20 mm: X=555..575] — [Tecnil 3 mm: 552..555] — [Braço 20 mm: 532..552] — [Tecnil 3 mm: 529..532] — [Quadro "H" 20 mm: 509..529]
```

* **Pivô traseiro (Coluna ↔ Braço):** `20 + 3 + 20 = 43 mm` → parafuso `M10 × 70` classe 8.8 + 2 arruelas aço + porca parlock.
* **Pivô frontal (Braço ↔ Quadro "H"):** `20 + 3 + 20 = 43 mm` → parafuso `M10 × 70` classe 8.8 + 2 arruelas aço + porca parlock.
* **Folga lateral total garantida:** `1110 mm` (vão interno da torre) = `2 × (3 + 20 + 3) + 1058 mm` (largura externa do quadro "H").
