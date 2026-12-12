// ============================================================================
// SUBCONJUNTO 3.3 e 3.4: PANTÓGRAFO DUPLO + PISTÕES A GÁS + QUADRO "H" + ELG
// ============================================================================
// (Incluído a partir de main.scad)

module pantografo_e_quadro() {
    hx = mesa_larg / 2;
    x_col_in = hx - col_x;               // 555 mm (face interna da coluna)
    hx_quadro = quadro_larg / 2;         // 529 mm (face externa do quadro "H")
    x_braco_out = braco_x_centro + braco_w / 2; // 552 mm
    x_braco_in  = braco_x_centro - braco_w / 2; // 532 mm

    // --- 4 BRAÇOS DO PANTÓGRAFO (METALON 30x20 mm EM PÉ, CHAPA 16 RECOMENDADA) ---
    espelhar_x() {
        p_inf_tras = [braco_x_centro, pino_y, pino_inf_traseiro_z];
        p_inf_fren = [braco_x_centro, pino_front_y, pino_inf_front_z];
        p_sup_tras = [braco_x_centro, pino_y, pino_sup_traseiro_z];
        p_sup_fren = [braco_x_centro, pino_front_y, pino_sup_front_z];

        color(cor_braco) {
            // Braço inferior
            tubo_entre(p_inf_tras, p_inf_fren, braco_w, braco_h, extra = braco_ponta_extra);
            // Braço superior
            tubo_entre(p_sup_tras, p_sup_fren, braco_w, braco_h, extra = braco_ponta_extra);
        }

        // --- 8 ARTICULAÇÕES REALISTAS: BUCHAS SOLDADAS + ARRUELAS TECNIL + M10 8.8 + PARLOCK ---
        // Pinos traseiros (Coluna [555..575] <-> Arruela Tecnil [552..555] <-> Braço [532..552])
        for (zp = [pino_inf_traseiro_z, pino_sup_traseiro_z]) {
            // Bucha interna soldada no braço
            bucha_tubular([x_braco_in, pino_y, zp], [x_braco_out, pino_y, zp],
                          d_ext = bucha_art_d_ext, d_int = pino_art_d + 0.3, saliencia = 0.6);
            // Arruela de deslize em Nylon/Tecnil (3 mm) entre coluna e braço
            arruela_tecnil([x_braco_out, pino_y, zp], [x_col_in, pino_y, zp],
                           d_ext = 24, d_int = pino_art_d + 0.3);
            // Parafuso M10x70 classe 8.8 (corpo liso) + arruelas + porca parlock
            parafuso_sextavado([hx, pino_y, zp], [x_braco_in, pino_y, zp], d = pino_art_d);
        }

        // Pinos frontais (Braço [532..552] <-> Arruela Tecnil [529..532] <-> Quadro "H" [509..529])
        for (zp = [pino_inf_front_z, pino_sup_front_z]) {
            // Bucha interna soldada na ponta frontal do braço
            bucha_tubular([x_braco_in, pino_front_y, zp], [x_braco_out, pino_front_y, zp],
                          d_ext = bucha_art_d_ext, d_int = pino_art_d + 0.3, saliencia = 0.6);
            // Arruela de deslize em Nylon/Tecnil (3 mm) entre braço e quadro "H"
            arruela_tecnil([hx_quadro, pino_front_y, zp], [x_braco_in, pino_front_y, zp],
                           d_ext = 24, d_int = pino_art_d + 0.3);
            // Bucha interna soldada no montante do quadro "H"
            bucha_tubular([hx_quadro - quadro_tubo_x, pino_front_y, zp], [hx_quadro, pino_front_y, zp],
                          d_ext = bucha_art_d_ext, d_int = pino_art_d + 0.3, saliencia = 0.6);
            // Parafuso M10x70 classe 8.8 (corpo liso) + arruelas + porca parlock
            parafuso_sextavado([x_braco_out, pino_front_y, zp],
                               [hx_quadro - quadro_tubo_x, pino_front_y, zp], d = pino_art_d);
        }

        // --- BATENTE DE BORRACHA INFERIOR (CONTATO TANGENTE EXATO EM angulo_min_tv = -45°) ---
        s_bat_inf = 55;
        n_bat_inf = [0, sin(angulo_min_tv), -cos(angulo_min_tv)]; // perpendicular para baixo-trás
        p_cont_inf = [
            braco_x_centro,
            pino_y + s_bat_inf * cos(angulo_min_tv) + (braco_h / 2) * sin(angulo_min_tv),
            pino_inf_traseiro_z + s_bat_inf * sin(angulo_min_tv) - (braco_h / 2) * cos(angulo_min_tv)
        ];
        batente_borracha_realista(p_cont_inf, n_bat_inf, d = 20, h_borr = 12);
        // Chapa suporte soldada na coluna dianteira apoiando a base do batente inferior
        p_base_inf = p_cont_inf + n_bat_inf * 14;
        color(cor_metal_30x20) {
            hull() {
                translate(p_base_inf) cube([18, 6, 6], center = true);
                translate([x_col_in - 2, pino_y + 10, p_base_inf[2] - 12]) cube([4, 24, 28], center = true);
            }
        }

        // --- BATENTE DE BORRACHA SUPERIOR (CONTATO TANGENTE EXATO EM +75° MODO PC) ---
        s_bat_sup = 38;
        n_bat_sup = [0, -sin(75), cos(75)]; // perpendicular para cima-trás
        p_cont_sup = [
            braco_x_centro,
            pino_y + s_bat_sup * cos(75) - (braco_h / 2) * sin(75),
            pino_sup_traseiro_z + s_bat_sup * sin(75) + (braco_h / 2) * cos(75)
        ];
        batente_borracha_realista(p_cont_sup, n_bat_sup, d = 20, h_borr = 12);
        // Chapa suporte soldada no topo/traseira da coluna dianteira apoiando o batente superior
        p_base_sup = p_cont_sup + n_bat_sup * 14;
        color(cor_metal_30x20) {
            hull() {
                translate(p_base_sup) cube([18, 6, 6], center = true);
                translate([x_col_in - 2, pino_y - 12, pino_sup_traseiro_z + 36]) cube([4, 22, 24], center = true);
            }
        }

        // --- PINO TRAVA RÁPIDA DE SEGURANÇA Ø10 mm (MODO PC +75°, ALTURA ERGONÔMICA NO BRAÇO INFERIOR) ---
        // Fica em Z = 1713 mm do piso (altura dos ombros/olhos) e entra 1.5 mm ABAIXO do braço inferior em +75°.
        // A orelha guia fica no plano X da coluna (555..575): zero interferência com braço ou pistão!
        s_trava = 55;
        d_trava = 10;
        y_trava = pino_y + s_trava * cos(75) + (braco_h / 2 + d_trava / 2 + 1.5) * sin(75);
        z_trava = pino_inf_traseiro_z + s_trava * sin(75) - (braco_h / 2 + d_trava / 2 + 1.5) * cos(75);

        // Orelha guia em chapa 5 mm + bucha soldada na face frontal da coluna dianteira
        color(cor_metal_30x20) {
            caixa(x_col_in, torre_prof - 2, z_trava - 13, col_x, (y_trava + 14) - (torre_prof - 2), 26);
        }
        bucha_tubular([x_col_in, y_trava, z_trava], [hx, y_trava, z_trava],
                      d_ext = 16, d_int = d_trava + 0.4, saliencia = 1.0);
        // Quando em Modo PC (>= 73°), pino entra travando sob o braço; abaixando, fica recuado na bucha
        if (angulo_braco >= 73) {
            pino_trava_rapida_realista(hx + 2, x_braco_in - 6, y_trava, z_trava, d = d_trava);
        } else {
            pino_trava_rapida_realista(hx + 28, x_col_in + 2, y_trava, z_trava, d = d_trava);
        }

        // ====================================================================
        // ANCORAGEM INFERIOR DO PISTÃO (+110 mm, NERVURADA, CLEVIS DUPLO CISALHAMENTO)
        // ====================================================================
        z_p_base = z_tampo + pistao_base_z_rel;
        p_pist_base = [pistao_x_centro, pistao_base_y, z_p_base];

        color(cor_metal_30x20) {
            // Chapa de reforço lateral (4 mm) soldada na face externa da coluna dianteira
            caixa(hx, torre_prof - col_y, z_p_base - 80, 4, col_y, 105);
            // Braço estrutural horizontal (tubo 20x30 ou chapa fechada) avançando até a clevis em Y=250
            caixa(hx + 4, torre_prof - col_y, z_p_base - 15,
                  (pistao_x_centro + 12) - (hx + 4), (pistao_base_y - 16) - (torre_prof - col_y), 30);
            // Nervura triangular (gusset 4 mm) sob a orelha: absorve os ~55 N·m sem fletir a coluna!
            // Fundo da nervura em Z_rel = 740 mm (50 mm acima do monitor 24" em Z_rel = 690 mm)
            nervura_yz(hx + 16,
                       [torre_prof, z_p_base - 15],
                       [pistao_base_y - 18, z_p_base - 15],
                       [torre_prof, z_p_base - 80], esp = 5);
            // Clevis (suporte em "U" de duplo cisalhamento, chapa 4 mm) abraçando o olhal inferior do pistão
            clevis_pistao_x(pistao_x_centro, pistao_base_y, z_p_base,
                            vao_x = 16, esp_chapa = 4, r_orelha = 13, d_furo = 10,
                            comp_base = 16, dir_base_y = -1);
        }
        // Parafuso M10 8.8 + parlock em duplo cisalhamento no olhal inferior do pistão
        parafuso_sextavado([pistao_x_centro + 12, pistao_base_y, z_p_base],
                           [pistao_x_centro - 12, pistao_base_y, z_p_base], d = 10);

        // ====================================================================
        // ANCORAGEM SUPERIOR NO BRAÇO SUPERIOR (CHAPA SADDLE 3 FUROS + TOCO NERVURADO + CLEVIS)
        // ====================================================================
        p_pist_topo = [
            pistao_x_centro,
            pino_y + pistao_furo_dist * cos(angulo_braco),
            pino_sup_traseiro_z + pistao_furo_dist * sin(angulo_braco)
        ];

        // Chapa de reforço lateral (4 mm) soldada ao longo do braço superior (cobrindo os 3 furos 95/105/115)
        p_sad_1 = [x_braco_out + 2, pino_y + 78 * cos(angulo_braco), pino_sup_traseiro_z + 78 * sin(angulo_braco)];
        p_sad_2 = [x_braco_out + 2, pino_y + 132 * cos(angulo_braco), pino_sup_traseiro_z + 132 * sin(angulo_braco)];
        color(cor_metal_30x20) {
            tubo_entre(p_sad_1, p_sad_2, 4, braco_h + 2);
        }
        // Marcadores visuais dos 3 furos de regulagem (95, 105, 115 mm) na chapa de reforço
        for (rf = pistao_furos) {
            pf = [x_braco_out + 2, pino_y + rf * cos(angulo_braco), pino_sup_traseiro_z + rf * sin(angulo_braco)];
            color([0.08, 0.08, 0.10])
                cilindro_entre([x_braco_out - 0.5, pf[1], pf[2]], [x_braco_out + 4.5, pf[1], pf[2]], 8, fn = 14);
        }

        // Toco estrutural 20x24 + nervura de reforço saindo da chapa saddle até a clevis externa (X = 585)
        color(cor_braco) {
            tubo_entre(
                [x_braco_out + 3, p_pist_topo[1], p_pist_topo[2]],
                [pistao_x_centro - 12, p_pist_topo[1], p_pist_topo[2]],
                22, 22
            );
            // Nervura triangular horizontal (plano X-Z) reduzindo tensão na solda do toco
            nervura_xz(p_pist_topo[1],
                       [x_braco_out + 3, p_pist_topo[2] - 11],
                       [pistao_x_centro - 14, p_pist_topo[2] - 11],
                       [x_braco_out + 3, p_pist_topo[2] - 26], esp = 4);
        }
        // Clevis (suporte em "U" de duplo cisalhamento) na ponta do toco abraçando o olhal superior do pistão
        color(cor_metal_30x20) {
            // Duas abas paralelas em Y-Z ligadas ao toco
            for (sx = [-1, 1]) {
                x_aba = pistao_x_centro + sx * 10; // vão interno = 16 mm, chapa 4 mm (centros em ±10)
                translate([x_aba - 2, p_pist_topo[1], p_pist_topo[2]])
                    rotate([0, 90, 0])
                        difference() {
                            cylinder(h = 4, r = 13, $fn = 20);
                            translate([0, 0, -1]) cylinder(h = 6, d = 10, $fn = 18);
                        }
            }
            // Ponte superior fechando o "U" da clevis (acima do olhal, sem interferir na rotação do pistão)
            caixa(pistao_x_centro - 12, p_pist_topo[1] - 11, p_pist_topo[2] + 11, 24, 22, 4);
        }
        // Parafuso M10 8.8 + parlock em duplo cisalhamento no olhal superior do pistão
        parafuso_sextavado([pistao_x_centro + 12, p_pist_topo[1], p_pist_topo[2]],
                           [pistao_x_centro - 12, p_pist_topo[1], p_pist_topo[2]], d = 10);

        // ====================================================================
        // PISTÃO A GÁS REALISTA (500 mm ABERTO / 300 mm FECHADO, 480-500 N)
        // Montagem correta: cilindro em cima, haste cromada para baixo (lubrifica retentor)
        // ====================================================================
        v_p = p_pist_topo - p_pist_base;
        L_p = norm(v_p);
        u_p = v_p / L_p;
        olhal_off = 14;                         // Distância do centro do olhal ao fim do tubo/haste
        p_olh_sup_fim = p_pist_topo - u_p * olhal_off;
        p_olh_inf_fim = p_pist_base + u_p * olhal_off;
        cil_len = min(230, L_p - 2 * olhal_off - 16);
        p_selo = p_olh_sup_fim - u_p * cil_len;

        // Olhais com buchas nas duas extremidades
        olhal_pistao(p_pist_topo, d_ext = 20, d_furo = 10, esp = 14);
        olhal_pistao(p_pist_base, d_ext = 20, d_furo = 10, esp = 14);
        // Corpo do cilindro preto + colar do retentor raspador + haste cromada
        color(cor_pistao_cil) {
            cilindro_entre(p_selo, p_olh_sup_fim, pistao_cil_d, fn = 24);
            cilindro_entre(p_selo - u_p * 8, p_selo, pistao_cil_d + 2, fn = 24);
        }
        color(cor_pistao_haste)
            cilindro_entre(p_olh_inf_fim, p_selo - u_p * 8, pistao_haste_d, fn = 20);
    }

    // --- BARRA SINCRONIZADORA (20x20 mm, 1064 mm) UNINDO OS 2 BRAÇOS SUPERIORES ---
    // Impede qualquer torção ou descida torta mesmo puxando com uma mão só
    y_sync = pino_y + (braco_len / 2) * cos(angulo_braco);
    z_sync = pino_sup_traseiro_z + (braco_len / 2) * sin(angulo_braco);
    color(cor_braco)
        caixa_cx(y_sync - tubo_20 / 2, z_sync - tubo_20 / 2,
                 2 * x_braco_in, tubo_20, tubo_20);

    // --- QUADRO FRONTAL MÓVEL ("H" RÍGIDO) ---
    y_q0 = pino_front_y - quadro_tubo_y / 2;

    // Montantes verticais (20x20 mm) e travessas superior/inferior (20x20 mm)
    color(cor_quadro) {
        espelhar_x() {
            caixa(hx_quadro - quadro_tubo_x, y_q0, quadro_base_z,
                  quadro_tubo_x, quadro_tubo_y,
                  (pino_sup_front_z + 25) - quadro_base_z);
        }
        // Travessa superior (20x20 mm) unindo os pinos superiores
        caixa_cx(y_q0, pino_sup_front_z - 10, quadro_larg - 2 * quadro_tubo_x, quadro_tubo_y, 20);
        // Travessa inferior (20x20 mm) alinhada à furação dos suportes "L" Samsung da Soundbar
        caixa_cx(y_q0, quadro_base_z, quadro_larg - 2 * quadro_tubo_x, quadro_tubo_y, 20);
    }

    // Travessa intermediária PRINCIPAL em 30x20 mm em pé (recebe suporte ELG)
    color(cor_metal_30x20) {
        caixa_cx(y_q0, elg_eixo_z - 15, quadro_larg - 2 * quadro_tubo_x, quadro_tubo_y, 30);
        // Reforço secundário 20x20 logo abaixo (evita giro do suporte ELG)
        caixa_cx(y_q0, elg_eixo_z - 65, quadro_larg - 2 * quadro_tubo_x, quadro_tubo_y, 20);
    }

    // --- SUPORTE FIXO ULTRA-SLIM ELG (445 x 120 x 30 mm) + 4 PARAFUSOS M6 PASSANTES ---
    color(cor_elg) {
        // Chapa horizontal principal aparafusada nas travessas do quadro "H"
        caixa_cx(quadro_front_y, elg_eixo_z - elg_alt / 2, elg_larg, 16, elg_alt);
        // 2 trilhos verticais de engate rápido (VESA 300x200 mm)
        espelhar_x() {
            caixa(150 - 15, quadro_front_y + 16, elg_eixo_z - 220, 30, elg_esp - 16, 300);
        }
    }
    // 4 Parafusos M6x45 passantes prendendo a chapa ELG nas duas travessas do quadro "H"
    espelhar_x() {
        for (z_elg_p = [elg_eixo_z, elg_eixo_z - 55]) {
            parafuso_sextavado([180, quadro_front_y + 16, z_elg_p],
                               [180, y_q0, z_elg_p], d = 6);
        }
    }

    // --- 2 SUPORTES EM "L" ORIGINAIS SAMSUNG PARA SOUNDBAR + PARAFUSOS M6 + APOIO BORRACHA ---
    espelhar_x() {
        x_sb = sb_suporte_dist / 2;
        color(cor_elg) {
            // Aba vertical fixada na travessa inferior do quadro "H"
            caixa(x_sb - 18, quadro_front_y, sb_base_z - 4, 36, 4, 60);
            // Aba horizontal de apoio sob a Soundbar
            caixa(x_sb - 18, quadro_front_y, sb_base_z - 4, 36, 110, 4);
        }
        // Pad de borracha antivibração sobre a aba horizontal
        color([0.12, 0.12, 0.13])
            caixa(x_sb - 15, quadro_front_y + 12, sb_base_z, 30, 88, 2);
        // Parafuso M6 passante fixando o suporte "L" na travessa inferior do quadro "H"
        parafuso_sextavado([x_sb, quadro_front_y + 4, quadro_base_z + 10],
                           [x_sb, y_q0, quadro_base_z + 10], d = 6);
    }

    // --- 2 ALÇAS LATERAIS INFERIORES (LOGO ATRÁS DAS PONTAS DA SOUNDBAR) ---
    color(cor_alca) {
        espelhar_x() {
            x_in  = hx_quadro;
            x_out = hx_quadro + alca_lat_proj_x;
            y_a   = pino_front_y;
            z_a1  = quadro_base_z + 10;
            z_a2  = quadro_base_z + 10 + alca_lat_alt;

            // Hastes horizontais saindo do montante lateral do quadro "H"
            cilindro_entre([x_in, y_a, z_a1], [x_out, y_a, z_a1], alca_d);
            cilindro_entre([x_in, y_a, z_a2], [x_out, y_a, z_a2], alca_d);
            // Barra vertical de pega lateral (130 mm)
            cilindro_entre([x_out, y_a, z_a1], [x_out, y_a, z_a2], alca_d);
        }
    }
}


