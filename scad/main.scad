// ============================================================================
// MONTAGEM PRINCIPAL — MESA PC + TORRE DESMONTÁVEL + PANTÓGRAFO TV 55"
// Abra este arquivo no OpenSCAD.
//   - Use o painel Customizer (Janela -> Customizer) para variar ângulos e cotas.
//   - Para animar automaticamente: marque usar_animacao = true e vá em
//     Ver -> Animar (FPS = 24, Passos = 120).
// ============================================================================

/* [Cinemática e Visualização] */
// Ativa varredura automática via Ver -> Animar ($t de 0 a 1)
usar_animacao = false;
// Ângulo dos braços do pantógrafo (+75 = Modo PC | -20 a -45 = Modo TV)
angulo_braco_manual = -45; // [-45:1:75]
// Ângulo mínimo da animação e cálculo do pistão no Modo TV
angulo_min_tv = -45; // [-45:5:-20]
// Furo de regulagem do pistão no braço superior (0=90mm, 1=105mm; entre-centros 15mm -> 4,5mm parede sólida)
pistao_furo_idx = 1; // [0:90 mm (Pistao mais forte / sem Soundbar), 1:105 mm (Padrao 500N -45 deg)]
// Posicionamento dos 3 monitores
cenario_monitores = 2; // [1:Cenário 1 (Recuado), 2:Cenário 2 (À frente da torre)]

mostrar_mesa = true;
mostrar_torre = true;
mostrar_pantografo = true;
// Exibir parafusos, buchas, arruelas, pistoes e suportes aparafusados (false = mostra furos abertos p/ medicao)
mostrar_ferragens = true;
mostrar_envelopes = true;
mostrar_fixacao_parede = true;
mostrar_teto = false;
pe_direito = 2650; // [2300:50:3200]

/* [Altura das Colunas Laterais e Posição da TV (Configuração Aprovada)] */
// Altura do pino inferior na coluna acima do tampo (torre_alt = pino_inf_z_rel + 300)
pino_inf_z_rel = 950;      // [800:10:1200]
// Deslocamento vertical do suporte ELG no quadro "H" (negativo desce a TV sem baixar os braços)
elg_z_offset = -140;       // [-350:10:60]
// Comprimento dos braços do pantógrafo (definido em 360 mm)
braco_len = 360;           // [340:10:420]
// Profundidade das sapatas sobre o tampo
sapata_prof = 400;         // [320:10:450]
// Margem da travessa inferior abaixo da Soundbar
quadro_drop_extra = 10;    // [0:5:60]
prateleira_pc_interna = true;

// Prolongamento do quadro "H" alinha a travessa inferior (20x20) à furação dos suportes "L" Samsung (sb_base_z + 15..35 mm)
quadro_drop = 410 - elg_z_offset - quadro_drop_extra;

// --- Carregamento dos módulos (escopo unificado para Customizer) ---
include <params.scad>
include <helpers.scad>
include <mesa_inferior.scad>
include <torre.scad>
include <pantografo.scad>
include <envelopes.scad>

// ============================================================================
// MONTAGEM 3D
// ============================================================================
if (mostrar_mesa)       mesa_inferior();
if (mostrar_torre)      torre_desmontavel();
if (mostrar_pantografo) pantografo_e_quadro();
if (mostrar_envelopes)  envelopes_colisao();

// ============================================================================
// RELATÓRIO DE TELEMETRIA E CHECAGEM DE COLISÕES (CONSOLE DO OPENSCAD)
// ============================================================================
// Posição real em Y da face frontal do monitor central (29") e das pontas dos laterais (24" a mon_lat_ang)
y_front_mon_central = mon_c_costas_y + mon_c_prof;
y_ponta_mon_lat     = (mon_c_costas_y + mon_c_prof / 2) + mon_lat_larg * sin(mon_lat_ang) + (mon_lat_prof / 2) * cos(mon_lat_ang);

// Checagem específica do braço inferior (X = ±542 mm) passando sobre o monitor vertical 24"
dx_mon_no_braco     = max(0, braco_x_centro - (mon_c_larg / 2 + 8));
y_mon_no_braco      = (mon_c_costas_y + mon_c_prof / 2) + (dx_mon_no_braco / cos(mon_lat_ang)) * sin(mon_lat_ang) + (mon_lat_prof / 2) * cos(mon_lat_ang);
z_braco_inf_em_mon  = (y_mon_no_braco <= pino_front_y)
    ? (pino_inf_z_rel + (y_mon_no_braco - pino_y) * tan(angulo_braco) - braco_h / 2)
    : (pino_inf_front_z - z_tampo - braco_h / 2);

sb_base_z_rel   = sb_base_z - z_tampo;
alca_base_z_rel = quadro_base_z - z_tampo;
tv_centro_z     = tv_base_z + tv_alt / 2;
folga_y_central = (pino_front_y - quadro_tubo_y / 2) - y_front_mon_central;
folga_y_lateral = (pino_front_y - quadro_tubo_y / 2) - y_ponta_mon_lat;

// Telemetria física do pistão (K = 1.30, massa suspensa realista = 34.1 kg)
f_mao_atual = forca_mao_para(angulo_braco, pistao_furo_dist);
f_mao_pc    = forca_mao_para(75, pistao_furo_dist);
f_mao_0     = forca_mao_para(0, pistao_furo_dist);
f_mao_tv    = forca_mao_para(angulo_min_tv, pistao_furo_dist);

echo("============================================================");
echo(str("CONFIG: Braco=", braco_len, " mm | PinoInf=", pino_inf_z_rel, " mm | ELG_off=", elg_z_offset, " mm | Torre=", torre_alt, " mm | Pinos=M", pino_art_d, " 8.8"));
echo(str("ANGULO BRACO: ", round(angulo_braco * 10) / 10, " deg | Pino frontal Y = ", round(pino_front_y), " mm"));
echo(str("ALTURAS (Z_rel tampo): Base Soundbar = ", round(sb_base_z_rel), " mm | Base Alca = ", round(alca_base_z_rel), " mm | Braco Inf sobre 24\" = ", round(z_braco_inf_em_mon), " mm"));
echo(str("TV (do piso): Base = ", round(tv_base_z), " mm | Centro = ", round(tv_centro_z), " mm | Topo = ", round(tv_topo_z), " mm (Pe-direito = ", pe_direito, " mm)"));
echo(str("PISTAO 2x", pistao_forca_nom, "N (furo ", pistao_furo_dist, " mm, base +", pistao_base_y_off, " mm): Atual = ", round(pistao_len_atual * 10) / 10, " mm | +75 deg = ", round(pistao_len_pc * 10) / 10, " mm | ", angulo_min_tv, " deg = ", round(pistao_len_tv * 10) / 10, " mm | Curso = ", round((pistao_len_pc - pistao_len_tv) * 10) / 10, " mm"));
echo(str("EQUILIBRIO NA ALCA (K=", pistao_k_prog, ", ", massa_suspensa, " kg): Atual = ", round(f_mao_atual * 10) / 10, " kgf | +75 deg = ", round(f_mao_pc * 10) / 10, " kgf | 0 deg = ", round(f_mao_0 * 10) / 10, " kgf | ", angulo_min_tv, " deg = ", round(f_mao_tv * 10) / 10, " kgf (+ sobe / - apoia no batente)"));
echo(str("FOLGA Y REAL: vs Central (Y=", round(y_front_mon_central), ") = ", round(folga_y_central), " mm | vs Pontas 24\" (Y=", round(y_ponta_mon_lat), ") = ", round(folga_y_lateral), " mm"));

if (z_braco_inf_em_mon < mon_lat_topo_z_rel) {
    echo(str("ALERTA COLISAO BRACO INFERIOR: Face inferior do braco (", round(z_braco_inf_em_mon), " mm) pega no topo do monitor 24\" (", mon_lat_topo_z_rel, " mm)!"));
}
if (alca_base_z_rel < mon_c_topo_z_rel && folga_y_central < 0) {
    echo(str("ALERTA COLISAO CENTRAL: Alca abaixo de ", mon_c_topo_z_rel, " mm com folga Y negativa (", round(folga_y_central), " mm)!"));
}
if (sb_base_z_rel < mon_lat_topo_z_rel && folga_y_lateral < 0) {
    echo(str("ALERTA COLISAO LATERAIS 24\": Soundbar abaixo de ", mon_lat_topo_z_rel, " mm com folga Y negativa (", round(folga_y_lateral), " mm)!"));
}
if (sb_base_z_rel < 40) {
    echo(str("ALERTA TAMPO: Soundbar muito proxima ou colidindo com o tampo/teclado (Z_rel = ", round(sb_base_z_rel), " mm)!"));
}
if (pistao_len_tv < pistao_fechado_ref + 3 || pistao_len_pc > pistao_aberto_ref - 3) {
    echo(str("ALERTA PISTAO: Folga de fim de curso insuficiente (ref ", pistao_fechado_ref, "..", pistao_aberto_ref, " mm) — ajustar pistao_furo_idx!"));
}
if (tv_topo_z > pe_direito - 30) {
    echo("ALERTA TETO: Topo da TV muito proximo ou colidindo com o pe-direito!");
}
echo("============================================================");

