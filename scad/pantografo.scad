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

        // Braços com furos reais Ø13,0 mm nas duas pontas (entre-centros 360 mm, 22 mm das extremidades)
        color(cor_braco) {
            difference() {
                union() {
                    // Braço inferior
                    tubo_entre(p_inf_tras, p_inf_fren, braco_w, braco_h, extra = braco_ponta_extra);
                    // Braço superior
                    tubo_entre(p_sup_tras, p_sup_fren, braco_w, braco_h, extra = braco_ponta_extra);
                }
                for (zp = [pino_inf_traseiro_z, pino_sup_traseiro_z]) {
                    cilindro_entre([x_braco_in - 2, pino_y, zp], [x_braco_out + 2, pino_y, zp], furo_bucha_art_d, fn = 24);
                }
                for (zp = [pino_inf_front_z, pino_sup_front_z]) {
                    cilindro_entre([x_braco_in - 2, pino_front_y, zp], [x_braco_out + 2, pino_front_y, zp], furo_bucha_art_d, fn = 24);
                }
            }
        }

        // --- 8 ARTICULAÇÕES REALISTAS: BUCHAS SOLDADAS + ARRUELAS TECNIL + M10 8.8 + PARLOCK ---
        if (mostrar_ferragens) {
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
        }

        // --- BATENTE DE BORRACHA INFERIOR (CONTATO TANGENTE EXATO EM angulo_min_tv = -45°) ---
        s_bat_inf = 55;
        n_bat_inf = [0, sin(angulo_min_tv), -cos(angulo_min_tv)]; // perpendicular para baixo-trás
        p_cont_inf = [
            braco_x_centro,
            pino_y + s_bat_inf * cos(angulo_min_tv) + (braco_h / 2) * sin(angulo_min_tv),
            pino_inf_traseiro_z + s_bat_inf * sin(angulo_min_tv) - (braco_h / 2) * cos(angulo_min_tv)
        ];
        if (mostrar_ferragens) {
            batente_borracha_realista(p_cont_inf, n_bat_inf, d = 20, h_borr = 12);
        }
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
        if (mostrar_ferragens) {
            batente_borracha_realista(p_cont_sup, n_bat_sup, d = 20, h_borr = 12);
        }
        // Chapa suporte soldada no topo/traseira da coluna dianteira apoiando o batente superior
        p_base_sup = p_cont_sup + n_bat_sup * 14;
        color(cor_metal_30x20) {
            hull() {
                translate(p_base_sup) cube([18, 6, 6], center = true);
                translate([x_col_in - 2, pino_y - 12, pino_sup_traseiro_z + 36]) cube([4, 22, 24], center = true);
            }
        }

        // --- PINO TRAVA RÁPIDA DE SEGURANÇA Ø10 mm (MODO PC +75°, ALTURA ERGONÔMICA NO BRAÇO INFERIOR) ---
        // Fica em Z = 1712,6 mm do piso (Y = 175 mm, 20 mm à frente da coluna) e entra 1,5 mm ABAIXO do braço em +75°.
        // A orelha guia fica no plano X da coluna (555..575): zero interferência com braço ou pistão!
        s_trava = 55;
        d_trava = 10;
        y_trava = pino_y + s_trava * cos(75) + (braco_h / 2 + d_trava / 2 + 1.5) * sin(75);
        z_trava = pino_inf_traseiro_z + s_trava * sin(75) - (braco_h / 2 + d_trava / 2 + 1.5) * cos(75);

        // Orelha guia em chapa soldada na face frontal da coluna dianteira com furo real Ø16,2 mm p/ bucha guia
        color(cor_metal_30x20) {
            difference() {
                caixa(x_col_in, torre_prof - 2, z_trava - 13, col_x, (y_trava + 14) - (torre_prof - 2), 26);
                cilindro_entre([x_col_in - 2, y_trava, z_trava], [hx + 2, y_trava, z_trava], furo_trava_bucha_d, fn = 24);
            }
        }
        if (mostrar_ferragens) {
            bucha_tubular([x_col_in, y_trava, z_trava], [hx, y_trava, z_trava],
                          d_ext = 16, d_int = d_trava + 0.4, saliencia = 1.0);
            // Quando em Modo PC (>= 73°), pino entra travando sob o braço; abaixando, fica recuado na bucha
            if (angulo_braco >= 73) {
                pino_trava_rapida_realista(hx + 2, x_braco_in - 6, y_trava, z_trava, d = d_trava);
            } else {
                pino_trava_rapida_realista(hx + 28, x_col_in + 2, y_trava, z_trava, d = d_trava);
            }
        }

        // ====================================================================
        // ANCORAGEM INFERIOR DO PISTÃO EM CHAPA LAMINADA 1 1/4" x 1/4" (31,75 x 6,35 mm)
        // Aba interna soldada rente à face externa da coluna (X = 575..581,35 mm),
        // vão interno 16 mm, aba externa em X = 597,35..603,70 mm + mão francesa inferior.
        // ====================================================================
        z_p_base = z_tampo + pistao_base_z_rel;
        p_pist_base = [pistao_x_centro, pistao_base_y, z_p_base];
        x_cl_in0  = pistao_x_centro - clevis_vao_x / 2 - chapa_pistao_esp; // 575,00 mm (face externa da coluna)
        x_cl_out0 = pistao_x_centro + clevis_vao_x / 2;                     // 597,35 mm
        y_cl_frente = pistao_base_y + 16;                                   // 266 mm (16 mm além do centro do furo)
        y_cl_tras_ext = pistao_base_y - 40;                                 // 210 mm (aba externa de 56 mm)

        color(cor_metal_30x20) {
            // Peça 1: Braço/aba interna em barra chata 31,75 x 6,35 mm (L = 141 mm: Y = 125..266 mm)
            difference() {
                caixa(x_cl_in0, torre_prof - col_y, z_p_base - chapa_pistao_larg / 2,
                      chapa_pistao_esp, y_cl_frente - (torre_prof - col_y), chapa_pistao_larg);
                translate([x_cl_in0 - 1, pistao_base_y, z_p_base])
                    rotate([0, 90, 0]) cylinder(h = chapa_pistao_esp + 2, d = furo_pistao_d, $fn = 24);
            }
            // Peça 2: Aba externa da clevis em barra chata 31,75 x 6,35 mm (L = 56 mm: Y = 210..266 mm)
            difference() {
                caixa(x_cl_out0, y_cl_tras_ext, z_p_base - chapa_pistao_larg / 2,
                      chapa_pistao_esp, y_cl_frente - y_cl_tras_ext, chapa_pistao_larg);
                translate([x_cl_out0 - 1, pistao_base_y, z_p_base])
                    rotate([0, 90, 0]) cylinder(h = chapa_pistao_esp + 2, d = furo_pistao_d, $fn = 24);
            }
            // Peça 3: Fechamento traseiro do "U" em barra chata 31,75 x 6,35 mm (L = 16 mm entre as abas)
            caixa(x_cl_in0 + chapa_pistao_esp, y_cl_tras_ext, z_p_base - chapa_pistao_larg / 2,
                  clevis_vao_x, chapa_pistao_esp, chapa_pistao_larg);

            // Peça 4: Mão francesa diagonal em barra chata 31,75 x 6,35 mm (L ≈ 105 mm, pontas chanfradas)
            // Sai da face frontal da coluna (Z_rel = 740 mm, 50 mm acima do monitor 24") até sob o braço interno
            intersection() {
                tubo_entre([x_cl_in0 + chapa_pistao_esp / 2, torre_prof - 15, z_p_base - 80 - 15],
                           [x_cl_in0 + chapa_pistao_esp / 2, pistao_base_y - 22 + 15, z_p_base - chapa_pistao_larg / 2 + 15],
                           chapa_pistao_esp, chapa_pistao_larg);
                caixa(x_cl_in0 - 1, torre_prof, z_p_base - 95,
                      chapa_pistao_esp + 2, pistao_base_y - torre_prof, 95 - chapa_pistao_larg / 2);
            }
        }
        if (mostrar_ferragens) {
            // Parafuso M10 8.8 + parlock em duplo cisalhamento no olhal inferior do pistão
            parafuso_sextavado([x_cl_out0 + chapa_pistao_esp, pistao_base_y, z_p_base],
                               [x_cl_in0, pistao_base_y, z_p_base], d = 10);
        }

        // ====================================================================
        // ANCORAGEM SUPERIOR NO BRAÇO SUPERIOR EM CHAPA LAMINADA 1 1/4" x 1/4" (31,75 x 6,35 mm)
        // Clevis 2 furos funcional (90 / 105 mm, entre-centros 15 mm -> 4,5 mm parede sólida):
        //   - Ponte superior deitada no topo do braço (apoia nos 20 mm do metalon 30x20!)
        //   - 2 abas paralelas 31,75 x 6,35 mm (L = 53 mm) com furos Ø10,5 mm em 90 e 105 mm
        //   - 2 nervuras verticais de travamento (31,75 x 6,35 mm, L = 23 mm) nas extremidades
        // ====================================================================
        p_pist_topo = [
            pistao_x_centro,
            pino_y + pistao_furo_dist * cos(angulo_braco),
            pino_sup_traseiro_z + pistao_furo_dist * sin(angulo_braco)
        ];

        dx_cl_in0  = x_cl_in0 - x_braco_out;  // 23,00 mm (vão livre entre face externa do braço 552 e aba interna 575)
        dx_cl_out0 = x_cl_out0 - x_braco_out; // 45,35 mm
        dx_cl_ext  = dx_cl_out0 + chapa_pistao_esp; // 51,70 mm (face externa total em X = 603,70 mm)
        u_clev_ini = 71;
        u_clev_fim = 124; // L = 53 mm (folga >= 19 mm da coluna em +75°)
        u_ponte_c  = (pistao_furos[0] + pistao_furos[1]) / 2; // 97,5 mm

        translate([x_braco_out, pino_y, pino_sup_traseiro_z])
            rotate([angulo_braco, 0, 0]) {
                color(cor_metal_30x20) {
                    // Peça 1: Ponte superior em barra chata 31,75 x 6,35 mm DEITADA sobre o topo do braço
                    // Vai da face interna do braço (-20 mm = X 532) até a face externa da clevis (X 603,70) -> L = 71,7 mm
                    caixa(-braco_w, u_ponte_c - chapa_pistao_larg / 2, braco_h / 2,
                          braco_w + dx_cl_ext, chapa_pistao_larg, chapa_pistao_esp);

                    // Peças 2 e 3: 2 Nervuras verticais de extremidade em barra chata 31,75 x 6,35 mm (L = 23 mm)
                    // Soldadas entre a face externa do braço (x=0) e a aba interna (x=23), deixando 40,3 mm livres p/ chave 17 mm
                    caixa(0, u_clev_ini, braco_h / 2 - chapa_pistao_larg,
                          dx_cl_in0, chapa_pistao_esp, chapa_pistao_larg);
                    caixa(0, u_clev_fim - chapa_pistao_esp, braco_h / 2 - chapa_pistao_larg,
                          dx_cl_in0, chapa_pistao_esp, chapa_pistao_larg);

                    // Peças 4 e 5: 2 Abas paralelas da clevis em barra chata 31,75 x 6,35 mm (L = 53 mm)
                    // Encostam sob a ponte superior (Z_local = +15 mm) e têm 2 furos reais Ø10,5 mm em 90 e 105 mm
                    for (x_aba_ini = [dx_cl_in0, dx_cl_out0]) {
                        difference() {
                            caixa(x_aba_ini, u_clev_ini, braco_h / 2 - chapa_pistao_larg,
                                  chapa_pistao_esp, u_clev_fim - u_clev_ini, chapa_pistao_larg);
                            for (rf = pistao_furos) {
                                translate([x_aba_ini - 1, rf, 0])
                                    rotate([0, 90, 0])
                                        cylinder(h = chapa_pistao_esp + 2, d = furo_pistao_d, $fn = 24);
                            }
                        }
                    }
                }
            }

        if (mostrar_ferragens) {
            // Parafuso M10 8.8 + parlock em duplo cisalhamento no furo ativo do pistão
            // Cabeça do parafuso pelo lado interno (cabeça baixa = 8,5 mm, folga ampla nos 23 mm livres) e porca por fora
            parafuso_sextavado([x_cl_in0, p_pist_topo[1], p_pist_topo[2]],
                               [x_cl_out0 + chapa_pistao_esp, p_pist_topo[1], p_pist_topo[2]], d = 10);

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
    }

    // --- BARRA SINCRONIZADORA (20x20 mm, 1064 mm) UNINDO OS 2 BRAÇOS SUPERIORES ---
    // Impede qualquer torção ou descida torta mesmo puxando com uma mão só
    y_sync = pino_y + (braco_len / 2) * cos(angulo_braco);
    z_sync = pino_sup_traseiro_z + (braco_len / 2) * sin(angulo_braco);
    color(cor_braco)
        caixa_cx(y_sync - tubo_20 / 2, z_sync - tubo_20 / 2,
                 2 * x_braco_in, tubo_20, tubo_20);

    // --- QUADRO FRONTAL MÓVEL ("H" RÍGIDO — MONTANTES +50 mm ACIMA DO PIVÔ SUPERIOR) ---
    y_q0 = pino_front_y - quadro_tubo_y / 2;
    z_quadro_topo = pino_sup_front_z + quadro_topo_extra; // +75 mm acima do pivô superior (L montante = 865 mm)

    // Montantes verticais (20x20 mm, L = 865 mm) e travessas superior/inferior (20x20 mm)
    color(cor_quadro) {
        espelhar_x() {
            // Montante vertical com furos reais Ø13,0 mm nos pinos frontais (540 mm e 790 mm da base; 75 mm do topo)
            difference() {
                caixa(hx_quadro - quadro_tubo_x, y_q0, quadro_base_z,
                      quadro_tubo_x, quadro_tubo_y,
                      z_quadro_topo - quadro_base_z);
                for (zp = [pino_inf_front_z, pino_sup_front_z]) {
                    cilindro_entre([hx_quadro - quadro_tubo_x - 2, pino_front_y, zp],
                                   [hx_quadro + 2, pino_front_y, zp], furo_bucha_art_d, fn = 24);
                }
            }
        }
        // Travessa superior (20x20 mm) elevada rente ao topo dos montantes (55 mm livre acima do eixo do pivô M10!)
        caixa_cx(y_q0, z_quadro_topo - 20, quadro_larg - 2 * quadro_tubo_x, quadro_tubo_y, 20);
        // Travessa inferior (20x20 mm) com 2 furos passantes Ø6,5 mm (X = ±350 mm) p/ suportes "L" Samsung
        difference() {
            caixa_cx(y_q0, quadro_base_z, quadro_larg - 2 * quadro_tubo_x, quadro_tubo_y, 20);
            espelhar_x() {
                cilindro_entre([sb_suporte_dist / 2, y_q0 - 2, quadro_base_z + 10],
                               [sb_suporte_dist / 2, quadro_front_y + 2, quadro_base_z + 10], furo_m6_d, fn = 20);
            }
        }
    }

    // Travessas intermediárias do suporte ELG E600: 2 tubos 20x20 mm (entre-eixos 45 mm: elg_eixo_z ± 22,5 mm)
    // unidos por 3 pedaços verticais de 20x20 mm (L = 25 mm, em X = 0 e ±330 mm -> viga composta ~9,6x mais rígida!)
    // com 4 furos passantes Ø6,5 mm em X = ±250 mm (entre-eixos 500 mm)
    z_elg_sup = elg_eixo_z + elg_furo_dz / 2;
    z_elg_inf = elg_eixo_z - elg_furo_dz / 2;
    elg_vao_vert = elg_furo_dz - tubo_20; // 25 mm livres entre as duas barras 20x20

    color(cor_quadro) {
        difference() {
            union() {
                // Barra superior do ELG em metalon 20x20 mm
                caixa_cx(y_q0, z_elg_sup - tubo_20 / 2, quadro_larg - 2 * quadro_tubo_x, quadro_tubo_y, tubo_20);
                // Barra inferior do ELG em metalon 20x20 mm
                caixa_cx(y_q0, z_elg_inf - tubo_20 / 2, quadro_larg - 2 * quadro_tubo_x, quadro_tubo_y, tubo_20);
                // 3 pedaços verticais 20x20 mm (L = 25 mm) soldando/unindo as duas barras (em X = 0 e ±330 mm)
                for (xu = elg_uniao_x) {
                    caixa(xu - tubo_20 / 2, y_q0, z_elg_inf + tubo_20 / 2,
                          tubo_20, quadro_tubo_y, elg_vao_vert);
                }
            }
            espelhar_x() {
                for (z_elg_p = [z_elg_sup, z_elg_inf]) {
                    cilindro_entre([elg_furo_dx / 2, y_q0 - 2, z_elg_p],
                                   [elg_furo_dx / 2, quadro_front_y + 2, z_elg_p], furo_m6_d, fn = 20);
                }
            }
        }
    }

    if (mostrar_ferragens) {
        // --- SUPORTE FIXO ELG E600 (700 x 113 x 29 mm, hastes 430 mm) + 4 PARAFUSOS M6 PASSANTES ---
        color(cor_elg) {
            // Chapa metálica horizontal principal (630 x 113 mm) + 2 ponteiras laterais (35 x 121 mm) -> total 700 mm
            caixa_cx(quadro_front_y, elg_eixo_z - elg_alt / 2, elg_larg - 70, 14, elg_alt);
            espelhar_x() {
                caixa(elg_larg / 2 - 35, quadro_front_y, elg_eixo_z - (elg_alt + 8) / 2, 35, 16, elg_alt + 8);
            }
            // 2 hastes verticais de engate rápido EasyLock (430 mm, VESA 300x200 mm para LG OLED C1 55")
            espelhar_x() {
                caixa(150 - 15, quadro_front_y + 14, elg_eixo_z - 310, 30, elg_esp - 14, elg_haste_alt);
            }
        }
        // 4 Parafusos M6x45 passantes prendendo a base ELG E600 nas duas barras 20x20 (X = ±250 mm, Z = ±22,5 mm)
        espelhar_x() {
            for (z_elg_p = [z_elg_sup, z_elg_inf]) {
                parafuso_sextavado([elg_furo_dx / 2, quadro_front_y + 14, z_elg_p],
                                   [elg_furo_dx / 2, y_q0, z_elg_p], d = 6);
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

    // ========================================================================
    // AUTOMAÇÃO HÍBRIDA: ATUADOR LINEAR AUXILIAR 500 N (SEM SOLDA / PARAFUSADO)
    // Trabalha em paralelo com os 2 pistões a gás de 570 N (no furo 90 mm)
    // ========================================================================
    if (mostrar_atuador) {
        p_act_base = [atuador_x_ativo, atuador_y0_ativo, z_tampo + atuador_z0_rel_ativo];
        p_act_topo = [
            atuador_x_ativo,
            pino_y + atuador_u_ativo * cos(angulo_braco),
            pino_sup_traseiro_z + atuador_u_ativo * sin(angulo_braco)
        ];

        if (atuador_modo == "lateral_paralelo") {
            // Face externa da clevis esquerda existente (X = -603,70 mm)
            x_clev_in_esq  = -(pistao_x_centro - clevis_vao_x / 2 - chapa_pistao_esp); // -575,00 mm
            x_clev_ext_esq = -(pistao_x_centro + clevis_vao_x / 2 + chapa_pistao_esp); // -603,70 mm
            esp_olhal_act  = 14;
            x_olhal_in     = atuador_lat_x + esp_olhal_act / 2; // -618,00 mm
            x_olhal_out    = atuador_lat_x - esp_olhal_act / 2; // -632,00 mm

            // 1. Chapa extensora reta superior (barra chata 31,75 x 6,35 mm, L = 72 mm)
            //    Parafusada POR FORA da aba externa da clevis superior esquerda nos 2 furos já existentes (90 e 105 mm),
            //    avançando o pino superior do atuador para u = 130 mm (ZERO furos e ZERO solda na estrutura pintada!)
            x_ext_out = x_clev_ext_esq - chapa_pistao_esp; // -610,05 mm
            u_ext_ini = 74;
            u_ext_fim = atuador_lat_u + 16; // 146 mm (L = 72 mm)
            translate([0, pino_y, pino_sup_traseiro_z])
                rotate([angulo_braco, 0, 0]) {
                    color(cor_adaptador_atuador) {
                        difference() {
                            caixa(x_ext_out, u_ext_ini, braco_h / 2 - chapa_pistao_larg,
                                  chapa_pistao_esp, u_ext_fim - u_ext_ini, chapa_pistao_larg);
                            for (uf = [pistao_furos[0], pistao_furos[1], atuador_lat_u]) {
                                translate([x_ext_out - 1, uf, 0])
                                    rotate([0, 90, 0])
                                        cylinder(h = chapa_pistao_esp + 2, d = furo_pistao_d, $fn = 24);
                            }
                        }
                    }
                }

            if (mostrar_ferragens) {
                // Base inferior: bucha espaçadora externa + parafuso M10x100 classe 8.8 atravessando clevis + atuador
                bucha_tubular([x_clev_ext_esq, atuador_lat_y0, p_act_base[2]],
                              [x_olhal_in,     atuador_lat_y0, p_act_base[2]],
                              d_ext = 18, d_int = 10.4, saliencia = 0);
                parafuso_sextavado([x_clev_in_esq, atuador_lat_y0, p_act_base[2]],
                                   [x_olhal_out,   atuador_lat_y0, p_act_base[2]], d = 10);

                // Topo superior: 2 parafusos M10 nos furos existentes (90 e 105 mm) travando a chapa extensora
                for (uf = pistao_furos) {
                    y_uf = pino_y + uf * cos(angulo_braco);
                    z_uf = pino_sup_traseiro_z + uf * sin(angulo_braco);
                    parafuso_sextavado([x_clev_in_esq, y_uf, z_uf],
                                       [x_ext_out,     y_uf, z_uf], d = 10);
                }
                // Espaçador + pino rápido no olhal superior do atuador (u = 130 mm, X = -625 mm)
                bucha_tubular([x_ext_out,  p_act_topo[1], p_act_topo[2]],
                              [x_olhal_in, p_act_topo[1], p_act_topo[2]],
                              d_ext = 16, d_int = 8.4, saliencia = 0);
                parafuso_sextavado([x_ext_out + chapa_pistao_esp, p_act_topo[1], p_act_topo[2]],
                                   [x_olhal_out,                  p_act_topo[1], p_act_topo[2]], d = 8);

                // Atuador linear 500 N, curso 200 mm (Lmin = 305 mm), INVERTIDO (motor no topo acima da torre,
                // apontado p/ trás -Y em ar livre; apenas a haste fina Ø16 mm na base, dando ampla folga à alça lateral!)
                atuador_linear_yz(p_act_base, p_act_topo,
                                  curso = atuador_lat_curso, l_min = atuador_lat_lmin,
                                  d_tubo = 28, d_haste = 16,
                                  dir_motor_y = -1, invertido = true, esp_olhal = esp_olhal_act, d_furo = 8);
            }
        } else {
            // Modo alternativo "central_sync": travessa parafusada 30x20 nas colunas dianteiras + atuador 250 mm em X = 0
            z_trav_act_top = z_tampo + atuador_cent_z0_rel;
            z_trav_act_bot = z_trav_act_top - 30;
            y_trav_act_0   = torre_prof; // 155 mm (encostada na face frontal das colunas dianteiras)

            // Travessa horizontal 30x20 mm (L = 1150 mm) presa com abraçadeiras U (sem solda)
            color(cor_adaptador_atuador) {
                caixa_cx(y_trav_act_0, z_trav_act_bot, mesa_larg, 20, 30);
                // 2 abraçadeiras em U envolvendo as colunas dianteiras (X = ±555..±575)
                espelhar_x() {
                    // Chapas de aperto atrás da coluna dianteira (Y = 119..125)
                    caixa(hx - col_x - 6, torre_prof - col_y - 6, z_trav_act_bot - 4, col_x + 12, 6, 38);
                    // Hastes/prisioneiros M8 laterais da abraçadeira
                    for (sx_u = [-1, 1]) {
                        x_h = (hx - col_x / 2) + sx_u * (col_x / 2 + 4);
                        cilindro_entre([x_h, torre_prof - col_y - 8, z_trav_act_top - 15],
                                       [x_h, y_trav_act_0 + 24,      z_trav_act_top - 15], 8, fn = 16);
                    }
                }
                // Suporte em "U" inferior no centro da travessa (X = 0, Y = 175, Z = z_trav_act_top)
                clevis_pistao_x(0, atuador_cent_y0, z_trav_act_top,
                                vao_x = 16, esp_chapa = 4, r_orelha = 11, d_furo = 8, comp_base = 14, dir_base_y = -1);
                // Abraçadeira + suporte em "U" no centro da barra sincronizadora (X = 0, u = 180 mm)
                caixa_cx(y_sync - tubo_20 / 2 - 4, z_sync - tubo_20 / 2 - 4, 34, tubo_20 + 8, tubo_20 + 8);
            }

            if (mostrar_ferragens) {
                // Tiras de EVA protegendo a pintura das colunas
                color([0.10, 0.10, 0.11])
                    espelhar_x() {
                        caixa(hx - col_x - 1, torre_prof - 2, z_trav_act_bot - 2, col_x + 2, 2, 34);
                    }
                // Atuador linear 500 N, curso 250 mm (Lmin = 355 mm), INVERTIDO (motor em cima -> nada abaixo de Z_rel = 732 mm!)
                atuador_linear_yz(p_act_base, p_act_topo,
                                  curso = atuador_cent_curso, l_min = atuador_cent_lmin,
                                  d_tubo = 28, d_haste = 16,
                                  dir_motor_y = -1, invertido = true, esp_olhal = 14, d_furo = 8);
            }
        }
    }
}



