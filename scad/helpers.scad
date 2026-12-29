// ============================================================================
// FUNÇÕES E MÓDULOS AUXILIARES DE GEOMETRIA ESTRUTURAL
// ============================================================================

// Espelha os filhos em X mantendo ambos os lados (X > 0 e X < 0)
module espelhar_x() {
    children();
    mirror([1, 0, 0]) children();
}

// Caixa definida pelo canto mínimo (x0, y0, z0) e dimensões (dx, dy, dz)
module caixa(x0, y0, z0, dx, dy, dz) {
    translate([x0, y0, z0]) cube([dx, dy, dz]);
}

// Caixa centralizada em X, a partir de y0 e z0
module caixa_cx(y0, z0, dx, dy, dz) {
    translate([-dx / 2, y0, z0]) cube([dx, dy, dz]);
}

// Cilindro conectando dois pontos 3D p1 e p2
module cilindro_entre(p1, p2, d, fn = 24) {
    v = p2 - p1;
    L = norm(v);
    if (L > 0.001) {
        ang_z = atan2(v[1], v[0]);
        ang_y = acos(v[2] / L);
        translate(p1)
            rotate([0, 0, ang_z])
                rotate([0, ang_y, 0])
                    cylinder(h = L, d = d, $fn = fn);
    }
}

// Tubo retangular (metalon) conectando dois pontos 3D p1 e p2
// sx = largura no plano perpendicular (aprox. eixo X para tubos no plano Y-Z)
// sy = altura da seção transversal
module tubo_entre(p1, p2, sx, sy, extra = 0) {
    v = p2 - p1;
    L = norm(v);
    if (L > 0.001) {
        dir = v / L;
        // Define vetor "up" de referência que não seja colinear com dir
        ref = (abs(dir[0]) < 0.9) ? [1, 0, 0] : [0, 1, 0];
        eixo_x = ref - (ref * dir) * dir;
        ux = eixo_x / norm(eixo_x);
        uy = cross(dir, ux);
        M = [
            [ux[0], uy[0], dir[0], p1[0]],
            [ux[1], uy[1], dir[1], p1[1]],
            [ux[2], uy[2], dir[2], p1[2]],
            [0,     0,     0,      1    ]
        ];
        multmatrix(M)
            translate([-sx / 2, -sy / 2, -extra])
                cube([sx, sy, L + 2 * extra]);
    }
}

// ============================================================================
// COMPONENTES MECÂNICOS REALISTAS (CONEXÕES, BUCHAS, PARAFUSOS E REFORÇOS)
// ============================================================================

// Orienta filhos ao longo do eixo +Z a partir de p1 até p2 (retorna sistema local)
module orientar_z(p1, p2) {
    v = p2 - p1;
    L = norm(v);
    if (L > 0.001) {
        ang_z = atan2(v[1], v[0]);
        ang_y = acos(max(-1, min(1, v[2] / L)));
        translate(p1)
            rotate([0, 0, ang_z])
                rotate([0, ang_y, 0])
                    children();
    }
}

// Parafuso sextavado classe 8.8 realista (cabeça + arruela + haste + arruela + porca parlock)
// p1 = face de apoio da cabeça/arruela | p2 = face de apoio da arruela/porca parlock
module parafuso_sextavado(p1, p2, d = 10, arruela_larga = false, fn = 20) {
    v = p2 - p1;
    L = norm(v);
    if (L > 0.001) {
        h_cab = d * 0.65;
        d_cab = d * 1.75;       // Sextavado entre vértices (~1.75*d)
        d_arr = arruela_larga ? (d * 3.2) : (d * 2.1);
        e_arr = arruela_larga ? 2.5 : 2.0;
        h_porca = d * 0.85;
        h_nylon = d * 0.30;
        sobra_rosca = 4;

        orientar_z(p1, p2) {
            // Cabeça sextavada (antes de z = 0, apoiada na arruela)
            color(cor_parafuso)
                translate([0, 0, -e_arr - h_cab])
                    cylinder(h = h_cab, d = d_cab, $fn = 6);
            // Arruela sob a cabeça
            color(cor_aco_zincado)
                translate([0, 0, -e_arr])
                    cylinder(h = e_arr, d = d_arr, $fn = fn);
            // Corpo liso + rosca atravessando o conjunto
            color(cor_parafuso)
                translate([0, 0, -e_arr])
                    cylinder(h = L + 2 * e_arr + h_porca + h_nylon + sobra_rosca, d = d, $fn = fn);
            // Arruela sob a porca
            color(cor_aco_zincado)
                translate([0, 0, L])
                    cylinder(h = e_arr, d = d_arr, $fn = fn);
            // Porca sextavada + anel azul de trava (Parlock)
            color(cor_aco_zincado)
                translate([0, 0, L + e_arr])
                    cylinder(h = h_porca, d = d_cab, $fn = 6);
            color([0.12, 0.38, 0.78])
                translate([0, 0, L + e_arr + h_porca])
                    cylinder(h = h_nylon, d = d * 1.48, $fn = fn);
        }
    }
}

// Bucha tubular de aço soldada internamente no metalon (impede amassamento e ovalização)
// Renderizada levemente saliente (+0.6 mm cada face) para visualização realista da solda/colar
module bucha_tubular(p1, p2, d_ext = 16, d_int = 10.4, saliencia = 0.6, fn = 20) {
    v = p2 - p1;
    L = norm(v);
    if (L > 0.001) {
        orientar_z(p1, p2)
            color(cor_bucha)
                translate([0, 0, -saliencia])
                    difference() {
                        cylinder(h = L + 2 * saliencia, d = d_ext, $fn = fn);
                        translate([0, 0, -1])
                            cylinder(h = L + 2 * saliencia + 2, d = d_int, $fn = fn);
                    }
    }
}

// Arruela de deslize em Nylon/Tecnil (entre peças rotativas do pantógrafo)
module arruela_tecnil(p1, p2, d_ext = 24, d_int = 10.4, fn = 24) {
    v = p2 - p1;
    L = norm(v);
    if (L > 0.001) {
        orientar_z(p1, p2)
            color(cor_tecnil)
                difference() {
                    cylinder(h = L, d = d_ext, $fn = fn);
                    translate([0, 0, -0.5])
                        cylinder(h = L + 1, d = d_int, $fn = fn);
                }
    }
}

// Nervura triangular de reforço (gusset) em chapa de aço no plano Y-Z, centrada em x_c
module nervura_yz(x_c, p0_yz, p1_yz, p2_yz, esp = 4) {
    translate([x_c - esp / 2, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = esp)
                polygon([p0_yz, p1_yz, p2_yz]);
}

// Nervura triangular de reforço (gusset) no plano X-Z, centrada em y_c
module nervura_xz(y_c, p0_xz, p1_xz, p2_xz, esp = 4) {
    translate([0, y_c + esp / 2, 0])
        rotate([90, 0, 0])
            linear_extrude(height = esp)
                polygon([p0_xz, p1_xz, p2_xz]);
}

// Suporte em "U" (duplo cisalhamento / clevis) centrado no furo (xc, yc, zc),
// com abertura voltada na direção eixo X para receber olhal do pistão (espessura interna vao_x)
// Base traseira apoiada em y_base (ou z_base) definida pelas abas em X
module clevis_pistao_x(xc, yc, zc, vao_x = 16, esp_chapa = 4, r_orelha = 12, d_furo = 10, comp_base = 20, dir_base_y = -1) {
    larg_tot = vao_x + 2 * esp_chapa;
    // Duas abas paralelas no plano Y-Z (duplo cisalhamento)
    for (sx = [-1, 1]) {
        x_aba = xc + sx * (vao_x / 2 + esp_chapa / 2);
        translate([x_aba - esp_chapa / 2, yc, zc])
            rotate([0, 90, 0])
                difference() {
                    hull() {
                        cylinder(h = esp_chapa, r = r_orelha, $fn = 20);
                        translate([0, dir_base_y * comp_base, 0])
                            cube([2 * r_orelha, 2, esp_chapa], center = true);
                    }
                    translate([0, 0, -1])
                        cylinder(h = esp_chapa + 2, d = d_furo, $fn = 18);
                }
    }
    // Fundo do "U" fechando as duas abas
    translate([xc - larg_tot / 2,
               yc + (dir_base_y < 0 ? (-comp_base - esp_chapa) : comp_base),
               zc - r_orelha])
        cube([larg_tot, esp_chapa, 2 * r_orelha]);
}

// Olhal de extremidade de pistão a gás (olhal preto + bucha metálica interna)
module olhal_pistao(p_centro, d_ext = 20, d_furo = 10, esp = 14, fn = 20) {
    translate(p_centro)
        rotate([0, 90, 0]) {
            color(cor_pistao_cil)
                difference() {
                    cylinder(h = esp, d = d_ext, center = true, $fn = fn);
                    cylinder(h = esp + 2, d = d_furo + 2, center = true, $fn = fn);
                }
            color(cor_bucha)
                difference() {
                    cylinder(h = esp + 0.6, d = d_furo + 2.4, center = true, $fn = fn);
                    cylinder(h = esp + 2, d = d_furo, center = true, $fn = fn);
                }
        }
}

// Batente de borracha cilíndrico com chapa metálica de base e prisioneiro
// p_contato = ponto onde o braço encosta na borracha; dir_normal = vetor unitário apontando da borracha para a base
module batente_borracha_realista(p_contato, dir_normal, d = 20, h_borr = 12, fn = 20) {
    u = dir_normal / norm(dir_normal);
    p_base = p_contato + u * h_borr;
    p_chapa = p_base + u * 4;
    // Cilindro de borracha
    color([0.12, 0.12, 0.13])
        orientar_z(p_contato, p_base)
            cylinder(h = h_borr, d = d, $fn = fn);
    // Base metálica vulcanizada + porca de fixação
    color(cor_aco_zincado)
        orientar_z(p_base, p_chapa)
            cylinder(h = 4, d = d + 2, $fn = fn);
    color(cor_parafuso)
        orientar_z(p_chapa, p_chapa + u * 8)
            cylinder(h = 8, d = 8, $fn = 6);
}

// Cantoneira de aço (3 mm) para fixação na parede + bucha S10 e parafuso sextavado
// x_tubo = face interna da coluna/pé (lado voltado para o centro da mesa), dir_aba = -1 (para centro em X>0)
module cantoneira_parede_realista(x_face_interna, z_c, dir_aba = -1, aba_parede = 45, aba_tubo = 35, alt = 50, esp = 3) {
    x_parede_min = (dir_aba < 0) ? (x_face_interna - aba_parede) : x_face_interna;
    x_tubo_min   = (dir_aba < 0) ? (x_face_interna - esp) : x_face_interna;
    x_furo       = x_face_interna + dir_aba * (aba_parede * 0.58);

    color(cor_mesa_metal) {
        // Aba encostada na parede (Y = 0..esp)
        caixa(x_parede_min, 0, z_c - alt / 2, aba_parede, esp, alt);
        // Aba soldada no pé/coluna (Y = 0..aba_tubo)
        caixa(x_tubo_min, 0, z_c - alt / 2, esp, aba_tubo, alt);
        // Nervura pequena de enrijecimento no canto da cantoneira
        translate([x_face_interna + dir_aba * 16, 0, z_c - alt / 2])
            cube([16, 16, esp]);
    }
    // Bucha S10 entrando na parede (Y < 0) + parafuso sextavado c/ arruela
    translate([x_furo, 0, z_c])
        rotate([90, 0, 0]) {
            color([0.65, 0.68, 0.72])
                cylinder(h = 50, d = 10, $fn = 16);
        }
    color(cor_aco_zincado)
        translate([x_furo, esp, z_c])
            rotate([-90, 0, 0])
                cylinder(h = 2, d = 20, $fn = 18);
    color(cor_parafuso)
        translate([x_furo, esp + 2, z_c])
            rotate([-90, 0, 0])
                cylinder(h = 6, d = 14, $fn = 6);
}

// Pino trava rápida de segurança Ø10 mm com argola vermelha e pino-trava (cupilha)
module pino_trava_rapida_realista(x_ext, x_int, y_c, z_c, d = 10) {
    // Corpo do pino (aço inox/cromado)
    color(cor_pistao_haste)
        cilindro_entre([x_ext, y_c, z_c], [x_int, y_c, z_c], d, fn = 20);
    // Cabeça/batente externo + argola de puxar vermelha
    dir_x = (x_ext > x_int) ? 1 : -1;
    color(cor_alca) {
        cilindro_entre([x_ext, y_c, z_c], [x_ext + dir_x * 10, y_c, z_c], d + 6, fn = 20);
        translate([x_ext + dir_x * 18, y_c, z_c])
            rotate([90, 0, 0])
                difference() {
                    cylinder(h = 4, d = 26, center = true, $fn = 24);
                    cylinder(h = 6, d = 18, center = true, $fn = 24);
                }
    }
}

// Atuador linear elétrico DC realista no plano Y-Z (p_base[0] == p_topo[0])
// Usa rotação única em torno de X para evitar inversão da caixa do motor quando a inclinação cruza 0°.
// dir_motor_y = -1 -> caixa do motor apontada para trás (-Y, parede) | +1 -> para frente (+Y)
// invertido = false -> motor na base (p_base) | true -> motor no topo (p_topo, haste descendo)
module atuador_linear_yz(p_base, p_topo, curso = 200, l_min = 305, d_tubo = 28, d_haste = 16,
                         dir_motor_y = -1, invertido = false, esp_olhal = 14, d_furo = 8) {
    dy = p_topo[1] - p_base[1];
    dz = p_topo[2] - p_base[2];
    L  = sqrt(dy * dy + dz * dz);
    rot_x = -atan2(dy, dz); // alinha +Z local de p_base -> p_topo sem flip
    fora_curso = (L < l_min - 0.5) || (L > l_min + curso + 0.5);

    // Olhais de extremidade (furo eixo X)
    olhal_pistao(p_base, d_ext = 20, d_furo = d_furo, esp = esp_olhal);
    olhal_pistao(p_topo, d_ext = 20, d_furo = d_furo, esp = esp_olhal);

    // Dimensões típicas de atuador linear DC 500 N (ex.: tipo JS-TGZ-U1)
    olhal_off  = 14;
    caixa_h    = 46;
    caixa_w_x  = 34;
    caixa_d_y  = 40;
    motor_d    = 44;
    motor_comp = 72; // projeção lateral do motor a partir da face da caixa (~82 mm do eixo do tubo)
    tubo_len   = max(60, l_min - 2 * olhal_off - caixa_h + 12);

    translate(p_base)
        rotate([rot_x, 0, 0]) {
            if (!invertido) {
                // Caixa de engrenagens + motor DC na base (embaixo)
                color(fora_curso ? [0.85, 0.15, 0.15] : cor_atuador_motor) {
                    translate([-caixa_w_x / 2, -caixa_d_y / 2, olhal_off])
                        cube([caixa_w_x, caixa_d_y, caixa_h]);
                    // Cilindro do motor DC perpendicular ao tubo (apontando para dir_motor_y)
                    translate([0, dir_motor_y * (caixa_d_y / 2 - 4), olhal_off + caixa_h / 2])
                        rotate([-dir_motor_y * 90, 0, 0])
                            cylinder(h = motor_comp, d = motor_d, $fn = 24);
                }
                // Tubo externo de alumínio (corpo do fuso)
                color(fora_curso ? [0.90, 0.25, 0.20] : cor_atuador_tubo) {
                    translate([0, 0, olhal_off + caixa_h])
                        cylinder(h = tubo_len, d = d_tubo, $fn = 24);
                    // Colar / retentor da ponta do tubo
                    translate([0, 0, olhal_off + caixa_h + tubo_len])
                        cylinder(h = 8, d = d_tubo + 3, $fn = 24);
                }
                // Haste telescópica cromada indo até o olhal superior
                z_haste_ini = olhal_off + caixa_h + tubo_len + 8;
                if (L - olhal_off > z_haste_ini) {
                    color(cor_pistao_haste)
                        translate([0, 0, z_haste_ini])
                            cylinder(h = (L - olhal_off) - z_haste_ini, d = d_haste, $fn = 20);
                }
            } else {
                // Montagem invertida: caixa/motor no topo (próximo a p_topo) e haste descendo até p_base
                z_caixa_ini = L - olhal_off - caixa_h;
                z_tubo_ini  = z_caixa_ini - tubo_len;
                color(fora_curso ? [0.85, 0.15, 0.15] : cor_atuador_motor) {
                    translate([-caixa_w_x / 2, -caixa_d_y / 2, z_caixa_ini])
                        cube([caixa_w_x, caixa_d_y, caixa_h]);
                    translate([0, dir_motor_y * (caixa_d_y / 2 - 4), z_caixa_ini + caixa_h / 2])
                        rotate([-dir_motor_y * 90, 0, 0])
                            cylinder(h = motor_comp, d = motor_d, $fn = 24);
                }
                color(fora_curso ? [0.90, 0.25, 0.20] : cor_atuador_tubo) {
                    translate([0, 0, z_tubo_ini])
                        cylinder(h = tubo_len, d = d_tubo, $fn = 24);
                    translate([0, 0, z_tubo_ini - 8])
                        cylinder(h = 8, d = d_tubo + 3, $fn = 24);
                }
                if (z_tubo_ini - 8 > olhal_off) {
                    color(cor_pistao_haste)
                        translate([0, 0, olhal_off])
                            cylinder(h = (z_tubo_ini - 8) - olhal_off, d = d_haste, $fn = 20);
                }
            }
        }
}


