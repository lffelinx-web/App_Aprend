import SwiftUI

/// Gis, el ajolote que da las clases. Respira, parpadea y saluda mientras está en pantalla.
struct GisView: View {
    var cara = Cara.feliz
    var pose = Pose.gis
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    var body: some View {
        let quieto = sinMovimiento || Pruebas.activas
        TimelineView(.animation(minimumInterval: 1 / 30, paused: quieto)) { linea in
            let t = quieto ? 0 : linea.date.timeIntervalSinceReferenceDate
            Canvas { gc, tam in
                var c = gc
                c.scaleBy(x: tam.width / 248, y: tam.width / 248)
                c.translateBy(x: 4, y: -12 + sin(t * 2) * 2)
                dibujar(Lienzo(gc: c), t)
            }
        }
        .aspectRatio(248.0 / 240, contentMode: .fit)
        .accessibilityHidden(true)
    }

    private static let violeta = Color(hex: 0x8F6FC9), claro = Color(hex: 0xD9C9F3), sombra = Color(hex: 0x7355AD), branquia = Color(hex: 0xFF6F91)

    private func dibujar(_ l: Lienzo, _ t: Double) {
        typealias G = GisView
        l.forma("M140 214Q206 238 226 186Q236 150 206 132Q216 164 190 180Q166 192 142 180z", G.sombra)
        l.linea("M150 206Q202 218 214 180Q216 164 212 152", G.branquia.opacity(0.7), 6, redonda: true)
        for (x, espejo) in [(56.0, true), (184, false)] {
            for giro in [38.0, 4, -30] { branquias(l, x, giro: espejo ? giro : -giro, espejo: espejo) }
        }
        l.elipse(98, 240, 20, 10, G.sombra)
        l.elipse(144, 240, 20, 10, G.sombra)
        if pose == .arriba {
            brazo(l, "M84 164Q44 156 34 122")
            mano(l, 33, 117)
        } else {
            brazo(l, "M84 162Q60 176 62 200")
            l.elipse(62, 202, 11, 11, G.violeta)
        }
        if pose != .barbilla { brazoDerecho(l, t) }

        l.forma("M80 140Q66 232 98 240H142Q174 232 160 140z", G.violeta)
        l.forma("M120 156Q148 158 146 204Q142 232 120 232Q98 232 94 204Q92 158 120 156z", G.claro)
        l.forma("M38 84Q36 30 120 30Q204 30 202 84Q200 142 120 144Q40 142 38 84z", G.violeta)
        l.forma("M44 104Q58 142 120 144Q182 142 196 104Q176 128 120 130Q64 128 44 104z", G.sombra.opacity(0.45))
        for (x, y, r) in [(104.0, 48.0, 4.5), (120, 42, 3), (138, 50, 4), (126, 58, 2.5), (54, 70, 3), (188, 72, 3), (150, 44, 2.5)] { l.elipse(x, y, r, r, .amarillo) }
        l.elipse(60, 106, 12, 8, G.branquia.opacity(0.55))
        l.elipse(180, 106, 12, 8, G.branquia.opacity(0.55))
        ojos(l, cerrados: t.truncatingRemainder(dividingBy: 4.2) > 4.05)
        boca(l)

        l.forma("M78 142Q120 162 162 142L166 156Q120 178 74 156z", .amarillo)
        l.forma("M108 162L120 192L134 162z", .amarillo)
        for (x, y) in [(112.0, 162.0), (96, 157), (130, 162), (146, 156), (120, 174)] { l.elipse(x, y, 2.5, 2.5, .white) }
        if pose == .barbilla { brazoDerecho(l, t) }
    }

    private func branquias(_ l: Lienzo, _ x: Double, giro: Double, espejo: Bool) {
        l.en(x, 80, giro: giro, espejo: espejo) { b in
            b.forma("M0-8Q26-17 54-2Q56 2 52 4Q26 17 0 8z", GisView.branquia)
            b.linea("M16-10l3-9M28-11l5-9M40-8l7-7M16 10l3 9M28 11l5 9M40 8l7 7", GisView.branquia, 6, redonda: true)
            b.linea("M4 0H44", Color(hex: 0xD94873), 4, redonda: true)
        }
    }

    private func brazo(_ l: Lienzo, _ svg: String) { l.linea(svg, GisView.violeta, 18, redonda: true) }

    private func mano(_ l: Lienzo, _ x: Double, _ y: Double) {
        l.elipse(x, y, 11, 11, GisView.violeta)
        for (dx, dy) in [(-9.0, -9.0), (0, -13), (9, -9)] { l.elipse(x + dx, y + dy, 5.5, 5.5, GisView.violeta) }
    }

    private func brazoDerecho(_ l: Lienzo, _ t: Double) {
        switch pose {
        case .gis:
            l.en(208, 134, giro: 18) { $0.rect(-4.5, -34, 9, 32, .white, radio: 3) }
            brazo(l, "M156 164Q194 168 206 142")
            mano(l, 207, 138)
        case .baja:
            brazo(l, "M156 162Q180 176 178 200")
            l.elipse(178, 202, 11, 11, GisView.violeta)
        case .saluda:
            l.en(160, 166, giro: t == 0 ? 0 : 7 + sin(t * 6) * 8) { b in
                brazo(b, "M-4-2Q36-6 50-38")
                mano(b, 52, -44)
            }
        case .barbilla:
            brazo(l, "M156 166Q190 168 172 142")
            l.elipse(164, 136, 11, 11, GisView.violeta)
        case .arriba:
            brazo(l, "M156 164Q196 156 206 122")
            mano(l, 207, 117)
        }
    }

    private func ojos(_ l: Lienzo, cerrados: Bool) {
        if cara == .risa { return l.linea("M64 88q12-15 24 0M152 88q12-15 24 0", .tinta, 6, redonda: true) }
        if cerrados { return l.linea("M66 85h20M154 85h20", .tinta, 5, redonda: true) }
        for x in [76.0, 164] {
            if cara == .sorpresa {
                l.elipse(x, 82, 13, 13, .white)
                l.elipse(x, 82, 8, 8, .tinta)
            } else {
                l.elipse(x, 84, 10, 10, .tinta)
                l.elipse(x + 3, 80, 3.5, 3.5, .white)
            }
        }
        if cara == .piensa { l.linea("M64 66q12-7 24-3M152 60q12-5 24 3", .tinta, 5, redonda: true) }
    }

    private func boca(_ l: Lienzo) {
        switch cara {
        case .risa:
            l.forma("M92 104H148Q144 132 120 132Q96 132 92 104z", .tinta)
            l.forma("M104 124Q120 114 136 124Q130 132 120 132Q110 132 104 124z", GisView.branquia)
        case .sorpresa: l.elipse(120, 114, 10, 12, .tinta)
        case .feliz: l.linea("M94 106Q120 126 146 106", .tinta, 5.5, redonda: true)
        case .piensa: l.linea("M106 112Q120 108 134 114", .tinta, 5.5, redonda: true)
        case .anima: l.linea("M100 108Q120 120 140 108", .tinta, 5.5, redonda: true)
        }
    }
}

/// La alumna que se atreve a preguntar.
struct Vale: View {
    var sonrie = false

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 150, y: tam.height / 150)
            let l = Lienzo(gc: c)
            l.forma("M22 150Q22 112 75 112Q128 112 128 150z", .rosa)
            l.rect(62, 92, 26, 28, Color(hex: 0xB9754A), radio: 10)
            l.forma("M30 74Q24 18 76 16Q128 14 122 74Q126 104 112 108H38Q26 104 30 74z", .tinta)
            l.elipse(75, 70, 34, 38, Color(hex: 0xD08D5F))
            l.forma("M40 62Q46 32 78 34Q110 36 111 62Q88 58 76 44Q64 60 40 62z", .tinta)
            l.elipse(62, 72, 4.5, 4.5, .tinta)
            l.elipse(89, 72, 4.5, 4.5, .tinta)
            l.linea(sonrie ? "M54 58q7-5 14 0M82 58q7-5 14 0M62 88q13 12 26 0" : "M54 61q7-6 14-2M82 57q8-3 14 4M66 92q9-6 19 1", .tinta, 3, redonda: true)
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityHidden(true)
    }
}
