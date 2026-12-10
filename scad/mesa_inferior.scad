// ============================================================================
// SUBCONJUNTO 3.1: MESA INFERIOR (METALON 20x30 + TAMPO MDF 15mm)
// ============================================================================
// (Incluído a partir de main.scad)

module mesa_inferior() {
    hx = mesa_larg / 2;

    // --- ESTRUTURA METÁLICA (20x30 mm) ---
    color(cor_mesa_metal) {
        // 4 Pés verticais (20 mm em X, 30 mm em Y)
        espelhar_x() {
            // Pé traseiro
            caixa(hx - mesa_perf_x, 0, 0, mesa_perf_x, mesa_perf_y, mesa_alt_metal - mesa_trav_h);
            // Pé dianteiro
            caixa(hx - mesa_perf_x, mesa_prof - mesa_perf_y, 0, mesa_perf_x, mesa_perf_y, mesa_alt_metal - mesa_trav_h);
        }

        // Quadro superior sob o tampo (Z = 670..700 mm, 20 mm largura x 30 mm altura)
        // Travessa traseira (Y = 0..20) e dianteira (Y = 590..610)
        caixa_cx(0, mesa_alt_metal - mesa_trav_h, mesa_larg, mesa_perf_x, mesa_trav_h);
        caixa_cx(mesa_prof - mesa_perf_x, mesa_alt_metal - mesa_trav_h, mesa_larg, mesa_perf_x, mesa_trav_h);

        // Longarinas laterais (X = ±555..±575)
        espelhar_x() {
            caixa(hx - mesa_perf_x, mesa_perf_x, mesa_alt_metal - mesa_trav_h,
                  mesa_perf_x, mesa_prof - 2 * mesa_perf_x, mesa_trav_h);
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

        // Mãos francesas da prateleira do gabinete PC (lado esquerdo X < 0)
        dir_prat = prateleira_pc_interna ? 1 : -1;
        x_base_prat = prateleira_pc_interna ? (-hx + mesa_perf_x) : (-hx);
        for (y_pos = [mesa_perf_y / 2, mesa_prof - mesa_perf_y / 2]) {
            // Braço horizontal de apoio
            caixa(
                min(x_base_prat, x_base_prat + dir_prat * (prateleira_pc_larg - 20)),
                y_pos - 10,
                prateleira_pc_z - 20,
                prateleira_pc_larg - 20,
                20,
                20
            );
            // Diagonal da mão francesa
            tubo_entre(
                [x_base_prat, y_pos, prateleira_pc_z - 160],
                [x_base_prat + dir_prat * (prateleira_pc_larg - 30), y_pos, prateleira_pc_z - 10],
                18, 18
            );
        }

        // 2 Cantoneiras de aço (esp. 3 mm) para fixação na parede (Y = 0, Z = 120 mm)
        espelhar_x() {
            // Aba colada na parede (Y = 0..3)
            caixa(hx - mesa_perf_x - 35, 0, cantoneira_parede_z - 25, 35, 3, 50);
            // Aba soldada no pé traseiro
            caixa(hx - mesa_perf_x - 3, 0, cantoneira_parede_z - 25, 3, 30, 50);
        }
    }

    // --- TAMPOS DE MDF (15 mm) ---
    color(cor_mdf) {
        // Tampo principal da mesa (Z = 700..715 mm)
        caixa_cx(0, mesa_alt_metal, mesa_larg, mesa_prof, tampo_esp);

        // Prateleira inferior esquerda para o gabinete do PC
        x_prat_0 = prateleira_pc_interna ? (-hx + mesa_perf_x) : (-hx - prateleira_pc_larg);
        caixa(x_prat_0, (mesa_prof - prateleira_pc_prof) / 2, prateleira_pc_z,
              prateleira_pc_larg, prateleira_pc_prof, tampo_esp);
    }
}

