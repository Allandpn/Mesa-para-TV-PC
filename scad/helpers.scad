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
