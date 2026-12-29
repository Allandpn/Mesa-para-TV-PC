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
parafuso_m8_y1 = 55;       // No vão livre entre coluna traseira (0..30) e dianteira (125..155) — acesso livre p/ chave!
parafuso_m8_y2 = 380;      // À frente da mão francesa (que termina em Y=345) — entre-eixos = 325 mm

// Degrau elevado (20 cm acima do tampo) para o braço articulado do monitor central 29"
degrau_z_rel = 200;
degrau_larg = 240;
degrau_prof = 160;
degrau_esp = 15;

/* [Pantógrafo Duplo Interno] */
braco_w = 20;              // Metalon 30x20 em pé: 20 mm em X (chapa 16 recomendada)
braco_h = 30;              // Metalon 30x20 em pé: 30 mm de altura
braco_ponta_extra = 22;    // Sobra além do centro do pino M10
folga_arruela = 3;         // Arruela de nylon/tecnil entre chapas/tubos
pino_art_d = 10;           // Pinos das 8 articulações: M10 classe 8.8 (corpo liso)
bucha_art_d_ext = 12.7;     // Bucha tubular soldada internamente nos tubos (Ø12,7xØ10,3)
furo_bucha_art_d = 13.0;    // Furo real nos tubos p/ soldar bucha 1/2" x 1,2 mm (Ø12,7xØ10,3)
furo_bucha_m8_d = 13.2;     // Furo passante vertical p/ bucha espaçadora Ø13xØ8,4 (sapata+MDF+longarina)
furo_pistao_d = 10.5;       // Furo nas clevis de duplo cisalhamento p/ parafuso M10 8.8
furo_m6_d = 6.5;            // Furo passante no quadro "H" p/ parafusos M6 (ELG e suportes L Soundbar)
furo_trava_bucha_d = 16.2;  // Furo na orelha guia da trava rápida p/ bucha Ø16xØ10,4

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
quadro_topo_extra = 75;    // Prolongamento dos montantes acima do pivô superior (+50 mm sobre os 25 mm originais p/ travessa ficar acima do parafuso M10)

/* [Pistão a Gás (Porta-malas 500 mm aberto / 300 mm fechado, 480-500 N)] */
// Apoios do pistão fabricados em chapa laminada / barra chata 1 1/4" x 1/4" (31,75 x 6,35 mm)
chapa_pistao_larg = 31.75;                // 1 1/4" (barra chata laminada)
chapa_pistao_esp = 6.35;                  // 1/4" (espessura)
clevis_vao_x = 16.0;                      // Vão interno livre da clevis (olhal 14 mm + 1 mm folga/lado)

// Base avançada +110 mm (clevis duplo cisalhamento + mão francesa em chapa 1 1/4" x 1/4")
// e 130 mm abaixo do pino inferior (dH = 380 mm): compensa a progressão K≈1.30 do gás,
// garante folga de curso (488.5 mm em +75° / 307.8 mm em -45°) e equilíbrio biestável suave!
pistao_base_z_rel = pino_inf_z_rel - 130; // 820 mm (fundo da mão francesa em 740 mm -> 50 mm acima do monitor 24")
pistao_base_y_off = 110;                  // Avanço de +110 mm à frente do eixo da coluna dianteira
pistao_base_y = pino_y + pistao_base_y_off; // 250 mm
pistao_furos = [90, 105];                 // 2 furos de regulagem no braço superior (entre-centros 15 mm -> 4,5 mm parede sólida; padrão = 105 mm)
pistao_furo_dist = pistao_furos[pistao_furo_idx];
// Aba interna da clevis inferior soldada rente à face externa da coluna (X = 575..581,35) -> centro em 589,35 mm
pistao_x_centro = mesa_larg / 2 + chapa_pistao_esp + clevis_vao_x / 2; // ±589,35 mm
pistao_cil_d = 22;
pistao_haste_d = 10;
pistao_fechado_ref = 300;
pistao_aberto_ref = 500;
// pistao_forca_nom é definido no Customizer de main.scad (padrão = 570 N com furo 90 mm)
pistao_k_prog = 1.30;                     // Fator de progressão real de pistão automotivo (F_fechado / F_aberto)
pistao_atrito = 30;                       // Atrito interno típico dos retentores por pistão (N)

/* [Atuador Linear Auxiliar 500 N (Sistema Híbrido com 2x Pistões 570 N)] */
// Modo 1 ("lateral_paralelo"): paralelo por fora da clevis esquerda (X = -630 mm, +130 mm acima dos monitores 24")
atuador_lat_x      = -630;                // Fora da clevis (-603,7) e da TV/Soundbar (-615); folga >= 7,5 mm até o motor Ø44/pistão Ø22
atuador_lat_y0     = pistao_base_y;       // 250 mm (mesmo eixo da clevis inferior esquerda com parafuso M10x100)
atuador_lat_z0_rel = pistao_base_z_rel;   // 820 mm (+130 mm acima dos monitores 24", +170 mm acima do 29")
atuador_lat_u      = 130;                 // Chapa extensora parafusada nos furos 90/105 mm já existentes
atuador_lat_curso  = 200;                 // Curso comercial padrão (mm)
atuador_lat_lmin   = 305;                 // Comprimento fechado padrão (mm) -> paradas automáticas -35,2° a +68,7°

// Modo 2 ("central_sync"): central (X = 0) na barra sincronizadora (u = 180 mm) com travessa parafusada
atuador_cent_x      = 0;
atuador_cent_y0     = 175;                // Face frontal da travessa 30x20 parafusada nas colunas dianteiras
atuador_cent_z0_rel = 762;                // Regulável via abraçadeiras U (+72 mm acima 24", +112 mm acima 29")
atuador_cent_u      = braco_len / 2;      // 180 mm (centro da barra sincronizadora 20x20 mm)
atuador_cent_curso  = 250;                // Curso comercial padrão (mm)
atuador_cent_lmin   = 355;                // Comprimento fechado padrão (mm) -> paradas automáticas -34,4° a +67,3°

// Parâmetros ativos conforme atuador_modo selecionado no Customizer de main.scad
atuador_x_ativo      = (atuador_modo == "central_sync") ? atuador_cent_x      : atuador_lat_x;
atuador_y0_ativo     = (atuador_modo == "central_sync") ? atuador_cent_y0     : atuador_lat_y0;
atuador_z0_rel_ativo = (atuador_modo == "central_sync") ? atuador_cent_z0_rel : atuador_lat_z0_rel;
atuador_u_ativo      = (atuador_modo == "central_sync") ? atuador_cent_u      : atuador_lat_u;
atuador_curso_ativo  = (atuador_modo == "central_sync") ? atuador_cent_curso  : atuador_lat_curso;
atuador_lmin_ativo   = (atuador_modo == "central_sync") ? atuador_cent_lmin   : atuador_lat_lmin;
atuador_lmax_ativo   = atuador_lmin_ativo + atuador_curso_ativo;

// Massas realistas para cálculo de telemetria física no console
massa_tv = 18.9;                          // LG OLED C1 55"
massa_sb = 7.7;                           // Soundbar Samsung 11.1.4
massa_quadro_elg = 7.5;                   // Quadro "H" + suporte ELG + suportes L + alças + ferragens
massa_suspensa = massa_tv + massa_sb + massa_quadro_elg; // 34.1 kg
massa_bracos = 4.0;                       // 4 braços + barra sync + buchas/pinos + metade dos pistões

/* [TV LG OLED C1 55", Suporte Fixo ELG E600 e Soundbar Samsung] */
tv_larg = 1230;
tv_prof = 47;
tv_alt = 710;

// Suporte Fixo ELG E600 (Manual V07: base 700 x 113 mm, hastes 430 mm, perfil 29 mm sem espaçadores)
elg_larg = 700;             // Largura total da base de parede com ponteiras (35 mm cada ponta)
elg_alt = 113;              // Altura da chapa metálica de parede (ponteiras ~121 mm)
elg_esp = 29;               // Distância mínima da parede (sem espaçadores)
elg_haste_alt = 430;        // Altura real das 2 hastes verticais VESA (100x100 a 600x400 mm)
elg_furo_dz = 45;           // Entre-eixos vertical entre fileira superior e inferior de furos da chapa E600
elg_furo_dx = 500;          // Entre-eixos horizontal dos 4 parafusos M6 passantes (X = ±250 mm)
elg_uniao_x = [0, 330, -330]; // 3 travessinhas verticais 20x20 (L=25 mm) unindo as 2 barras 20x20 (efeito viga composta)
elg_eixo_base_tv = 340;     // Medida real informada: 34 cm do fundo da TV até o eixo ELG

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
// CÁLCULOS CINEMÁTICOS E FÍSICOS DERIVADOS
// ============================================================================
// Se usar_animacao=true, faz ida e volta suave (limites do atuador quando ativo, ou +75 <-> angulo_min_tv)
ang_anim_max = mostrar_atuador ? ((atuador_modo == "central_sync") ? 67.3 : 68.7) : 75;
ang_anim_min = mostrar_atuador ? ((atuador_modo == "central_sync") ? -34.4 : -35.2) : angulo_min_tv;
angulo_braco = usar_animacao
    ? (ang_anim_max - (ang_anim_max - ang_anim_min) * (0.5 - 0.5 * cos($t * 360)))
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

// Comprimento real do pistão no ângulo dado
function pistao_len_para(ang, dist_furo) =
    let(
        p0 = [pistao_base_y, z_tampo + pistao_base_z_rel],
        p1 = [pino_y + dist_furo * cos(ang), pino_sup_traseiro_z + dist_furo * sin(ang)]
    )
    norm(p1 - p0);

// Braço de momento efetivo d_eff (mm) do pistão em relação ao pivô superior
function pistao_deff_para(ang, dist_furo) =
    let(
        vx = (pino_y + dist_furo * cos(ang)) - pistao_base_y,
        vz = (pino_sup_traseiro_z + dist_furo * sin(ang)) - (z_tampo + pistao_base_z_rel),
        L = sqrt(vx * vx + vz * vz),
        ux = vx / L,
        uz = vz / L
    )
    dist_furo * (cos(ang) * uz - sin(ang) * ux);

// Força real de 1 pistão a gás (N) considerando progressão K na compressão
function pistao_forca_para(ang, dist_furo) =
    let(
        L = pistao_len_para(ang, dist_furo),
        curso = pistao_aberto_ref - pistao_fechado_ref,
        comp = max(0, min(1, (pistao_aberto_ref - L) / curso))
    )
    pistao_forca_nom * (1 + (pistao_k_prog - 1) * comp);

// Torque gravitacional no mecanismo do paralelogramo (N·m)
function tau_grav_para(ang) =
    (massa_suspensa * (braco_len / 1000) + massa_bracos * (braco_len / 2000)) * 9.81 * cos(ang);

// Torque total dos 2 pistões (N·m)
function tau_pistao_para(ang, dist_furo) =
    2 * pistao_forca_para(ang, dist_furo) * (pistao_deff_para(ang, dist_furo) / 1000);

// Saldo tangencial equivalente na alça (kgf): + empurra p/ cima | - tende a descer
function forca_mao_para(ang, dist_furo) =
    (tau_pistao_para(ang, dist_furo) - tau_grav_para(ang)) / (braco_len / 1000) / 9.81;

// Comprimento e braço efetivo do atuador linear ativo no ângulo dado
function atuador_len_para(ang) =
    let(
        p0 = [atuador_y0_ativo, z_tampo + atuador_z0_rel_ativo],
        p1 = [pino_y + atuador_u_ativo * cos(ang), pino_sup_traseiro_z + atuador_u_ativo * sin(ang)]
    )
    norm(p1 - p0);

function atuador_deff_para(ang) =
    let(
        vy = (pino_y + atuador_u_ativo * cos(ang)) - atuador_y0_ativo,
        vz = (pino_sup_traseiro_z + atuador_u_ativo * sin(ang)) - (z_tampo + atuador_z0_rel_ativo),
        L = sqrt(vy * vy + vz * vz),
        uy = vy / L,
        uz = vz / L
    )
    atuador_u_ativo * (cos(ang) * uz - sin(ang) * uy);

// Força axial residual exigida do atuador (N): + empurra p/ subir | - puxa p/ descer
function atuador_forca_stat_para(ang) =
    (tau_grav_para(ang) - tau_pistao_para(ang, pistao_furo_dist)) / (atuador_deff_para(ang) / 1000);

function atuador_forca_up_para(ang) =
    let(tau_p_up = 2 * (pistao_forca_para(ang, pistao_furo_dist) - pistao_atrito) * (pistao_deff_para(ang, pistao_furo_dist) / 1000))
    (tau_grav_para(ang) + 5.0 - tau_p_up) / (atuador_deff_para(ang) / 1000);

function atuador_forca_dn_para(ang) =
    let(tau_p_dn = 2 * (pistao_forca_para(ang, pistao_furo_dist) + pistao_atrito) * (pistao_deff_para(ang, pistao_furo_dist) / 1000))
    (tau_grav_para(ang) - 5.0 - tau_p_dn) / (atuador_deff_para(ang) / 1000);

pistao_len_atual  = pistao_len_para(angulo_braco, pistao_furo_dist);
pistao_len_pc     = pistao_len_para(75, pistao_furo_dist);
pistao_len_tv     = pistao_len_para(angulo_min_tv, pistao_furo_dist);

atuador_len_atual = atuador_len_para(angulo_braco);
atuador_len_pc    = atuador_len_para(75);
atuador_len_tv    = atuador_len_para(angulo_min_tv);

// ============================================================================
// CORES PADRÃO
// ============================================================================
cor_metal_30x20       = [0.22, 0.24, 0.28];
cor_metal_20x20       = [0.36, 0.40, 0.46];
cor_mesa_metal        = [0.18, 0.19, 0.22];
cor_mdf               = [0.76, 0.62, 0.46];
cor_braco             = [0.15, 0.35, 0.60];
cor_quadro            = [0.25, 0.45, 0.35];
cor_pistao_cil        = [0.12, 0.12, 0.14];
cor_pistao_haste      = [0.80, 0.82, 0.85];
cor_pino              = [0.85, 0.65, 0.15];
cor_parafuso          = [0.28, 0.30, 0.34]; // Aço carbono escurecido classe 8.8
cor_aco_zincado       = [0.76, 0.78, 0.82]; // Arruelas e porcas zincadas
cor_bucha             = [0.72, 0.56, 0.24]; // Bucha de aço/latão usinada (destaque visual)
cor_tecnil            = [0.93, 0.92, 0.86]; // Arruelas de nylon/tecnil
cor_elg               = [0.10, 0.10, 0.12];
cor_alca              = [0.85, 0.25, 0.20];
cor_atuador_tubo      = [0.68, 0.72, 0.76]; // Alumínio anodizado do corpo do atuador
cor_atuador_motor     = [0.15, 0.17, 0.20]; // Carcaça preta do motor DC / caixa de redução
cor_adaptador_atuador = [0.90, 0.52, 0.12]; // Destaque visual laranja/âmbar nas peças parafusadas (sem solda)


