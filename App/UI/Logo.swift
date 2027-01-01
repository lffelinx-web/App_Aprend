import SwiftUI

/// El nombre de la app, con una órbita que cruza la A y la cabeza de Gis como planeta: con una bolita se parecía a otras marcas. Las letras salen de Figtree (licencia OFL), convertidas en trazos.
struct LogoAxonauta: View {
    /// Lo que gira en la órbita.
    enum Planeta { case bola, gis }

    var letra = Color.tinta
    /// De la punta de abajo a la de arriba.
    var anillo = [Color(hex: 0xF78FA3), Color(hex: 0xF0566F)]
    var planeta = Planeta.gis

    /// Sobre el cielo del camino.
    static let deNoche = LogoAxonauta(letra: .white, anillo: [Color(hex: 0xFFA9B8), Color(hex: 0xFF6F88)])
    /// Sobre el amarillo, con un rosa más fuerte para que se distinga.
    static let enAmarillo = LogoAxonauta(anillo: [Color(hex: 0xE8486A), .rosa])

    private static let caja = CGSize(width: 4465, height: 736)
    private static let sol = CGPoint(x: 724, y: 97)
    private static let a = Lienzo.camino("M7 693H142L345 155L548 693H683L413 7H277Z")
    private static let aro = Lienzo.camino("M740 97C709 43 505 103 284 231C63 359 -91 505 -60 559C-29 613 175 553 396 425C617 297 771 151 740 97ZM722 94C700 55 512 120 303 241C94 362 -57 492 -34 531C-12 571 177 506 386 385C595 264 745 134 722 94Z")
    /// La órbita se parte a lo largo: una mitad pasa por enfrente de la A y la otra, por atrás.
    private static let enfrente = Lienzo.camino("M-180 628L860 28L972 222L-68 822Z")
    private static let atras = Lienzo.camino("M-180 628L860 28L748 -166L-292 434Z")
    private static let letras = Lienzo.camino("M732 700 918 441 745 200H891L986 340L1080 200H1226L1055 442L1238 700H1091L986 542L880 700ZM1536 712Q1460 712 1401 678Q1342 645 1309 586Q1276 527 1276 450Q1276 373 1309 314Q1341 255 1400 222Q1459 188 1534 188Q1610 188 1669 222Q1728 255 1761 314Q1793 373 1793 450Q1793 527 1761 586Q1728 645 1670 678Q1611 712 1536 712ZM1536 598Q1575 598 1604 579Q1633 560 1650 527Q1667 494 1667 450Q1667 406 1650 373Q1633 340 1603 321Q1573 302 1534 302Q1495 302 1466 321Q1436 340 1419 373Q1402 406 1402 450Q1402 493 1419 527Q1436 560 1467 579Q1497 598 1536 598ZM1880 700V200H1997L2002 269Q2026 230 2064 209Q2102 188 2150 188Q2210 188 2252 212Q2294 236 2317 287Q2339 337 2338 417V700H2215V444Q2215 390 2202 360Q2189 330 2167 317Q2145 305 2115 304Q2062 303 2033 338Q2004 372 2004 438V700ZM2604 712Q2515 712 2465 672Q2416 632 2416 559Q2416 480 2469 439Q2522 399 2618 399H2739Q2733 349 2709 322Q2686 296 2642 296Q2608 296 2582 311Q2555 325 2537 355L2428 317Q2443 284 2470 255Q2497 225 2539 207Q2582 188 2642 188Q2717 188 2767 217Q2816 246 2841 298Q2865 351 2864 424L2861 700H2746L2744 641Q2724 675 2689 694Q2654 712 2604 712ZM2624 608Q2657 608 2684 593Q2711 577 2727 552Q2742 526 2742 497V492H2659Q2594 492 2568 508Q2542 525 2542 555Q2542 580 2564 594Q2585 608 2624 608ZM3146 712Q3087 712 3045 688Q3003 664 2981 613Q2958 563 2958 483V200H3082V456Q3082 510 3095 540Q3107 570 3130 583Q3152 595 3182 596Q3235 596 3264 562Q3293 527 3293 462V200H3417V700H3300L3295 631Q3270 670 3233 691Q3195 712 3146 712ZM3734 712Q3653 712 3610 672Q3568 631 3568 556V306H3487V200H3568V44H3692V200H3821V306H3692V530Q3692 564 3707 581Q3722 597 3751 597Q3761 597 3773 593Q3785 589 3799 579L3843 673Q3818 691 3790 701Q3762 712 3734 712ZM4086 712Q3997 712 3947 672Q3898 632 3898 559Q3898 480 3951 439Q4004 399 4100 399H4221Q4215 349 4191 322Q4168 296 4124 296Q4090 296 4064 311Q4037 325 4019 355L3910 317Q3925 284 3952 255Q3979 225 4021 207Q4064 188 4124 188Q4199 188 4249 217Q4298 246 4323 298Q4347 351 4346 424L4343 700H4228L4226 641Q4206 675 4171 694Q4136 712 4086 712ZM4106 608Q4139 608 4166 593Q4193 577 4209 552Q4224 526 4224 497V492H4141Q4076 492 4050 508Q4024 525 4024 555Q4024 580 4046 594Q4067 608 4106 608Z")

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / Self.caja.width, y: tam.width / Self.caja.width)
            c.translateBy(x: 70, y: 14)
            let color = GraphicsContext.Shading.linearGradient(Gradient(colors: anillo), startPoint: CGPoint(x: -60, y: 559), endPoint: Self.sol)
            let halo = Path(ellipseIn: CGRect(x: Self.sol.x, y: Self.sol.y, width: 0, height: 0).insetBy(dx: planeta == .gis ? -118 : -84, dy: planeta == .gis ? -104 : -84))
            // Cada corte deja un hilo de fondo entre la A y la órbita.
            c.drawLayer { g in
                g.clip(to: Self.atras)
                g.fill(Self.aro, with: color, style: FillStyle(eoFill: true))
                g.blendMode = .destinationOut
                g.fill(Self.a, with: .color(.black))
                g.stroke(Self.a, with: .color(.black), style: StrokeStyle(lineWidth: 44, lineJoin: .round))
                g.fill(halo, with: .color(.black))
            }
            c.drawLayer { g in
                g.fill(Self.a, with: .color(letra))
                g.stroke(Self.a, with: .color(letra), style: StrokeStyle(lineWidth: 14, lineJoin: .round))
                g.clip(to: Self.enfrente)
                g.blendMode = .destinationOut
                g.fill(Self.aro, with: .color(.black), style: FillStyle(eoFill: true))
                g.stroke(Self.aro, with: .color(.black), lineWidth: 44)
            }
            c.fill(Self.letras, with: .color(letra))
            c.drawLayer { g in
                g.clip(to: Self.enfrente)
                g.fill(Self.aro, with: color, style: FillStyle(eoFill: true))
                g.blendMode = .destinationOut
                g.fill(halo, with: .color(.black))
            }
            switch planeta {
            case .bola: c.fill(Path(ellipseIn: CGRect(x: Self.sol.x - 58, y: Self.sol.y - 58, width: 116, height: 116)), with: .color(anillo[1]))
            case .gis: cabecita(Lienzo(gc: c))
            }
        }
        .aspectRatio(Self.caja, contentMode: .fit)
        .accessibilityElement()
        .accessibilityLabel("Axonauta")
    }

    /// La cabeza de Gis con lo que se alcanza a ver en chiquito.
    private func cabecita(_ l: Lienzo) {
        l.en(Self.sol.x + 14, Self.sol.y - 16, escala: 1.38) { g in
            for (x, y, giro) in [(58.0, -22.0, -28.0), (66, 4, 4), (56, 28, 34)] {
                for espejo in [false, true] {
                    g.en(espejo ? -x : x, y, giro: espejo ? -giro : giro, espejo: espejo) { $0.linea("M0 0L36 0M18 0L26 -14M20 0L28 13", Color(hex: 0xF5647F), 13, redonda: true) }
                }
            }
            g.elipse(0, 0, 76, 54, Color(hex: 0xB07FE3))
            for x in [-31.0, 31] { g.elipse(x, -3, 8, 12, .tinta) }
            g.linea("M-15 14Q0 29 15 14", .tinta, 7, redonda: true)
            for (x, y, r) in [(-12.0, -35.0, 5.5), (6, -39, 4), (20, -33, 5)] { g.elipse(x, y, r, r, .amarillo) }
        }
    }
}
