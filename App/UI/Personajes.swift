import SwiftUI

/// Gis, el ajolote que da las clases. Respira, parpadea y saluda mientras está en pantalla.
struct GisView: View {
    var cara = Cara.feliz
    var pose = Pose.gis
    var figura = Figura.clase
    /// Volando no deja sombra en el suelo.
    var enVuelo = false

    enum Figura {
        /// Como da las clases.
        case clase
        /// En su traje de astronauta, para el camino y el despegue.
        case traje
        /// Se asoma detrás de un borde.
        case asomado

        var tamano: CGSize {
            switch self {
            case .clase: CGSize(width: 248, height: 240)
            case .traje: CGSize(width: 252, height: 298)
            case .asomado: CGSize(width: 240, height: 180)
            }
        }
    }

    /// Altura del borde en el que se apoya cuando se asoma. Lo que sigue son las puntas de los dedos.
    static let orilla = 168.0

    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    var body: some View {
        let quieto = sinMovimiento || Pruebas.activas
        TimelineView(.animation(minimumInterval: 1 / 30, paused: quieto)) { linea in
            let t = quieto ? 0 : linea.date.timeIntervalSinceReferenceDate
            Canvas { gc, tam in
                var c = gc
                c.scaleBy(x: tam.width / figura.tamano.width, y: tam.width / figura.tamano.width)
                switch figura {
                case .clase:
                    c.translateBy(x: 4, y: -12 + sin(t * 2) * 2)
                    dibujar(Lienzo(gc: c), t)
                case .traje:
                    c.translateBy(x: 6, y: 18)
                    conTraje(Lienzo(gc: c), t)
                case .asomado: asomado(Lienzo(gc: c), t)
                }
            }
        }
        .aspectRatio(figura.tamano, contentMode: .fit)
        .accessibilityHidden(true)
    }

    // Los mismos colores que el ícono de la app.
    private static let violeta = Color(hex: 0xA877DF), brillo = Color(hex: 0xC08EEA), sombra = Color(hex: 0x8656C4), claro = Color(hex: 0xE3D2F8)
    private static let branquia = Color(hex: 0xF5647F), chapa = Color(hex: 0xFF7FB2)

    private func dibujar(_ l: Lienzo, _ t: Double) {
        typealias G = GisView
        l.forma("M140 214Q206 238 226 186Q236 150 206 132Q216 164 190 180Q166 192 142 180z", G.sombra)
        l.linea("M150 206Q202 218 214 180Q216 164 212 152", G.branquia.opacity(0.7), 6, redonda: true)
        branquias(l)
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
        cabeza(l, t)

        l.forma("M78 142Q120 162 162 142L166 156Q120 178 74 156z", .amarillo)
        l.forma("M108 162L120 192L134 162z", .amarillo)
        for (x, y) in [(112.0, 162.0), (96, 157), (130, 162), (146, 156), (120, 174)] { l.elipse(x, y, 2.5, 2.5, .white) }
        if pose == .barbilla { brazoDerecho(l, t) }
    }

    private func cabeza(_ l: Lienzo, _ t: Double) {
        typealias G = GisView
        l.gc.fill(Path(ellipseIn: CGRect(x: 37, y: 29, width: 166, height: 116)), with: .linearGradient(
            Gradient(stops: [.init(color: G.brillo, location: 0), .init(color: G.violeta, location: 0.62), .init(color: G.sombra, location: 1)]),
            startPoint: CGPoint(x: 120, y: 28), endPoint: CGPoint(x: 120, y: 146)))
        for (x, y, r) in [(100.0, 47.0, 5.6), (115, 41, 3.3), (132, 51, 4.3), (144, 44, 3.2), (121, 59, 3), (55, 69, 3.4), (185, 69, 3.4)] { l.elipse(x, y, r, r, .amarillo) }
        l.elipse(63, 105, 12, 7.6, G.chapa)
        l.elipse(177, 105, 12, 7.6, G.chapa)
        ojos(l, cerrados: t.truncatingRemainder(dividingBy: 4.2) > 4.05)
        boca(l)
    }

    /// En su traje de astronauta. La cabeza se une al traje por el cuello y el paliacate: sin ellos parece que flota.
    private func conTraje(_ l: Lienzo, _ t: Double) {
        typealias G = GisView
        let blanco = Color(hex: 0xF6F9FF), gris = Color(hex: 0xC6D4EE), aro = Color(hex: 0x9DB2D8), guante = Color(hex: 0x7646B4)
        if !enVuelo { l.elipse(120, 268, 72, 10, Color(hex: 0x3A1030).opacity(0.25)) }
        l.forma("M150 236Q206 250 224 206Q232 180 216 160Q214 196 188 206Q168 212 150 204z", gris)
        l.forma("M216 160Q246 178 230 214Q216 244 184 242Q218 228 220 192Q221 174 216 160z", G.branquia)
        l.linea("M100 236V248M140 236V248", gris, 38, redonda: true)
        l.forma("M74 268Q72 244 98 244Q117 244 117 268z", guante)
        l.forma("M123 268Q123 244 142 244Q168 244 166 268z", guante)
        l.en(84, 180, giro: t == 0 ? 0 : sin(t * 3) * 5) { b in
            b.linea("M0 0Q-36 24-56 2", gris, 27, redonda: true)
            b.elipse(-64, -8, 14, 14, guante)
            b.linea("M-74-16L-80-23M-65-20L-66-30M-55-17L-50-26", guante, 10, redonda: true)
        }
        l.forma("M78 160Q62 216 78 238Q88 250 120 250Q152 250 162 238Q178 216 162 160z", blanco)
        l.forma("M163 160Q179.5 216 163 239Q152 251 127 250.5Q150 232 146 160z", gris)
        l.linea("M164 182Q184 192 178 212", Color(hex: 0xAFC1E3), 26, redonda: true)
        l.elipse(175, 221, 15, 15, guante)
        l.rect(88, 196, 48, 30, .white, radio: 10)
        l.marco(88, 196, 48, 30, gris, 4, radio: 10)
        l.elipse(102, 211, 6, 6, .amarillo)
        l.linea("M115 206h10M115 216h10", G.violeta, 5, redonda: true)

        let vidrio = Path(ellipseIn: CGRect(x: 0, y: -12, width: 240, height: 184))
        l.elipse(120, 165, 64, 18, aro)
        l.gc.fill(vidrio, with: .color(Color(hex: 0x33609F).opacity(0.8)))
        l.forma("M64 116Q76 146 64 170H176Q164 146 176 116z", G.sombra)
        l.forma("M66 140Q120 168 174 140Q178 152 176 166Q120 190 64 166Q62 152 66 140z", .amarillo)
        for (x, y) in [(76.0, 153.0), (97, 160), (120, 162), (143, 160), (164, 153)] { l.elipse(x, y, 2.6, 2.6, .white) }
        l.en(12, 20.7 + sin(t * 2) * 1.2, escala: 0.9) {
            branquias($0, [(188, 58, -38), (196, 84, -6), (188, 108, 14)], escala: 0.8)
            cabeza($0, t)
        }
        l.gc.stroke(vidrio, with: .color(Color(hex: 0xE6F0FF)), lineWidth: 6)
        l.linea("M54 168Q120 196 186 168", aro, 15, redonda: true)
        l.linea("M54 163Q120 191 186 163", blanco, 14, redonda: true)
        l.linea("M34 36Q52 12 84 3", .white, 9, redonda: true)
    }

    /// Asomado, con las manos apoyadas en un borde que pasa por `orilla`.
    private func asomado(_ l: Lienzo, _ t: Double) {
        typealias G = GisView
        var arriba = l.gc
        arriba.clip(to: Path(CGRect(x: 0, y: 0, width: 240, height: G.orilla)))
        let cuerpo = Lienzo(gc: arriba)
        cuerpo.forma("M84 120Q76 190 90 230H150Q164 190 156 120z", G.violeta)
        cuerpo.linea("M92 158Q58 158 52 176M148 158Q182 158 188 176", G.violeta, 18, redonda: true)
        cuerpo.forma("M120 148Q142 150 142 200H98Q98 150 120 148z", G.claro)
        cuerpo.en(0, sin(t * 2) * 1.5) {
            branquias($0)
            cabeza($0, t)
        }
        for x in [52.0, 188] { for (dx, dy) in [(-13.0, 3.0), (0, 0), (13, 3)] { l.elipse(x + dx, 164 + dy, 9, 12, G.violeta) } }
    }

    private func branquias(_ l: Lienzo, _ lugares: [(Double, Double, Double)] = [(190, 62, -34), (196, 88, 2), (190, 112, 30)], escala: Double = 0.86) {
        for (x, y, giro) in lugares {
            branquia(l, x, y, giro: giro, escala: escala, espejo: false)
            branquia(l, 240 - x, y, giro: -giro, escala: escala, espejo: true)
        }
    }

    /// Una branquia con forma de coral, dibujada hacia la derecha.
    private func branquia(_ l: Lienzo, _ x: Double, _ y: Double, giro: Double, escala: Double, espejo: Bool) {
        l.en(x, y, escala: escala, giro: giro, espejo: espejo) { b in
            b.linea("M-6 0L40-2", GisView.branquia, 14, redonda: true)
            b.linea("M16-2Q20-9 21-16M28-3Q34-11 36-20M20 2Q28 7 33 13", GisView.branquia, 11, redonda: true)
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
        if cara == .risa { return l.linea("M70 88q11-15 22 0M148 88q11-15 22 0", .tinta, 6, redonda: true) }
        if cerrados { return l.linea("M73 86h18M149 86h18", .tinta, 5, redonda: true) }
        for x in [82.0, 158] {
            if cara == .sorpresa {
                l.elipse(x, 84, 12, 13, .white)
                l.elipse(x, 84, 6.5, 8.5, .tinta)
            } else {
                l.elipse(x, 85, 6.5, 10.5, .tinta)
            }
        }
        if cara == .piensa { l.linea("M70 66q11-7 23-3M147 60q12-4 23 4", .tinta, 5, redonda: true) }
    }

    private func boca(_ l: Lienzo) {
        switch cara {
        case .risa:
            l.forma("M96 102H144Q141 128 120 128Q99 128 96 102z", .tinta)
            l.forma("M106 121Q120 112 134 121Q129 128 120 128Q111 128 106 121z", GisView.branquia)
        case .sorpresa: l.elipse(120, 112, 8, 10, .tinta)
        case .feliz: l.linea("M104 105Q120 122 136 105", .tinta, 5.5, redonda: true)
        case .piensa: l.linea("M108 111Q120 107 132 112", .tinta, 5.5, redonda: true)
        case .anima: l.linea("M106 107Q120 118 134 107", .tinta, 5.5, redonda: true)
        }
    }
}

/// La alumna que se atreve a preguntar.
struct Estela: View {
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
