// ============================================================================
// SAPATA DISTRIBUIDORA DE CARGA EM PETG PARA PISO LAMINADO
// Projeto: Mesa PC + Torre + Pantógrafo TV 55" (Pés em Metalon 20x30 mm)
// Uso: Base de apoio para o pé/ponteira plástica interna já instalada no tubo.
//
// Como usar no OpenSCAD:
//   1. Ajuste os parâmetros no Customizer (Janela -> Customizer).
//   2. Confira a telemetria de área e pressão no console.
//   3. Exporte em STL (F6 -> Arquivo -> Exportar -> STL).
//      - modo_layout = "simetrica"   -> 1 STL, imprimir 4x.
//      - modo_layout = "canto_rente" -> exportar lado_canto = 1 (imprimir 2x:
//        Tras-Esq + Diant-Dir) e lado_canto = -1 (imprimir 2x: Tras-Dir + Diant-Esq).
// ============================================================================

/* [Layout e Tipo de Encaixe] */
// "simetrica" = 1 STL igual p/ os 4 pés | "canto_rente" = rente à parede e laterais
modo_layout = "canto_rente"; // [canto_rente:Rente aos cantos (2 STLs espelhados), simetrica:Simétrica (1 STL igual p/ 4 pés)]
// Apenas p/ modo_layout = "canto_rente": 1 = Tras-Esq / Diant-Dir | -1 = Tras-Dir / Diant-Esq
lado_canto = 1; // [1:Par A (Tras-Esq + Diant-Dir), -1:Par B (Tras-Dir + Diant-Esq)]
// Formato da ponteira/pé plástico que já está no metalon
tipo_pe = "retangular"; // [retangular:Ponteira interna 20x30 mm, circular:Pé nivelador redondo]

/* [Dimensões do Pé Plástico Existente (mm)] */
// Largura da ponteira em X (metalon 20x30 = 20 mm)
pe_x = 20.0; // [15:0.5:40]
// Profundidade da ponteira em Y (metalon 20x30 = 30 mm)
pe_y = 30.0; // [15:0.5:50]
// Raio dos cantos da ponteira retangular
pe_raio = 2.0; // [0.5:0.5:6]
// Diâmetro da base do pé (usado apenas se tipo_pe = "circular")
pe_diam = 30.0; // [18:1:50]
// Folga lateral por lado (0.8 mm compensa tolerância da ponteira + contração do PETG)
folga_encaixe = 0.8; // [0.3:0.1:2.0]
// Profundidade do berço de contenção (abraça a ponteira + base do metalon)
berco_prof = 10.0; // [6:1:20]
// Chanfro de entrada na boca do berço (facilita encaixar o pé)
chanfro_boca = 1.5; // [0:0.5:3]

/* [Base Distribuidora de Peso (mm)] */
// Largura total da sapata no piso (X)
base_x = 76; // [50:2:110]
// Profundidade total da sapata no piso (Y)
base_y = 86; // [50:2:120]
// Raio externo dos cantos da base (evita quinas vivas e empenamento na mesa)
base_raio = 8; // [3:1:16]
// Espessura estrutural sólida sob o pé (mín. 8 mm em PETG p/ não fletir nas bordas)
esp_fundo = 8.0; // [6:0.5:15]
// Parede mínima do colar ao redor do berço (e saliência nos lados rentes)
parede_colar = 6.0; // [4:0.5:12]
// Altura da saia vertical inferior antes do chanfro piramidal
base_saia_h = 4.0; // [2.5:0.5:8]
// Rebaixo inferior p/ EVA/feltro (0 = fundo plano sem suporte p/ colar EVA direto)
rebaixo_pad_prof = 0.0; // [0:0.5:2.5]
// Largura da borda perimetral do rebaixo (se rebaixo_pad_prof > 0)
rebaixo_pad_borda = 4.5; // [3:0.5:8]
// Chanfro inferior anti-pé-de-elefante (acabamento limpo na 1a camada)
chanfro_base = 0.6; // [0:0.2:1.5]

/* [Cálculo de Carga (Telemetria no Console)] */
// Carga estimada no pé mais carregado (kgf) — lado do PC + Torre/TV ≈ 50–60 kgf
carga_max_pe_kgf = 60; // [20:5:100]

$fn = 48;

// ============================================================================
// CÁLCULOS DERIVADOS
// ============================================================================
cav_x = (tipo_pe == "retangular") ? (pe_x + 2 * folga_encaixe) : (pe_diam + 2 * folga_encaixe);
cav_y = (tipo_pe == "retangular") ? (pe_y + 2 * folga_encaixe) : (pe_diam + 2 * folga_encaixe);
cav_r = (tipo_pe == "retangular") ? min(pe_raio + folga_encaixe, min(cav_x, cav_y) / 2 - 0.1) : (cav_x / 2);

colar_x = cav_x + 2 * parede_colar;
colar_y = cav_y + 2 * parede_colar;
colar_r = min(cav_r + parede_colar * 0.65, min(colar_x, colar_y) / 2 - 0.1);

// Garante que a base seja sempre maior ou igual ao colar superior
eff_base_x = max(base_x, colar_x + 2);
eff_base_y = max(base_y, colar_y + 2);
eff_base_r = min(base_raio, min(eff_base_x, eff_base_y) / 2 - 0.1);

altura_total = rebaixo_pad_prof + esp_fundo + berco_prof;
z_fundo_berco = rebaixo_pad_prof + esp_fundo;

// Deslocamento do berço em relação ao centro da base (0,0)
// Em "canto_rente": o berço fica deslocado para o canto externo (-X*lado_canto, -Y),
// mantendo apenas parede_colar no lado da parede e da lateral externa.
off_x_max = (eff_base_x - colar_x) / 2;
off_y_max = (eff_base_y - colar_y) / 2;
berco_off_x = (modo_layout == "canto_rente") ? (-lado_canto * off_x_max) : 0;
berco_off_y = (modo_layout == "canto_rente") ? (-off_y_max) : 0;

// ============================================================================
// MÓDULOS AUXILIARES 2D/3D
// ============================================================================
module retangulo_arredondado(w, h, r) {
    rc = max(0.2, min(r, min(w, h) / 2 - 0.05));
    offset(r = rc)
        offset(delta = -rc)
            square([w, h], center = true);
}

module perfil_cavidade(extra = 0) {
    if (tipo_pe == "retangular") {
        retangulo_arredondado(cav_x + 2 * extra, cav_y + 2 * extra, cav_r + extra);
    } else {
        circle(d = cav_x + 2 * extra);
    }
}

// ============================================================================
// CORPO PRINCIPAL DA SAPATA
// ============================================================================
module sapata_piso_petg() {
    difference() {
        // 1. Corpo externo maciço (saia inferior + tronco piramidal sem overhangs)
        union() {
            // Saia inferior com chanfro anti-pé-de-elefante
            hull() {
                linear_extrude(height = 0.01)
                    offset(delta = -chanfro_base)
                        retangulo_arredondado(eff_base_x, eff_base_y, eff_base_r);
                translate([0, 0, max(chanfro_base, 0.2)])
                    linear_extrude(height = 0.01)
                        retangulo_arredondado(eff_base_x, eff_base_y, eff_base_r);
            }
            translate([0, 0, max(chanfro_base, 0.2)])
                linear_extrude(height = max(0.1, base_saia_h - max(chanfro_base, 0.2)))
                    retangulo_arredondado(eff_base_x, eff_base_y, eff_base_r);

            // Tronco piramidal transferindo carga em compressão até o perímetro da base
            hull() {
                translate([0, 0, base_saia_h - 0.01])
                    linear_extrude(height = 0.01)
                        retangulo_arredondado(eff_base_x, eff_base_y, eff_base_r);
                translate([berco_off_x, berco_off_y, altura_total - 0.01])
                    linear_extrude(height = 0.01)
                        retangulo_arredondado(colar_x, colar_y, colar_r);
            }
        }

        // 2. Cavidade (berço) para encaixar o pé/ponteira plástica
        translate([berco_off_x, berco_off_y, z_fundo_berco])
            linear_extrude(height = berco_prof + 1)
                perfil_cavidade(0);

        // 3. Chanfro de entrada na boca do berço
        if (chanfro_boca > 0) {
            translate([berco_off_x, berco_off_y, altura_total - chanfro_boca])
                hull() {
                    linear_extrude(height = 0.01)
                        perfil_cavidade(0);
                    translate([0, 0, chanfro_boca + 0.2])
                        linear_extrude(height = 0.01)
                            perfil_cavidade(chanfro_boca + 0.2);
                }
        }

        // 4. Rebaixo opcional na face inferior para EVA / borracha / feltro
        if (rebaixo_pad_prof > 0.05) {
            pad_w = eff_base_x - 2 * rebaixo_pad_borda;
            pad_h = eff_base_y - 2 * rebaixo_pad_borda;
            pad_r = max(2, eff_base_r - rebaixo_pad_borda);
            translate([0, 0, -0.1])
                linear_extrude(height = rebaixo_pad_prof + 0.1)
                    retangulo_arredondado(pad_w, pad_h, pad_r);
        }
    }
}

sapata_piso_petg();

// ============================================================================
// TELEMETRIA DE ENGENHARIA (CONSOLE DO OPENSCAD)
// ============================================================================
area_pe_cm2     = (tipo_pe == "retangular")
    ? ((pe_x * pe_y - (4 - PI) * pe_raio * pe_raio) / 100)
    : ((PI * (pe_diam / 2) * (pe_diam / 2)) / 100);
area_base_cm2   = (eff_base_x * eff_base_y - (4 - PI) * eff_base_r * eff_base_r) / 100;
ganho_area      = area_base_cm2 / area_pe_cm2;
pressao_antes   = carga_max_pe_kgf / area_pe_cm2;
pressao_depois  = carga_max_pe_kgf / area_base_cm2;

echo("============================================================");
echo(str("SAPATA PETG | Layout: ", modo_layout, (modo_layout == "canto_rente" ? str(" (lado=", lado_canto, ")") : ""), " | Pe: ", tipo_pe));
echo(str("BASE NO PISO: ", eff_base_x, " x ", eff_base_y, " mm (R", eff_base_r, ") | Altura total = ", altura_total, " mm | Elevacao da mesa = +", z_fundo_berco, " mm"));
echo(str("BERCO INTERNO: ", cav_x, " x ", cav_y, " mm | Profundidade = ", berco_prof, " mm | Parede minima = ", parede_colar, " mm"));
echo(str("AREA DE CONTATO: Antes = ", round(area_pe_cm2 * 10) / 10, " cm2 -> Depois = ", round(area_base_cm2 * 10) / 10, " cm2 (", round(ganho_area * 10) / 10, "x maior)"));
echo(str("PRESSAO NO LAMINADO (", carga_max_pe_kgf, " kgf/pe): Antes = ", round(pressao_antes * 100) / 100, " kgf/cm2 -> Depois = ", round(pressao_depois * 100) / 100, " kgf/cm2"));
echo(str("PAD DE EVA/BORRACHA/FELTRO (recorte): ", eff_base_x - 6, " x ", eff_base_y - 6, " mm (espessura 2 a 3 mm)"));
echo("============================================================");
