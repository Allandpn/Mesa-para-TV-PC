// ============================================================================
// PARÂMETROS GERAIS DO PROJETO — MESA PC + TORRE + PANTÓGRAFO TV 55"
// Unidades: milímetros (mm) | Referencial:
//   X = 0 no centro da mesa (-575 .. +575)
//   Y = 0 na parede traseira, crescendo para frente (0 .. 610)
//   Z = 0 no piso, crescendo para cima (tampo em Z = 715)
// Nota: os controles interativos do Customizer ficam no topo de main.scad.
// ============================================================================

/* [Mesa Inferior (Peças do SketchUp)] */
mesa_larg = 1150;
mesa_prof = 610;
mesa_alt_metal = 700;
tampo_esp = 15;
z_tampo = mesa_alt_metal + tampo_esp; // 715 mm

// Perfil 20x30 (20 mm em X, 30 mm em Y nos pés; 30 mm em Z nas travessas)
mesa_perf_x = 20;
mesa_perf_y = 30;
mesa_trav_h = 30;
mesa_mao_comp = 140;

// Prateleira inferior esquerda do gabinete PC
prateleira_pc_larg = 275;
prateleira_pc_prof = 650;
prateleira_pc_z = 300;
cantoneira_parede_z = 120; // Acima do rodapé (bucha S8/S10 em cisalhamento)

/* [Torre Desmontável] */
torre_prof = 155;          // Y = 0 até Y = 155
col_x = 20;                // Metalon 30x20: 20 mm em X
col_y = 30;                // Metalon 30x20: 30 mm em Y
tubo_20 = 20;              // Metalon 20x20 (sobras reaproveitadas)

sapata_mao_h = 120;        // Altura da mão francesa na coluna dianteira
parafuso_m8_y1 = 20;
parafuso_m8_y2 = 385;      // Entre-eixos = 365 mm

// Degrau elevado (20 cm acima do tampo) para o braço articulado do monitor central 29"
degrau_z_rel = 200;
degrau_larg = 240;
degrau_prof = 160;
degrau_esp = 15;

/* [Pantógrafo Duplo Interno] */
braco_w = 20;              // Metalon 30x20 em pé: 20 mm em X
braco_h = 30;              // Metalon 30x20 em pé: 30 mm de altura
braco_ponta_extra = 22;    // Sobra além do centro do pino M10
folga_arruela = 3;         // Arruela de nylon/tecnil entre chapas/tubos

pino_y = torre_prof - col_y / 2;       // 140 mm (centro da coluna dianteira)
pino_hp = 250;                         // Altura do paralelogramo (Hp)
pino_sup_z_rel = pino_inf_z_rel + pino_hp;
torre_alt = pino_sup_z_rel + 50;       // Acompanha automaticamente a altura do pino superior

// Empilhamento em X (simétrico a partir da face interna das colunas)
torre_vao_interno = mesa_larg - 2 * col_x;                   // 1110 mm
braco_x_centro = torre_vao_interno / 2 - folga_arruela - braco_w / 2; // 542 mm
quadro_larg = 2 * (torre_vao_interno / 2 - 2 * folga_arruela - braco_w); // 1058 mm
quadro_tubo_x = 20;
quadro_tubo_y = 20;

/* [Pistão a Gás (Porta-malas ~500mm aberto / ~295mm fechado, 390-400 N)] */
// Base avançada +80 mm (orelha soldada na coluna) e 130 mm abaixo do pino inferior
// (dH = 380 mm): mantém equilíbrio próximo a "gravidade zero" de +75° até -45°!
pistao_base_z_rel = pino_inf_z_rel - 130; // 820 mm (130 mm acima dos monitores 24")
pistao_base_y_off = 80;                   // Orelha de 80 mm à frente da coluna dianteira
pistao_base_y = pino_y + pistao_base_y_off; // 220 mm
pistao_furos = [110, 120, 130];
pistao_furo_dist = pistao_furos[pistao_furo_idx];
pistao_x_centro = mesa_larg / 2 + 22;     // ±597 mm (lado EXTERNO das colunas da torre)
pistao_cil_d = 22;
pistao_haste_d = 10;
pistao_fechado_ref = 300;
pistao_aberto_ref = 500;

/* [TV LG OLED C1 55", Suporte ELG e Soundbar Samsung] */
tv_larg = 1230;
tv_prof = 47;
tv_alt = 710;

elg_larg = 445;
elg_alt = 120;
elg_esp = 30;
elg_eixo_base_tv = 340;    // Medida real informada: 34 cm do fundo da TV até o eixo ELG

sb_larg = 1230;
sb_prof = 138;
sb_alt = 70;
sb_gap_tv = 15;            // Folga entre borda inferior da TV e topo da Soundbar
sb_suporte_dist = 700;     // Distância entre os 2 suportes "L" Samsung

// Duas alças laterais na base do quadro "H" (proeminentes para pega fácil pelas laterais)
alca_lat_proj_x = 110;              // Projeção lateral (X = ±529..±639, ~24 mm além da Soundbar ±615)
alca_lat_alt = 130;                 // Altura da pega vertical (mão cheia)
alca_d = 12;

/* [Envelopes dos 3 Monitores e Periféricos] */
// Central: LG 29" Ultrawide horizontal (topo em Z_rel = 650 mm)
mon_c_larg = 689;
mon_c_alt = 313;
mon_c_prof = 45;
mon_c_topo_z_rel = 650;

// Laterais: 2x LG 24" verticais (topo em Z_rel = 690 mm)
mon_lat_larg = 325;
mon_lat_alt = 540;
mon_lat_prof = 45;
mon_lat_topo_z_rel = 690;
mon_lat_ang = 25;          // Ângulo para dentro (graus)

// Profundidade das costas do monitor central por cenário
mon_c_costas_y = (cenario_monitores == 1) ? 100 : 160;

// ============================================================================
// CÁLCULOS CINEMÁTICOS DERIVADOS
// ============================================================================
// Se usar_animacao=true, faz ida e volta suave (+75 -> angulo_min_tv -> +75)
angulo_braco = usar_animacao
    ? (75 - (75 - angulo_min_tv) * (0.5 - 0.5 * cos($t * 360)))
    : angulo_braco_manual;

// Posições absolutas dos pinos traseiros na torre
pino_inf_traseiro_z = z_tampo + pino_inf_z_rel;
pino_sup_traseiro_z = z_tampo + pino_sup_z_rel;

// Posições absolutas dos pinos frontais no quadro móvel "H"
pino_front_y = pino_y + braco_len * cos(angulo_braco);
pino_inf_front_z = pino_inf_traseiro_z + braco_len * sin(angulo_braco);
pino_sup_front_z = pino_sup_traseiro_z + braco_len * sin(angulo_braco);

// Posição vertical dos elementos no quadro móvel
elg_eixo_z = pino_inf_front_z + elg_z_offset;
tv_base_z = elg_eixo_z - elg_eixo_base_tv;
tv_topo_z = tv_base_z + tv_alt;
sb_topo_z = tv_base_z - sb_gap_tv;
sb_base_z = sb_topo_z - sb_alt;
quadro_base_z = pino_inf_front_z - quadro_drop;

// Face frontal do quadro móvel em Y
quadro_front_y = pino_front_y + quadro_tubo_y / 2;

// Comprimento real do pistão no ângulo atual (e extremos +75° e -20°)
function pistao_len_para(ang, dist_furo) =
    let(
        p0 = [pistao_base_y, z_tampo + pistao_base_z_rel],
        p1 = [pino_y + dist_furo * cos(ang), pino_sup_traseiro_z + dist_furo * sin(ang)]
    )
    norm(p1 - p0);

pistao_len_atual = pistao_len_para(angulo_braco, pistao_furo_dist);
pistao_len_pc    = pistao_len_para(75, pistao_furo_dist);
pistao_len_tv    = pistao_len_para(angulo_min_tv, pistao_furo_dist);

// ============================================================================
// CORES PADRÃO
// ============================================================================
cor_metal_30x20 = [0.22, 0.24, 0.28];
cor_metal_20x20 = [0.36, 0.40, 0.46];
cor_mesa_metal  = [0.18, 0.19, 0.22];
cor_mdf         = [0.76, 0.62, 0.46];
cor_braco       = [0.15, 0.35, 0.60];
cor_quadro      = [0.25, 0.45, 0.35];
cor_pistao_cil  = [0.12, 0.12, 0.14];
cor_pistao_haste= [0.80, 0.82, 0.85];
cor_pino        = [0.85, 0.65, 0.15];
cor_elg         = [0.10, 0.10, 0.12];
cor_alca        = [0.85, 0.25, 0.20];
