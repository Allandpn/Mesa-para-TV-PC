// ============================================================================
// SUBCONJUNTO 3.2: TORRE DESMONTÁVEL + SAPATAS + DEGRAU MONITOR CENTRAL (20cm)
// ============================================================================
// (Incluído a partir de main.scad)

module torre_desmontavel() {
    hx = mesa_larg / 2;
    x_col = hx - col_x;                 // Face interna da coluna (+555 mm)
    x_col_c = hx - col_x / 2;           // Centro da coluna (+565 mm)
    y_col_f = torre_prof - col_y;       // Início da coluna dianteira (125 mm)
    z0 = z_tampo;                       // Base da torre sobre o tampo (715 mm)

    // Altura da travessa traseira inferior (serve de base para o degrau de 20 cm
    // e deixa vão livre junto ao tampo para os grampos dos monitores laterais)
    z_trav_inf = z0 + degrau_z_rel - degrau_esp - 30;
    z_trav_sup = z0 + pino_sup_z_rel - 15;

    // --- PEÇAS EM METALON 30x20 mm ---
    color(cor_metal_30x20) {
        espelhar_x() {
            // Sapatas avançadas na base (Y = 0 até sapata_prof, 20 mm em X, 30 mm em Z)
            caixa(x_col, 0, z0, col_x, sapata_prof, 30);

            // Coluna traseira (30 mm em Y, 20 mm em X) acima da sapata
            caixa(x_col, 0, z0 + 30, col_x, col_y, torre_alt - 30);

            // Coluna dianteira (Y = 125..155, centro em Y = 140 = pino_y)
            caixa(x_col, y_col_f, z0 + 30, col_x, col_y, torre_alt - 30);

            // Fechamento superior lateral unindo coluna traseira e dianteira
            caixa(x_col, col_y, z0 + torre_alt - 30, col_x, torre_prof - 2 * col_y, 30);
        }

        // 2 Travessas traseiras horizontais em 30x20 em pé (Y = 0..20, vão = 1110 mm)
        caixa_cx(0, z_trav_inf, torre_vao_interno, col_x, 30);
        caixa_cx(0, z_trav_sup, torre_vao_interno, col_x, 30);
    }

    // --- TRAVAMENTOS E REFORÇOS EM METALON 20x20 mm (SOBRAS) ---
    color(cor_metal_20x20) {
        espelhar_x() {
            // Mão francesa da sapata avançada até Z_rel = 120 mm na coluna dianteira
            tubo_entre(
                [x_col_c, sapata_prof - 15, z0 + 30],
                [x_col_c, torre_prof, z0 + sapata_mao_h],
                tubo_20, tubo_20
            );

            // 2 Diagonais simples laterais fechando triângulos (entre colunas traseira e dianteira)
            tubo_entre(
                [x_col_c, col_y / 2, z0 + 120],
                [x_col_c, pino_y, z0 + 650],
                tubo_20, tubo_20
            );
            tubo_entre(
                [x_col_c, pino_y, z0 + 650],
                [x_col_c, col_y / 2, z0 + pino_sup_z_rel],
                tubo_20, tubo_20
            );

            // 2 Mãos francesas curtas (200 mm) nos cantos superiores traseiros (plano X-Z)
            tubo_entre(
                [x_col, 10, z_trav_sup - 200],
                [x_col - 200, 10, z_trav_sup],
                tubo_20, tubo_20
            );
        }

        // 2 Mãos francesas em 20x20 + 2 pés de apoio para o degrau do monitor central (Z_rel = 200 mm)
        for (sx = [-1, 1]) {
            x_mf = sx * (degrau_larg / 2 - 30);
            // Pé vertical 20x20 apoiando a travessa traseira no tampo (ancoragem real da mão francesa)
            caixa(x_mf - tubo_20 / 2, 0, z0, tubo_20, tubo_20, z_trav_inf - z0);
            // Apoio horizontal sob o tampo do degrau
            caixa(x_mf - tubo_20 / 2, col_x, z0 + degrau_z_rel - degrau_esp - tubo_20,
                  tubo_20, degrau_prof - col_x, tubo_20);
            // Mão francesa inclinada apoiada no pé vertical traseiro
            tubo_entre(
                [x_mf, 10, z0 + 35],
                [x_mf, degrau_prof - 20, z0 + degrau_z_rel - degrau_esp - tubo_20],
                tubo_20, tubo_20
            );
        }
    }

    // --- DEGRAU DE MDF (20 cm ACIMA DO TAMPO) PARA BRAÇO DO MONITOR CENTRAL 29" ---
    color(cor_mdf) {
        caixa_cx(0, z0 + degrau_z_rel - degrau_esp, degrau_larg, degrau_prof, degrau_esp);
    }

    // --- 4 PARAFUSOS PASSANTES M8 (FIXAÇÃO TORRE <-> MESA) ---
    color(cor_pino) {
        espelhar_x() {
            for (yp = [parafuso_m8_y1, parafuso_m8_y2]) {
                // Haste M8 atravessando sapata (30) + MDF (15) + longarina mesa (30)
                translate([x_col_c, yp, mesa_alt_metal - mesa_trav_h - 12])
                    cylinder(h = 30 + tampo_esp + mesa_trav_h + 24, d = 8, $fn = 16);
                // Cabeça / arruela larga superior
                translate([x_col_c, yp, z0 + 30])
                    cylinder(h = 6, d = 22, $fn = 20);
                // Porca parlock inferior
                translate([x_col_c, yp, mesa_alt_metal - mesa_trav_h - 10])
                    cylinder(h = 8, d = 18, $fn = 6);
            }
        }
    }
}

