// ============================================================================
// SUBCONJUNTO 3.1: MESA INFERIOR (METALON 20x30 + TAMPO MDF 15mm)
// ============================================================================
// (Incluído a partir de main.scad)

module mesa_inferior() {
    hx = mesa_larg / 2;

    // --- ESTRUTURA METÁLICA (20x30 mm — PROJETO ORIGINAL JÁ CORTADO) ---
    color(cor_mesa_metal) {
        // 4 Pés verticais (20 mm em X, 30 mm em Y) apoiados sobre ponteiras/sapatas niveladoras (6 mm)
        espelhar_x() {
            // Pé traseiro
            caixa(hx - mesa_perf_x, 0, 6, mesa_perf_x, mesa_perf_y, mesa_alt_metal - mesa_trav_h - 6);
            // Pé dianteiro
            caixa(hx - mesa_perf_x, mesa_prof - mesa_perf_y, 6, mesa_perf_x, mesa_perf_y, mesa_alt_metal - mesa_trav_h - 6);
        }

        // Quadro superior sob o tampo (Z = 670..700 mm, 20 mm largura x 30 mm altura)
        // Travessa traseira (Y = 0..20) e dianteira (Y = 590..610)
        caixa_cx(0, mesa_alt_metal - mesa_trav_h, mesa_larg, mesa_perf_x, mesa_trav_h);
        caixa_cx(mesa_prof - mesa_perf_x, mesa_alt_metal - mesa_trav_h, mesa_larg, mesa_perf_x, mesa_trav_h);

        // Longarinas laterais (X = ±555..±575) com furos passantes Ø13,2 mm (Y = 55 e 380) p/ buchas M8
        espelhar_x() {
            difference() {
                caixa(hx - mesa_perf_x, mesa_perf_x, mesa_alt_metal - mesa_trav_h,
                      mesa_perf_x, mesa_prof - 2 * mesa_perf_x, mesa_trav_h);
                for (yp = [parafuso_m8_y1, parafuso_m8_y2]) {
                    translate([hx - mesa_perf_x / 2, yp, mesa_alt_metal - mesa_trav_h - 1])
                        cylinder(h = mesa_trav_h + 2, d = furo_bucha_m8_d, $fn = 24);
                }
            }
        }

        // Travessa central sob o tampo (X = 0, Y = 20..590)
        caixa_cx(mesa_perf_x, mesa_alt_metal - mesa_trav_h, mesa_perf_x, mesa_prof - 2 * mesa_perf_x, mesa_trav_h);

        // 4 Mãos francesas superiores nos cantos (plano X-Z)
        espelhar_x() {
            // Canto traseiro
            tubo_entre(
                [hx - mesa_perf_x, 10, mesa_alt_metal - mesa_trav_h - mesa_mao_comp],
                [hx - mesa_perf_x - mesa_mao_comp, 10, mesa_alt_metal - mesa_trav_h],
                16, 16
            );
            // Canto dianteiro
            tubo_entre(
                [hx - mesa_perf_x, mesa_prof - 10, mesa_alt_metal - mesa_trav_h - mesa_mao_comp],
                [hx - mesa_perf_x - mesa_mao_comp, mesa_prof - 10, mesa_alt_metal - mesa_trav_h],
                16, 16
            );
        }

        // 2 Travessas laterais inferiores a Z = 300 mm (plano Y-Z)
        espelhar_x() {
            caixa(hx - mesa_perf_x, mesa_perf_y, prateleira_pc_z - mesa_trav_h,
                  mesa_perf_x, mesa_prof - 2 * mesa_perf_y, mesa_trav_h);
        }

        // Suportes triangulares (mãos francesas) da prateleira do gabinete PC (lado esquerdo X < 0)
        // No projeto original do SketchUp: 275 mm medidos da face externa do pé esquerdo (vão livre 855 mm)
        dir_prat = prateleira_pc_interna ? 1 : -1;
        x_base_prat = prateleira_pc_interna ? (-hx + mesa_perf_x) : (-hx);
        comp_braco_prat = prateleira_pc_interna ? (prateleira_pc_larg - mesa_perf_x - 10) : (prateleira_pc_larg - 15);
        for (y_pos = [mesa_perf_y / 2, mesa_prof - mesa_perf_y / 2]) {
            // Braço horizontal de apoio sob o MDF da prateleira
            caixa(
                min(x_base_prat, x_base_prat + dir_prat * comp_braco_prat),
                y_pos - 10,
                prateleira_pc_z - 20,
                comp_braco_prat,
                20,
                20
            );
            // Diagonal da mão francesa (apoio no pé esquerdo até sob o braço horizontal)
            tubo_entre(
                [x_base_prat + dir_prat * 4, y_pos, prateleira_pc_z - 165],
                [x_base_prat + dir_prat * (comp_braco_prat - 22), y_pos, prateleira_pc_z - 18],
                18, 18
            );
        }

        // Barra lateral de contenção do gabinete PC (fiel ao SketchUp original, ~55 mm acima da prateleira)
        if (prateleira_pc_interna) {
            caixa(-hx + 2, mesa_perf_y, prateleira_pc_z + tampo_esp + 40,
                  16, mesa_prof - 2 * mesa_perf_y, 16);
        }

        // Abas/cantoneirinhas internas sob o quadro superior para parafusar o tampo MDF por baixo
        for (x_aba = [-hx + mesa_perf_x, 0, hx - mesa_perf_x - 24]) {
            for (y_aba = [120, mesa_prof - 140]) {
                caixa(x_aba, y_aba, mesa_alt_metal - 4, 24, 20, 4);
            }
        }
    }

    // --- PONTEIRAS / SAPATAS NIVELADORAS DE BORRACHA NOS 4 PÉS (Z = 0..6 mm) ---
    color([0.10, 0.10, 0.11]) {
        espelhar_x() {
            caixa(hx - mesa_perf_x - 1, -1, 0, mesa_perf_x + 2, mesa_perf_y + 2, 6);
            caixa(hx - mesa_perf_x - 1, mesa_prof - mesa_perf_y - 1, 0, mesa_perf_x + 2, mesa_perf_y + 2, 6);
        }
    }

    // --- FIXAÇÃO NA PAREDE: 2 CANTONEIRAS INFERIORES (Z=120) + 2 SUPERIORES (Z=655) ---
    // As cantoneiras superiores aumentam em ~6x o braço contra tombamento e eliminam balanço lateral!
    if (mostrar_fixacao_parede) {
        espelhar_x() {
            cantoneira_parede_realista(hx - mesa_perf_x, cantoneira_parede_z, dir_aba = -1);
            cantoneira_parede_realista(hx - mesa_perf_x, mesa_alt_metal - mesa_trav_h - 15, dir_aba = -1, alt = 40);
        }
    }

    // --- TAMPOS DE MDF (15 mm) ---
    color(cor_mdf) {
        // Tampo principal da mesa (Z = 700..715 mm) com 4 furos passantes Ø13,2 mm alinhados às sapatas
        difference() {
            caixa_cx(0, mesa_alt_metal, mesa_larg, mesa_prof, tampo_esp);
            espelhar_x() {
                for (yp = [parafuso_m8_y1, parafuso_m8_y2]) {
                    translate([hx - mesa_perf_x / 2, yp, mesa_alt_metal - 1])
                        cylinder(h = tampo_esp + 2, d = furo_bucha_m8_d, $fn = 24);
                }
            }
        }

        // Prateleira inferior esquerda para o gabinete do PC (650 mm prof., alinhada ao SketchUp original)
        x_prat_0 = prateleira_pc_interna ? (-hx + mesa_perf_x) : (-hx - prateleira_pc_larg);
        larg_prat_real = prateleira_pc_interna ? (prateleira_pc_larg - mesa_perf_x) : prateleira_pc_larg;
        caixa(x_prat_0, (mesa_prof - prateleira_pc_prof) / 2, prateleira_pc_z,
              larg_prat_real, prateleira_pc_prof, tampo_esp);
    }
}


