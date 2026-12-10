// ============================================================================
// SUBCONJUNTO 4: VOLUMES DE ENVELOPE E COLISÃO (SEMITRANSPARENTES)
// TV LG OLED C1 55" + Soundbar Samsung 11.1.4 + 3 Monitores + Teclado/Mouse
// ============================================================================
// (Incluído a partir de main.scad)

module envelopes_colisao() {
    // 1. TV LG OLED C1 55" (1230 x 47 x 710 mm)
    y_tv_traseira = quadro_front_y + elg_esp;
    color([0.10, 0.35, 0.85, 0.32])
        caixa_cx(y_tv_traseira, tv_base_z, tv_larg, tv_prof, tv_alt);

    // 2. Soundbar Samsung 11.1.4 (1230 x 138 x 70 mm)
    color([0.65, 0.20, 0.80, 0.38])
        caixa_cx(quadro_front_y, sb_base_z, sb_larg, sb_prof, sb_alt);

    // 3. Conjunto de 3 Monitores
    // 3a. Monitor Central LG 29" Ultrawide (horizontal, topo em Z_rel = 650 mm)
    z_mon_c_base = z_tampo + mon_c_topo_z_rel - mon_c_alt;
    color([0.10, 0.75, 0.35, 0.32])
        caixa_cx(mon_c_costas_y, z_mon_c_base, mon_c_larg, mon_c_prof, mon_c_alt);

    // 3b. 2 Monitores Laterais LG 24" Verticais (topo em Z_rel = 690 mm, angulados)
    z_mon_lat_base = z_tampo + mon_lat_topo_z_rel - mon_lat_alt;
    espelhar_x() {
        // Pivô encostado na borda lateral do monitor central
        translate([mon_c_larg / 2 + 8, mon_c_costas_y + mon_c_prof / 2, z_mon_lat_base])
            rotate([0, 0, mon_lat_ang])
                color([0.15, 0.85, 0.45, 0.32])
                    translate([0, -mon_lat_prof / 2, 0])
                        cube([mon_lat_larg, mon_lat_prof, mon_lat_alt]);
    }

    // 3c. Plano de referência nas pontas reais dos monitores laterais 24"
    y_ponta_lat = (mon_c_costas_y + mon_c_prof / 2) + mon_lat_larg * sin(mon_lat_ang) + (mon_lat_prof / 2) * cos(mon_lat_ang);
    color([0.95, 0.60, 0.10, 0.14])
        caixa_cx(y_ponta_lat - 2, z_tampo, 1280, 2, mon_lat_topo_z_rel);

    // 4. Área de Teclado e Mouse sobre o tampo (Z_rel = 0..50 mm, Y = 350..580 mm)
    color([0.90, 0.80, 0.20, 0.25])
        caixa_cx(350, z_tampo, 720, 230, 50);

    // 5. Plano do Teto (opcional para conferir pé-direito no modo PC +75°)
    if (mostrar_teto) {
        color([0.85, 0.20, 0.20, 0.18])
            caixa_cx(-50, pe_direito, 1500, 900, 10);
    }
}

