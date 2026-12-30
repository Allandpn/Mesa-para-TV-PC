// ============================================================================
// FIXAÇÃO EM PETG + BARRA ROSCADA M8 PARA CONTRAPESO (CESTO COM ARGAMASSA)
// Projeto: Mesa PC + Torre + Pantógrafo TV 55"
//
// Conceito estrutural:
//   - 2 cestos plásticos cheios de argamassa (~20-23 kg cada, ~40-45 kg total),
//     um em cada canto traseiro da mesa, APOIADOS NO PISO (com feltro colado no
//     fundo) e ANCORADOS SEM FOLGA nas travessas inferiores (30x20 traseira e
//     20x20 lateral, niveladas pela face superior).
//   - Zero furação e zero solda no metalon pintado (calço interno de EVA 1,5 mm
//     protege a pintura).
//   - Aço (barra roscada M8 + arruelas largas + porcas) absorve a tração;
//     PETG trabalha em compressão/flexão de baixo esforço, impresso DEITADO DE
//     LADO (fibras contínuas ao redor do metalon e do braço, sem suportes).
//   - As mesmas peças servem para AMBOS os cantos (esquerdo e direito):
//       * 2x abracadeira_traseira_30x20.stl
//       * 2x abracadeira_lateral_20x20.stl
//       * 1x (ou 2x) gabarito_topo_cesto.stl   (alinhamento das hastes na cura)
//       * 2x guia_fundo_cesto.stl              (fica embutido na argamassa)
//
// Como exportar no OpenSCAD:
//   Selecione `modo_peca` no Customizer -> F6 (Render) -> Exportar STL.
// ============================================================================

/* [Seleção da Peça para Exportação / Visualização] */
modo_peca = "montagem"; // [montagem:Montagem 3D Completa (Canto Traseiro), abracadeira_traseira_30x20:STL 1 - Abraçadeira Traseira 30x20 (imprimir 2x), abracadeira_lateral_20x20:STL 2 - Abraçadeira Lateral 20x20 (imprimir 2x), gabarito_topo_cesto:STL 3 - Gabarito Superior de Concretagem (1x ou 2x), guia_fundo_cesto:STL 4 - Guia Inferior Embutido na Argamassa (imprimir 2x)]

// Mostrar o gabarito superior na visualização de montagem (apenas visual)
mostrar_gabarito_montagem = false;

/* [Dimensões Reais do Cesto e Pisos (mm)] */
cesto_alt = 288.0;            // Altura total do cesto plástico
cesto_d_topo = 238.0;         // Diâmetro externo na boca (topo)
cesto_d_fundo = 228.0;        // Diâmetro externo no fundo
cesto_parede_borda = 3.0;     // Espessura estimada da borda plástica (gabarito aceita 1,5..4,5 mm)
feltro_cesto_esp = 2.5;       // Espessura do feltro colado sob o cesto
nivel_argamassa_abaixo = 18;  // Folga da argamassa abaixo da borda do cesto

/* [Estrutura Real da Mesa e Sapatas PETG (mm)] */
// Travessa traseira (30x20 em pé: 30 mm altura x 20 mm profundidade)
trav_tras_h = 30.0;
trav_tras_w = 20.0;
// Travessa lateral (20x20, nivelada pela face superior com a traseira)
trav_lat_h = 20.0;
trav_lat_w = 20.0;
// Folga medida sem sapatas: face inferior da lateral 20x20 estava 5 mm acima da borda do cesto
folga_lat_sem_sapata = 5.0;
// Elevação adicional da mesa sobre a sapata PETG (esp_fundo = 8 mm + eventual EVA 2 mm)
sapata_elevacao = 8.0;        // [8:0.5:12]
// Dimensões da sapata canto_rente já impressa (sapata_piso_petg.scad)
sapata_base_x = 76.0;
sapata_base_y = 86.0;
sapata_base_r = 8.0;
sapata_sobra_ext = 6.8;       // parede_colar (6,0) + folga (0,8) para trás e para fora

/* [Posição do Cesto no Canto e Hastes M8 (mm)] */
// Centro do cesto medido da face externa da lateral (u) e traseira (v)
// Calculado para garantir ~8 mm de folga livre no piso até o canto interno da sapata PETG
cesto_u = 156.0;
cesto_v = 163.0;
// Raio do par de hastes verticais M8 dentro do cesto (separadas em 90°, simétrico Esq/Dir!)
haste_raio_cesto = 90.0;      // Cobertura de ~29 mm de argamassa até a parede do cesto
haste_m8_comp = 330.0;        // Comprimento sugerido de corte de cada haste vertical M8

/* [Parâmetros das Abraçadeiras PETG (mm)] */
// Folga em cada face de contato com o metalon (p/ tira de EVA 1,5 mm / proteção da pintura)
folga_eva = 1.5;              // [0.8:0.1:2.5]
// Folga sob o metalon até a barra roscada M8 horizontal (p/ calço EVA 2 mm, sem ferro-no-ferro)
folga_eva_fundo = 2.5;
// Largura da abraçadeira ao longo do metalon (altura de impressão Z quando deitada de lado)
largura_peca = 38.0;          // [30:2:48]
// Espessura da ponte superior acima do EVA do metalon
parede_topo = 10.0;           // [8:0.5:14]
// Espessura da orelha externa/traseira (comporta porca M8 embutida rente, dentro da folga do rodapé)
parede_ext = 9.5;             // [8:0.5:12]
// Espessura da parede interna (lado do cesto)
parede_int = 10.0;            // [8:0.5:14]
// Altura vertical do braço horizontal interno (onde passam a haste M8 e as arruelas largas)
braco_alt = 20.0;             // [16:1:26]
// Distância do centro do oblongo medida da face INTERNA do metalon
oblongo_centro = 50.0;        // [40:1:65]
// Curso total do oblongo (ex.: 30 mm = +-15 mm de regulagem)
oblongo_curso = 30.0;         // [16:2:40]
// Margem sólida após o final do oblongo na ponta do braço
braco_ponta_extra = 14.0;
// Diâmetro dos furos/oblongo para barra roscada M8 (folga PETG)
furo_m8_d = 8.8;
oblongo_m8_larg = 9.2;
// Porca M8 sextavada embutida (chave 13 mm -> 13,5 mm entre faces p/ encaixe firme em PETG)
porca_m8_chave = 13.5;
porca_m8_alt = 6.8;
// Parede sólida mínima abaixo do furo da trava horizontal M8
orelha_fundo_extra = 8.0;
// Raio de arredondamento externo das quinas
raio_ext = 3.0;

$fn = 48;

// ============================================================================
// CÁLCULOS DERIVADOS E TELEMETRIA
// ============================================================================
z_borda_cesto = feltro_cesto_esp + cesto_alt; // 290.5 mm
z_lat_inf = cesto_alt + folga_lat_sem_sapata + sapata_elevacao; // 301.0 mm
z_topo_trav = z_lat_inf + trav_lat_h;                           // 321.0 mm
z_tras_inf = z_topo_trav - trav_tras_h;                         // 291.0 mm

// Posição das 2 hastes verticais M8 no referencial do canto (u = distância da lateral, v = da traseira)
haste_tras_u = cesto_u;
haste_tras_v = cesto_v - haste_raio_cesto; // 73.0 mm -> 53.0 mm da face interna da traseira 30x20
haste_lat_u  = cesto_u - haste_raio_cesto; // 66.0 mm -> 46.0 mm da face interna da lateral 20x20
haste_lat_v  = cesto_v;

off_haste_tras = haste_tras_v - trav_tras_w; // 53.0 mm (centro do oblongo = 50 mm -> sobra 12 mm de curso!)
off_haste_lat  = haste_lat_u  - trav_lat_w;  // 46.0 mm (centro do oblongo = 50 mm -> sobra 11 mm de curso!)

// Verificação geométrica exata de folga até a sapata PETG no piso
sapata_u_max = -sapata_sobra_ext + sapata_base_x; // 69.2 mm
sapata_v_max = -sapata_sobra_ext + sapata_base_y; // 79.2 mm
sapata_arc_u = sapata_u_max - sapata_base_r;      // 61.2 mm
sapata_arc_v = sapata_v_max - sapata_base_r;      // 71.2 mm
dist_cesto_sapata_arc = sqrt(pow(cesto_u - sapata_arc_u, 2) + pow(cesto_v - sapata_arc_v, 2));
folga_piso_sapata = dist_cesto_sapata_arc - (cesto_d_fundo / 2 + sapata_base_r);

folga_borda_tras = (cesto_v - cesto_d_topo / 2) - trav_tras_w;
folga_borda_lat  = (cesto_u - cesto_d_topo / 2) - trav_lat_w;

// Protrusões da abraçadeira
protrusao_ext_total = folga_eva + parede_ext;         // 11.0 mm atrás da traseira / fora da lateral
protrusao_int_orelha = folga_eva + parede_int;        // 11.5 mm à frente da face interna do metalon
z_topo_abrac = z_topo_trav + folga_eva + parede_topo; // 332.5 mm
z_base_braco = z_topo_abrac - braco_alt;              // 312.5 mm
folga_vert_braco_cesto = z_base_braco - z_borda_cesto; // +22.0 mm!

// ============================================================================
// MÓDULOS AUXILIARES
// ============================================================================
module retangulo_arredondado_2d(w, h, r) {
    rc = max(0.2, min(r, min(w, h) / 2 - 0.05));
    offset(r = rc)
        offset(delta = -rc)
            square([w, h], center = true);
}

// Furo horizontal com gota d'água (teardrop 45°) no topo (eixo +Y no plano 2D do furo -> Z_print+)
// Eixo do furo ao longo de X; passa no plano Y-Z com Y = vertical da mesa de impressão?
// Aqui o furo é alongado em X (horizontal no perfil X-Y da abraçadeira), e a peça imprime
// extrudada ao longo de Z_print (largura_peca). Logo o topo da impressão é +Z_print!
module furo_horizontal_teardrop_x(d, comp) {
    r = d / 2;
    rotate([0, 90, 0])
        linear_extrude(height = comp, center = true)
            union() {
                circle(r = r, $fn = 36);
                // Teto 45° apontando para +Z_print (que após rotate([0,90,0]) é -X local! Conferido abaixo!)
                // Em rotate([0,90,0]): X_local -> -Z_world, Y_local -> Y_world, Z_local -> X_world.
                // Portanto para o bico apontar para +Z_world (+Z_print), usamos -X_local!
                polygon([
                    [0, -r * 0.7071],
                    [0,  r * 0.7071],
                    [-r * 1.4142, 0]
                ]);
            }
}

// Sextavado embutido para porca M8 ao longo do eixo X, com vértices em +/-Z_world (paredes 60°, sem suporte!)
module sextavado_m8_x(chave, prof) {
    r_circ = (chave / 2) / cos(30); // raio circunscrito
    rotate([0, 90, 0])
        linear_extrude(height = prof, center = false)
            // Vértices em 0° e 180° de X_local -> após rotate([0,90,0]) ficam em -Z_world e +Z_world!
            circle(r = r_circ, $fn = 6);
}

// ============================================================================
// PEÇA 1 e 2: ABRAÇADEIRA ESTRUTURAL EM PETG (TRASEIRA 30x20 OU LATERAL 20x20)
// ============================================================================
// Referencial local na posição DE IMPRESSÃO (DEITADA DE LADO, SEM SUPORTES):
//   X = direção perpendicular ao metalon:
//       X = 0 na face INTERNA do metalon (lado do cesto)
//       X = -metalon_w .. 0 : corpo do metalon
//       X < -metalon_w      : orelha externa (parede / lado de fora)
//       X > 0               : parede interna + braço horizontal com oblongo
//   Y = direção vertical da mesa (Y = 0 na face SUPERIOR do metalon!):
//       Y = -metalon_h .. 0 : altura do metalon
//       Y > 0               : ponte superior (+folga_eva + parede_topo)
//       Y < -metalon_h      : orelhas inferiores com furo horizontal M8
//   Z = largura da peça ao longo do metalon (0 .. largura_peca), apoiada plana em Z = 0!
//
// `sextavado_no_lado_interno`:
//   false (padrão na traseira 30x20): porca M8 embutida na orelha EXTERNA (lado parede), aperto por dentro.
//   true  (padrão na lateral 20x20):  porca M8 embutida na orelha INTERNA (lado cesto, zero saliência!), aperto por fora.
module abracadeira_metalon_petg(metalon_w = 20, metalon_h = 30, sextavado_no_lado_interno = false) {
    // Coordenadas chave no plano X-Y (perfil 2D principal)
    x_canal_ext = -metalon_w - folga_eva;
    x_canal_int = folga_eva;
    x_ext       = x_canal_ext - parede_ext;
    x_orelha_int = x_canal_int + parede_int;

    y_canal_topo = folga_eva;
    y_topo       = y_canal_topo + parede_topo;
    y_base_braco = y_topo - braco_alt;

    y_furo_trava = -metalon_h - folga_eva_fundo - furo_m8_d / 2;
    y_fundo_orelha = y_furo_trava - furo_m8_d / 2 - orelha_fundo_extra;

    // Coordenadas do braço e oblongo
    ob_x1 = oblongo_centro - oblongo_curso / 2;
    ob_x2 = oblongo_centro + oblongo_curso / 2;
    x_ponta_braco = ob_x2 + braco_ponta_extra;

    // Raiz do gusset (mão francesa sob o braço junto à parede interna)
    // Termina em x <= 21 mm para arruela larga Ø28 mm apoiar 100% plana mesmo no limite interno do oblongo (x=35)
    gusset_drop = min(9.0, max(4.0, (y_base_braco - (-metalon_h)) + 5.0));
    gusset_len  = min(9.5, max(5.0, ob_x1 - x_orelha_int - 14.0));

    difference() {
        // 1. Corpo sólido externo contínuo (sem canal ainda — evita faces coplanares no CSG!)
        linear_extrude(height = largura_peca)
            offset(r = raio_ext) offset(delta = -raio_ext)
                polygon([
                    [x_ext,                     y_fundo_orelha],
                    [x_orelha_int,              y_fundo_orelha],
                    [x_orelha_int,              y_base_braco - gusset_drop],
                    [x_orelha_int + gusset_len, y_base_braco],
                    [x_ponta_braco,             y_base_braco],
                    [x_ponta_braco,             y_topo],
                    [x_ext,                     y_topo]
                ]);

        // 2. Recorte limpo do canal do metalon (faces 100% limpas + alívio de canto nos 2 cantos superiores)
        translate([x_canal_ext, y_fundo_orelha - 2, -1])
            cube([x_canal_int - x_canal_ext, y_canal_topo - (y_fundo_orelha - 2), largura_peca + 2]);
        for (xc = [x_canal_ext, x_canal_int]) {
            translate([xc, y_canal_topo, -1])
                cylinder(h = largura_peca + 2, d = 1.6, $fn = 16);
        }

        // 3. Oblongo vertical da haste M8 (atravessa o braço em Y, centralizado em Z = largura_peca/2)
        // Com teto chanfrado 45° no eixo +Z_print para ponte super curta (~15 mm) sem suportes!
        z_ob_c = largura_peca / 2;
        z_ob_1 = z_ob_c - oblongo_m8_larg / 2;
        z_ob_2 = z_ob_c + oblongo_m8_larg / 2;
        hull() {
            translate([ob_x1, y_base_braco - 2, z_ob_1])
                cube([ob_x2 - ob_x1, braco_alt + 4, oblongo_m8_larg]);
            translate([ob_x1 + oblongo_m8_larg / 2, y_base_braco - 2, z_ob_2 + oblongo_m8_larg / 2 - 0.5])
                cube([max(1, (ob_x2 - ob_x1) - oblongo_m8_larg), braco_alt + 4, 0.5]);
        }

        // 4. Furo horizontal passante da trava M8 (logo abaixo do metalon) com teto teardrop 45°
        translate([(x_ext + x_orelha_int) / 2, y_furo_trava, largura_peca / 2])
            furo_horizontal_teardrop_x(furo_m8_d, (x_orelha_int - x_ext) + 6);

        // 5. Sextavado embutido para porca M8 (chave 13 mm) — face externa ou interna conforme o tipo
        if (!sextavado_no_lado_interno) {
            // Na orelha externa (traseira 30x20: porca embutida rente ao lado da parede)
            translate([x_ext - 0.5, y_furo_trava, largura_peca / 2])
                sextavado_m8_x(porca_m8_chave, porca_m8_alt + 0.5);
        } else {
            // Na orelha interna (lateral 20x20: porca embutida rente ao lado do cesto!)
            translate([x_orelha_int - porca_m8_alt, y_furo_trava, largura_peca / 2])
                sextavado_m8_x(porca_m8_chave, porca_m8_alt + 0.5);
        }
    }
}

// ============================================================================
// PEÇA 3: GABARITO SUPERIOR DE CONCRETAGEM (ENCAIXA NA BORDA Ø238 mm)
// ============================================================================
// Arco de 120° (-15°..+105°), cabe em mesa 220x220 (~205 x 82 mm), ZERO suportes!
// Mantém as 2 hastes M8 em r = 90 mm, separadas em 90°, rigorosamente no prumo.
// Imprime de ponta-cabeça (topo plano no leito em Z = 0, saia e mangas para cima!).
module gabarito_topo_cesto(para_impressao = true) {
    r_borda_ext = cesto_d_topo / 2 + 1.0;       // 120.0 mm (folga +1 mm no raio p/ encaixar fácil)
    r_borda_int = cesto_d_topo / 2 - cesto_parede_borda - 2.0; // 114.0 mm (aceita borda até 5 mm)
    r_anel_ext  = r_borda_ext + 4.5;            // 124.5 mm
    r_anel_int  = r_borda_int - 4.0;            // 110.0 mm

    esp_placa   = 5.0;
    saia_alt    = 10.0;                         // Saia externa/interna abraçando a borda do cesto
    manga_alt   = 22.0;                         // Altura total da torre-guia da haste M8 (prumo perfeito)
    manga_d_ext = 20.0;

    module arco_2d(r1, r2, a1, a2) {
        passo = 3;
        pts_ext = [for (a = [a1 : passo : a2]) [r2 * cos(a), r2 * sin(a)]];
        pts_int = [for (a = [a2 : -passo : a1]) [r1 * cos(a), r1 * sin(a)]];
        polygon(concat(pts_ext, pts_int));
    }

    module geometria() {
        difference() {
            union() {
                // Placa superior em arco + 2 braços radiais rentes até as 2 hastes M8 (0° e 90°)
                linear_extrude(height = esp_placa) {
                    arco_2d(r_anel_int, r_anel_ext, -14, 104);
                    // Braço da haste em 0° e em 90° (100% contido dentro de r_anel_ext!)
                    for (ang = [0, 90]) {
                        rotate([0, 0, ang])
                            hull() {
                                translate([haste_raio_cesto, 0]) circle(d = manga_d_ext);
                                translate([r_anel_ext - 10, 0]) circle(d = 18);
                            }
                    }
                    // Tirante diagonal ligando as duas hastes (garante distância exata 127,28 mm)
                    hull() {
                        translate([haste_raio_cesto, 0]) circle(d = 13);
                        translate([0, haste_raio_cesto]) circle(d = 13);
                    }
                }

                // Saia externa e abas internas abraçando a borda do cesto (apontando para +Z na impressão)
                translate([0, 0, esp_placa - 0.1])
                    linear_extrude(height = saia_alt + 0.1) {
                        arco_2d(r_borda_ext, r_anel_ext, -14, 104);
                        // 3 travinhas internas (nas pontas e no meio do arco) para encaixe firme na borda
                        for (a_tab = [-10, 40, 90]) {
                            arco_2d(r_anel_int, r_borda_int, a_tab, a_tab + 12);
                        }
                    }

                // 2 Torres-guia altas para manter as hastes M8 no prumo (apontando para +Z na impressão)
                for (ang = [0, 90]) {
                    rotate([0, 0, ang])
                        translate([haste_raio_cesto, 0, 0])
                            cylinder(h = manga_alt, d = manga_d_ext);
                }
            }

            // Furos passantes Ø8,8 mm para as 2 hastes M8
            for (ang = [0, 90]) {
                rotate([0, 0, ang])
                    translate([haste_raio_cesto, 0, -1])
                        cylinder(h = manga_alt + 2, d = furo_m8_d);
            }
        }
    }

    if (para_impressao) {
        // Rotaciona -135° para ficar centralizado e compacto na mesa de impressão (~205 x 82 mm)
        translate([0, 75, 0])
            rotate([0, 0, -135])
                geometria();
    } else {
        // Na montagem 3D: vira de cabeça para baixo (saia para baixo abraçando a borda do cesto)
        translate([0, 0, esp_placa])
            mirror([0, 0, 1])
                geometria();
    }
}

// ============================================================================
// PEÇA 4: GUIA INFERIOR EMBUTIDO NO FUNDO DO CESTO (MANTÉM PRUMO + ANCORAGEM)
// ============================================================================
// Fica apoiado no fundo interno do cesto (Ø224 mm), elevando o plano das porcas/
// arruelas largas de aço a 22 mm do fundo para a argamassa envolver 360°.
// Imprime de ponta-cabeça (placa em Z = 0, pezinhos para cima -> ZERO suportes!).
module guia_fundo_cesto(para_impressao = true) {
    r_interno_fundo = cesto_d_fundo / 2 - 4.0; // 110.0 mm (folga segura p/ parede + raio fundo)
    esp_placa = 4.0;
    pe_alt = 20.0;
    d_boss = 22.0;

    module geometria() {
        difference() {
            union() {
                linear_extrude(height = esp_placa) {
                    // Barra principal ligando as 2 hastes (0° e 90°)
                    hull() {
                        translate([haste_raio_cesto, 0]) circle(d = d_boss);
                        translate([0, haste_raio_cesto]) circle(d = d_boss);
                    }
                    // 2 abas radiais encostando na parede interna do fundo (auto-centralização!)
                    for (ang = [0, 90]) {
                        rotate([0, 0, ang])
                            hull() {
                                translate([haste_raio_cesto, 0]) circle(d = 16);
                                translate([r_interno_fundo - 5, 0]) circle(d = 10);
                            }
                    }
                    // Aba central a 45° para o 3º apoio de estabilidade (embutida bem no eixo da barra)
                    rotate([0, 0, 45])
                        hull() {
                            translate([haste_raio_cesto * 0.65, 0]) circle(d = 16);
                            translate([r_interno_fundo - 6, 0]) circle(d = 11);
                        }
                }

                // 3 pezinhos espaçadores (20 mm) para a argamassa passar por baixo das arruelas de aço
                for (ang = [0, 45, 90]) {
                    rotate([0, 0, ang])
                        translate([r_interno_fundo - 5.0, 0, esp_placa - 0.1])
                            cylinder(h = pe_alt + 0.1, d = 9);
                }
            }

            // 2 furos Ø8,8 mm para as hastes M8
            for (ang = [0, 90]) {
                rotate([0, 0, ang])
                    translate([haste_raio_cesto, 0, -1])
                        cylinder(h = esp_placa + 2, d = furo_m8_d);
            }
        }
    }

    if (para_impressao) {
        translate([0, 75, 0])
            rotate([0, 0, -135])
                geometria();
    } else {
        // Na montagem: pezinhos para baixo encostando no fundo do cesto
        translate([0, 0, esp_placa + pe_alt])
            mirror([0, 0, 1])
                geometria();
    }
}

// ============================================================================
// VISUALIZAÇÃO DA MONTAGEM 3D COMPLETA (CANTO TRASEIRO ESQUERDO OU DIREITO)
// ============================================================================
// Referencial da montagem:
//   X (u) = 0 na face externa do pé lateral, crescendo para o centro da mesa
//   Y (v) = 0 na face externa (traseira) do pé, crescendo para a frente da mesa
//   Z = 0 no piso laminado
module montagem_canto_3d() {
    // 1. Piso laminado e linha do rodapé / parede (referência visual)
    color([0.78, 0.68, 0.54, 0.35])
        translate([-30, -30, -4])
            cube([380, 380, 4]);
    // Rodapé (12 mm espessura x 80 mm altura) encostado na traseira da sapata (Y = -6.8 mm)
    color([0.92, 0.92, 0.90, 0.5])
        translate([-30, -sapata_sobra_ext - 12, 0])
            cube([380, 12, 80]);
    // Parede atrás do rodapé (Y = -18.8 mm)
    color([0.86, 0.88, 0.90, 0.25])
        translate([-30, -sapata_sobra_ext - 12 - 15, 0])
            cube([380, 15, 420]);

    // 2. Sapata PETG canto_rente (já impressa pelo usuário)
    color([0.20, 0.45, 0.75, 0.85])
        translate([-sapata_sobra_ext + sapata_base_x / 2, -sapata_sobra_ext + sapata_base_y / 2, 0])
            linear_extrude(height = 18)
                retangulo_arredondado_2d(sapata_base_x, sapata_base_y, sapata_base_r);

    // 3. Estrutura metálica pintada (preto fosco)
    color([0.14, 0.15, 0.17]) {
        // Pé vertical traseiro (20x30 mm), apoiado sobre a sapata em Z = sapata_elevacao
        translate([0, 0, sapata_elevacao])
            cube([20, 30, 410]);
        // Travessa traseira 30x20 (30 mm altura x 20 mm profundidade, face superior em z_topo_trav)
        translate([20, 0, z_tras_inf])
            cube([320, trav_tras_w, trav_tras_h]);
        // Travessa lateral 20x20 (20 mm altura x 20 mm largura, nivelada pela face superior!)
        translate([0, 30, z_lat_inf])
            cube([trav_lat_w, 310, trav_lat_h]);
    }

    // 4. Feltro + Cesto plástico + Argamassa
    color([0.28, 0.28, 0.30])
        translate([cesto_u, cesto_v, 0])
            cylinder(h = feltro_cesto_esp, d = cesto_d_fundo);

    // Argamassa interna (cinza concreto)
    color([0.55, 0.56, 0.57, 0.85])
        translate([cesto_u, cesto_v, feltro_cesto_esp + 3])
            cylinder(h = cesto_alt - nivel_argamassa_abaixo - 3,
                     d1 = cesto_d_fundo - 6, d2 = cesto_d_topo - 6);

    // Parede translúcida do cesto plástico (para ver o guia inferior e hastes dentro!)
    color([0.16, 0.16, 0.19, 0.45])
        translate([cesto_u, cesto_v, feltro_cesto_esp])
            difference() {
                cylinder(h = cesto_alt, d1 = cesto_d_fundo, d2 = cesto_d_topo);
                translate([0, 0, 3])
                    cylinder(h = cesto_alt, d1 = cesto_d_fundo - 5, d2 = cesto_d_topo - 5);
            }

    // 5. Guia inferior dentro do cesto
    color([0.92, 0.55, 0.12])
        translate([cesto_u, cesto_v, feltro_cesto_esp + 3])
            rotate([0, 0, 180])
                guia_fundo_cesto(para_impressao = false);

    // Gabarito superior opcional na montagem
    if (mostrar_gabarito_montagem) {
        color([0.95, 0.72, 0.15, 0.85])
            translate([cesto_u, cesto_v, z_borda_cesto])
                rotate([0, 0, 180])
                    gabarito_topo_cesto(para_impressao = false);
    }

    // 6. Duas hastes verticais M8 + arruelas largas e porcas (ancoragem no fundo + aperto no braço)
    z_haste_base = feltro_cesto_esp + 18;
    for (p = [[haste_tras_u, haste_tras_v], [haste_lat_u, haste_lat_v]]) {
        color([0.76, 0.78, 0.82]) {
            translate([p[0], p[1], z_haste_base])
                cylinder(h = haste_m8_comp, d = 8.0, $fn = 24);
            // Arruela larga + porca inferior embutidas na argamassa
            translate([p[0], p[1], z_haste_base + 5])
                cylinder(h = 2.5, d = 30.0, $fn = 32);
            translate([p[0], p[1], z_haste_base + 8])
                cylinder(h = 6.5, d = 14.5, $fn = 6);
            // Arruela larga + porca inferior sob o braço PETG
            translate([p[0], p[1], z_base_braco - 2.5])
                cylinder(h = 2.5, d = 28.0, $fn = 32);
            translate([p[0], p[1], z_base_braco - 9.0])
                cylinder(h = 6.5, d = 14.5, $fn = 6);
            // Arruela larga + porca superior sobre o braço PETG
            translate([p[0], p[1], z_topo_abrac])
                cylinder(h = 2.5, d = 28.0, $fn = 32);
            translate([p[0], p[1], z_topo_abrac + 2.5])
                cylinder(h = 6.5, d = 14.5, $fn = 6);
        }
    }

    // 7. Abraçadeira TRASEIRA 30x20 (posicionada em X = haste_tras_u, sobre a travessa traseira!)
    color([0.15, 0.65, 0.45])
        translate([haste_tras_u - largura_peca / 2, trav_tras_w, z_topo_trav])
            rotate([90, 0, 90])
                abracadeira_metalon_petg(trav_tras_w, trav_tras_h, sextavado_no_lado_interno = false);

    // Parafuso/barra M8 horizontal da trava traseira
    y_trava_tras_z = z_topo_trav - trav_tras_h - folga_eva_fundo - furo_m8_d / 2;
    color([0.78, 0.80, 0.84])
        translate([haste_tras_u, -protrusao_ext_total + 2, y_trava_tras_z])
            rotate([-90, 0, 0])
                cylinder(h = trav_tras_w + protrusao_ext_total + protrusao_int_orelha + 8, d = 8.0, $fn = 24);

    // 8. Abraçadeira LATERAL 20x20 (posicionada em Y = haste_lat_v, sobre a travessa lateral!)
    color([0.85, 0.35, 0.15])
        translate([trav_lat_w, haste_lat_v + largura_peca / 2, z_topo_trav])
            rotate([90, 0, 0])
                abracadeira_metalon_petg(trav_lat_w, trav_lat_h, sextavado_no_lado_interno = true);

    // Parafuso/barra M8 horizontal da trava lateral
    y_trava_lat_z = z_topo_trav - trav_lat_h - folga_eva_fundo - furo_m8_d / 2;
    color([0.78, 0.80, 0.84])
        translate([-protrusao_ext_total - 8, haste_lat_v, y_trava_lat_z])
            rotate([0, 90, 0])
                cylinder(h = trav_lat_w + protrusao_ext_total + protrusao_int_orelha + 8, d = 8.0, $fn = 24);
}

// ============================================================================
// DISPATCHER PRINCIPAL
// ============================================================================
if (modo_peca == "montagem") {
    montagem_canto_3d();
} else if (modo_peca == "abracadeira_traseira_30x20") {
    abracadeira_metalon_petg(trav_tras_w, trav_tras_h, sextavado_no_lado_interno = false);
} else if (modo_peca == "abracadeira_lateral_20x20") {
    abracadeira_metalon_petg(trav_lat_w, trav_lat_h, sextavado_no_lado_interno = true);
} else if (modo_peca == "gabarito_topo_cesto") {
    gabarito_topo_cesto(para_impressao = true);
} else if (modo_peca == "guia_fundo_cesto") {
    guia_fundo_cesto(para_impressao = true);
}

// ============================================================================
// TELEMETRIA DE ENGENHARIA (CONSOLE DO OPENSCAD)
// ============================================================================
vol_argamassa_l = ((PI * ((cesto_alt - nivel_argamassa_abaixo) / 10) / 3) *
    (pow((cesto_d_fundo - 5) / 20, 2) + ((cesto_d_fundo - 5) / 20) * ((cesto_d_topo - 5) / 20) + pow((cesto_d_topo - 5) / 20, 2))) / 1000;
massa_cesto_kg = vol_argamassa_l * 1.9; // argamassa pronta curada ~1,9 kg/L

echo("============================================================");
echo(str("FIXACAO CONTRAPESO PETG + M8 | Modo ativo: ", modo_peca));
echo(str("CESTO: D_topo=", cesto_d_topo, " mm | D_fundo=", cesto_d_fundo, " mm | H=", cesto_alt, " mm | Volume util~", round(vol_argamassa_l*10)/10, " L (~", round(massa_cesto_kg*10)/10, " kg/cesto -> ~", round(massa_cesto_kg*20)/10, " kg nos 2 cantos)"));
echo(str("ALTURAS (com sapata +", sapata_elevacao, " mm e feltro +", feltro_cesto_esp, " mm):"));
echo(str("  Borda cesto = ", z_borda_cesto, " mm | Fundo trav. 30x20 = ", z_tras_inf, " mm | Fundo trav. 20x20 = ", z_lat_inf, " mm | Topo travessas = ", z_topo_trav, " mm"));
echo(str("  Base braco PETG = ", z_base_braco, " mm -> FOLGA VERTICAL acima do cesto = +", folga_vert_braco_cesto, " mm (acesso livre p/ porca inferior!)"));
echo(str("FOLGAS HORIZONTAIS (Centro cesto u=", cesto_u, ", v=", cesto_v, " mm):"));
echo(str("  Piso (cesto <-> sapata PETG): +", round(folga_piso_sapata*10)/10, " mm"));
echo(str("  Borda cesto <-> travessa traseira 30x20: +", folga_borda_tras, " mm (orelha PETG ocupa ", protrusao_int_orelha, " mm -> sobra +", folga_borda_tras - protrusao_int_orelha, " mm)"));
echo(str("  Borda cesto <-> travessa lateral 20x20:  +", folga_borda_lat, " mm (orelha PETG ocupa ", protrusao_int_orelha, " mm -> sobra +", folga_borda_lat - protrusao_int_orelha, " mm)"));
echo(str("  Protrusao traseira (lado parede): ", protrusao_ext_total, " mm (com porca M8 embutida rente -> livre dentro dos ~17-22 mm do rodape+sapata)"));
echo(str("HASTES M8 (r=", haste_raio_cesto, " mm, 90 graus, entre-centros=", round(haste_raio_cesto*sqrt(2)*10)/10, " mm):"));
echo(str("  Offset real da face interna: Traseira=", off_haste_tras, " mm | Lateral=", off_haste_lat, " mm (oblongo cobre ", oblongo_centro - oblongo_curso/2, "..", oblongo_centro + oblongo_curso/2, " mm)"));
echo(str("  Corte barra roscada M8 (para 2 cestos): 4x ", haste_m8_comp, " mm (verticais) + 4x 52 mm (travas horizontais) = ", round((4*haste_m8_comp + 4*52)/10)/100, " m total"));
echo("============================================================");
