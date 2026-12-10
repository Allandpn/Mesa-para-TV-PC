// ============================================================================
// SUBCONJUNTO 3.3 e 3.4: PANTÓGRAFO DUPLO + PISTÕES A GÁS + QUADRO "H" + ELG
// ============================================================================
// (Incluído a partir de main.scad)

module pantografo_e_quadro() {
    hx_quadro = quadro_larg / 2;   // 529 mm (face externa do quadro "H")
    x_montante_c = hx_quadro - quadro_tubo_x / 2; // 519 mm

    // --- 4 BRAÇOS DO PANTÓGRAFO (METALON 30x20 mm EM PÉ) ---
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

        // 4 Pinos M8 classe 8.8 por lado (2 traseiros na torre + 2 frontais no quadro "H")
        color(cor_pino) {
            // Pinos traseiros M8x60 (atravessando coluna + arruela + braço com bucha interna)
            cilindro_entre(
                [mesa_larg / 2 + 8, pino_y, pino_inf_traseiro_z],
                [braco_x_centro - braco_w / 2 - 8, pino_y, pino_inf_traseiro_z],
                8
            );
            cilindro_entre(
                [mesa_larg / 2 + 8, pino_y, pino_sup_traseiro_z],
                [braco_x_centro - braco_w / 2 - 8, pino_y, pino_sup_traseiro_z],
                8
            );
            // Pinos frontais M8x60 (atravessando braço + arruela + montante do quadro "H")
            cilindro_entre(
                [braco_x_centro + braco_w / 2 + 8, pino_front_y, pino_inf_front_z],
                [hx_quadro - quadro_tubo_x - 8, pino_front_y, pino_inf_front_z],
                8
            );
            cilindro_entre(
                [braco_x_centro + braco_w / 2 + 8, pino_front_y, pino_sup_front_z],
                [hx_quadro - quadro_tubo_x - 8, pino_front_y, pino_sup_front_z],
                8
            );
        }

        // Batente de borracha INFERIOR na coluna dianteira (fim de curso Modo TV -45°)
        color([0.15, 0.15, 0.15])
            caixa(torre_vao_interno / 2 - 22, pino_y + 15, pino_inf_traseiro_z - 42, 22, 24, 18);

        // Batente de borracha SUPERIOR na coluna dianteira (fim de curso Modo PC +75°)
        color([0.15, 0.15, 0.15])
            caixa(torre_vao_interno / 2 - 22, pino_y - 12, pino_sup_traseiro_z + 20, 22, 24, 18);

        // Pino trava mecânica de segurança (Modo PC +75°)
        color(cor_alca)
            cilindro_entre(
                [mesa_larg / 2 + 12, pino_y, pino_sup_traseiro_z + 45],
                [braco_x_centro - braco_w / 2 - 6, pino_y, pino_sup_traseiro_z + 45],
                8
            );

        // --- ORELHA DE ANCORAGEM (+80 mm EM Y) E PISTÃO A GÁS (EXTERNO, X = ±597 mm) ---
        // Orelha soldada na face EXTERNA da coluna dianteira levando a base do pistão para Y = 220 mm
        color(cor_metal_30x20)
            caixa(mesa_larg / 2, pino_y - 10, z_tampo + pistao_base_z_rel - 15,
                  12, pistao_base_y_off + 24, 30);

        p_pist_base = [pistao_x_centro, pistao_base_y, z_tampo + pistao_base_z_rel];
        p_pist_topo = [
            pistao_x_centro,
            pino_y + pistao_furo_dist * cos(angulo_braco),
            pino_sup_traseiro_z + pistao_furo_dist * sin(angulo_braco)
        ];

        // Prolongador/toco 20x20 soldado no braço superior levando o pino para fora da coluna
        color(cor_braco)
            tubo_entre(
                [braco_x_centro + braco_w / 2, p_pist_topo[1], p_pist_topo[2]],
                [pistao_x_centro - 8, p_pist_topo[1], p_pist_topo[2]],
                20, 20
            );

        // Pinos/pivôs M8 de ancoragem do pistão (orelha externa -> pistão e toco superior -> pistão)
        color(cor_pino) {
            cilindro_entre(
                [mesa_larg / 2, pistao_base_y, z_tampo + pistao_base_z_rel],
                p_pist_base,
                8
            );
            cilindro_entre(
                [pistao_x_centro - 10, p_pist_topo[1], p_pist_topo[2]],
                [pistao_x_centro + 6, p_pist_topo[1], p_pist_topo[2]],
                8
            );
        }

        // Corpo do cilindro (~240 mm) + haste cromada
        v_p = p_pist_topo - p_pist_base;
        L_p = norm(v_p);
        u_p = v_p / L_p;
        cil_len = min(240, L_p - 20);
        // Cilindro fica na parte superior (montagem correta de pistão a gás: haste para baixo)
        p_meio = p_pist_topo - u_p * cil_len;

        color(cor_pistao_cil)
            cilindro_entre(p_meio, p_pist_topo, pistao_cil_d);
        color(cor_pistao_haste)
            cilindro_entre(p_pist_base, p_meio, pistao_haste_d);
    }

    // --- BARRA SINCRONIZADORA (20x20 mm, 1064 mm) UNINDO OS 2 BRAÇOS SUPERIORES ---
    // Impede qualquer torção ou descida torta mesmo puxando com uma mão só
    y_sync = pino_y + (braco_len / 2) * cos(angulo_braco);
    z_sync = pino_sup_traseiro_z + (braco_len / 2) * sin(angulo_braco);
    color(cor_braco)
        caixa_cx(y_sync - tubo_20 / 2, z_sync - tubo_20 / 2,
                 2 * (braco_x_centro - braco_w / 2), tubo_20, tubo_20);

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

    // --- SUPORTE FIXO ULTRA-SLIM ELG (445 x 120 x 30 mm) ---
    color(cor_elg) {
        // Chapa horizontal principal aparafusada na travessa do quadro "H"
        caixa_cx(quadro_front_y, elg_eixo_z - elg_alt / 2, elg_larg, 16, elg_alt);
        // 2 trilhos verticais de engate rápido (VESA 300x200 mm)
        espelhar_x() {
            caixa(150 - 15, quadro_front_y + 16, elg_eixo_z - 220, 30, elg_esp - 16, 300);
        }
    }

    // --- 2 SUPORTES EM "L" ORIGINAIS SAMSUNG PARA SOUNDBAR ---
    color(cor_elg) {
        espelhar_x() {
            x_sb = sb_suporte_dist / 2;
            // Aba vertical fixada na travessa inferior do quadro "H"
            caixa(x_sb - 18, quadro_front_y, sb_base_z - 4, 36, 4, 60);
            // Aba horizontal de apoio sob a Soundbar
            caixa(x_sb - 18, quadro_front_y, sb_base_z - 4, 36, 110, 4);
        }
    }

    // --- 2 ALÇAS LATERAIS INFERIORES (LOGO ATRÁS DAS PONTAS DA SOUNDBAR) ---
    // Não descem abaixo da Soundbar, ficam escondidas atrás dela (±529..±584 vs ±615)
    // e permitem pega firme com as duas mãos pelas laterais!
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
            // Barra vertical de pega lateral (120 mm)
            cilindro_entre([x_out, y_a, z_a1], [x_out, y_a, z_a2], alca_d);
        }
    }
}

