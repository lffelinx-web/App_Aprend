import SwiftUI

/// Dibujos chicos de Inicio, Materias y el camino. Se trazan en un cuadro de 88 de ancho.
struct Ilustracion: View {
    let dibujo: (Lienzo) -> Void

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 88, y: tam.width / 88)
            dibujo(Lienzo(gc: c))
        }
        .accessibilityHidden(true)
    }

    static func lapiz(_ l: Lienzo) {
        l.en(44, 44, escala: 88.0 / 48, giro: 45) { b in
            b.forma("M-6 7L0 19L6 7Z", Color(hex: 0xF6DFBA))
            b.forma("M-2 15L0 19L2 15Z", .tinta)
            b.rect(-6, -13, 12, 20, .white)
            b.rect(-2, -13, 4, 20, Color(hex: 0xE4DFF0))
            b.forma("M-6-13V-16Q-6-20 0-20Q6-20 6-16V-13Z", .rosa)
        }
    }

    static func matraz(_ l: Lienzo) {
        l.en(0, 0, escala: 88.0 / 48) { b in
            let vidrio = "M20 9V19L10.5 35.5Q9 40 14 40H34Q39 40 37.5 35.5L28 19V9"
            b.forma(vidrio + "Z", .white)
            b.forma("M15 28H33L37.5 35.5Q39 40 34 40H14Q9 40 10.5 35.5Z", Color(hex: 0xA877DF))
            b.elipse(21, 34, 2.2, 2.2, .white)
            b.elipse(28, 32, 1.5, 1.5, .white)
            b.linea(vidrio + "M17 8.5H31", .tinta, 2.6, redonda: true)
        }
    }

    static func triangulo(_ l: Lienzo) {
        l.forma("M6 14V74H84Z", .white.opacity(0.16))
        l.linea("M6 60H20V74", .amarillo, 4)
        l.linea("M6 14V74H84Z", .white, 4)
    }

    static func pendulo(_ l: Lienzo) {
        l.linea("M44 14L14 60M44 14L74 60", .white.opacity(0.5), 2.5)
        l.linea("M44 14V66", .white, 3)
        l.linea("M14 12H74", .white, 6, redonda: true)
        l.elipse(14, 61, 8, 8, Color(hex: 0x9D74C9))
        l.elipse(74, 61, 8, 8, Color(hex: 0x9D74C9))
        l.elipse(44, 69, 9, 9, .amarillo)
    }

    /// El dibujo que lleva la roca del tema actual, centrado en el cero. Mide a lo más 290 × 66.
    static func tema(_ id: String, _ l: Lienzo) {
        switch id {
        case "signos":
            l.linea("M-124-10H124M-114-19L-124-10L-114-1M114-19L124-10L114-1", .tinta, 4.5, redonda: true)
            for i in -2...2 {
                let x = Double(i) * 48
                l.linea("M\(x)-19V-1", .tinta, 4.5, redonda: true)
                l.texto(num(i), i < 0 ? x - 5 : x, 20, 26)
            }
            for x in [-96.0, 96] {
                l.elipse(x, -10, 11, 11, .tinta)
                l.elipse(x, -10, 7.5, 7.5, .rosa)
            }
        case "fracciones":
            l.elipse(-44, 0, 32, 32, .white)
            l.gc.fill(Path { p in
                p.move(to: CGPoint(x: -44, y: 0))
                p.addArc(center: CGPoint(x: -44, y: 0), radius: 32, startAngle: .degrees(0), endAngle: .degrees(270), clockwise: false)
                p.closeSubpath()
            }, with: .color(.rosa))
            l.linea("M-76 0H-12M-44-32V32", .tinta, 4)
            l.aro(-44, 0, 32, .tinta, 4)
            l.texto("3", 38, -17, 30)
            l.linea("M22 0H54", .tinta, 4, redonda: true)
            l.texto("4", 38, 18, 30)
        case "jerarquia": fichas(["+", "−", "×", "÷"], .tinta, l)
        case "sucesiones": fichas(["3", "7", "11", "15"], .rosa, l)
        case "algebra": letrero("𝒙 + 3", 150, l)
        case "ecuaciones": letrero("2𝒙 + 3 = 11", 236, l)
        case "proporciones":
            l.rect(-128, -20, 164, 40, .white, radio: 8)
            l.rect(-128, -20, 41, 40, .rosa, radio: 8)
            for i in 1..<4 { l.linea("M\(-128 + i * 41)-20V20", .tinta, 3) }
            l.marco(-128, -20, 164, 40, .tinta, 4, radio: 8)
            l.texto("25 %", 90, 0, 32)
        case "graficas":
            l.linea("M-58-32V30H62", .tinta, 4.5, redonda: true)
            l.linea("M-50 22L48-26", .rosa, 5, redonda: true)
            for (x, y) in [(-26.0, 10.0), (0, -2.5), (26, -15)] { l.elipse(x, y, 7, 7, .rosa) }
        case "angulos":
            EscenaAngulos.acordeon(l, -84, 19, 66, 34)
            l.texto("34°", 52, 0, 38)
        case "triangulos":
            EscenaTriangulos.poligono(l, Poligono(puntos: [Lugar(0, 56), Lugar(76, 56), Lugar(30, 0)], ve: ""), centro: CGPoint(x: -60, y: 0), escala: 1)
            EscenaTriangulos.poligono(l, Poligono(puntos: [Lugar(0, 52), Lugar(80, 52), Lugar(104, 0), Lugar(24, 0)], ve: ""), centro: CGPoint(x: 62, y: 0), escala: 1)
        case "circulo":
            EscenaPatio.patio(l, base: 4, altura: 2, x: -112, y: 32, lado: 32)
            l.aro(74, 0, 36, .rosa, 7)
        case "datos":
            for (i, h) in [34.0, 58, 22].enumerated() {
                l.rect(-112 + Double(i) * 32, 32 - h, 25, h, [Color.rosa, .amarillo, .white][i], radio: 4)
                l.marco(-112 + Double(i) * 32, 32 - h, 25, h, .tinta, 3, radio: 4)
            }
            l.linea("M-122 34H-16", .tinta, 4, redonda: true)
            for (i, c) in [0, 1, 0, 2, 0].enumerated() { EscenaDatos.canica(l, c, 34 + Double(i % 3) * 34 + (i > 2 ? 17 : 0), i > 2 ? -13 : 17, 16) }
        default: break
        }
    }

    private static func fichas(_ textos: [String], _ color: Color, _ l: Lienzo) {
        for (i, t) in textos.enumerated() {
            let x = Double(i) * 74 - 111
            l.rect(x - 32, -30, 64, 60, color, radio: 14)
            l.texto(t, x, 0, 32, .white)
        }
    }

    private static func letrero(_ t: String, _ ancho: Double, _ l: Lienzo) {
        l.rect(-ancho / 2, -28, ancho, 56, .white, radio: 28)
        l.texto(t, 0, 0, 32)
    }
}

extension Tema {
    /// Símbolo del tema en las listas.
    var icono: String {
        ["signos": "plusminus", "fracciones": "chart.pie.fill", "jerarquia": "plus.forwardslash.minus", "sucesiones": "number",
         "algebra": "shippingbox.fill", "ecuaciones": "equal", "proporciones": "percent", "graficas": "chart.xyaxis.line", "angulos": "angle", "triangulos": "triangle", "circulo": "square.grid.3x2", "datos": "chart.bar.fill"][id] ?? "book.fill"
    }
}

/// Las rocas del camino, con dibujo plano.
enum Roca {
    struct Tono {
        let cara: Color
        let orilla: Color
        let lados: [Color]

        static let arena = Tono(cara: Color(hex: 0xF6DFBA), orilla: Color(hex: 0xDDB07A), lados: [Color(hex: 0x96603A), Color(hex: 0xAD7346), Color(hex: 0x82502E)])
        static let rosa = Tono(cara: Color(hex: 0xFBE9CB), orilla: .rosa, lados: [Color(hex: 0xA00F40), Color(hex: 0xB81450), Color(hex: 0x8A0B36)])
        static let gris = Tono(cara: Color(hex: 0xCFC9E6), orilla: Color(hex: 0xB3ABD3), lados: [Color(hex: 0x6C6397), Color(hex: 0x7D74A8), Color(hex: 0x5C5387)])
    }

    /// Contornos centrados en el cero, de 1 × 1. El último es el del tema actual.
    static let formas: [[(Double, Double)]] = [
        [(-0.500, 0.169), (-0.464, -0.076), (-0.362, -0.331), (-0.156, -0.500), (0.045, -0.415), (0.246, -0.267), (0.379, -0.068), (0.500, 0.169), (0.402, 0.339), (0.201, 0.466), (-0.067, 0.500), (-0.312, 0.441), (-0.446, 0.339)],
        [(-0.500, 0.073), (-0.403, -0.083), (-0.399, -0.233), (-0.249, -0.340), (-0.152, -0.460), (0.005, -0.500), (0.186, -0.417), (0.374, -0.293), (0.428, -0.100), (0.500, 0.100), (0.440, 0.273), (0.343, 0.417), (0.089, 0.500), (-0.152, 0.483), (-0.345, 0.383), (-0.478, 0.233)],
        [(-0.500, 0.092), (-0.439, -0.061), (-0.449, -0.271), (-0.282, -0.443), (-0.104, -0.500), (0.124, -0.416), (0.340, -0.347), (0.383, -0.187), (0.500, 0.004), (0.419, 0.195), (0.348, 0.378), (0.074, 0.500), (-0.180, 0.485), (-0.353, 0.370), (-0.409, 0.263)],
        [(-0.500, 0.000), (-0.427, -0.238), (-0.317, -0.369), (-0.152, -0.434), (-0.031, -0.500), (0.086, -0.492), (0.244, -0.352), (0.337, -0.230), (0.388, -0.066), (0.500, 0.123), (0.465, 0.295), (0.322, 0.393), (0.112, 0.500), (-0.097, 0.451), (-0.262, 0.336), (-0.372, 0.230)],
        [(-0.500, 0.153), (-0.399, -0.010), (-0.282, -0.180), (-0.196, -0.401), (-0.048, -0.500), (0.139, -0.500), (0.263, -0.412), (0.364, -0.310), (0.411, -0.129), (0.500, 0.065), (0.438, 0.221), (0.380, 0.357), (0.201, 0.459), (0.045, 0.500), (-0.111, 0.432), (-0.298, 0.337)],
    ]

    /// `grueso` es cuánto se ve del costado; `marco`, qué tanto de la orilla tapa la cara.
    static func dibujar(_ l: Lienzo, _ forma: Int, x: Double, y: Double, ancho: Double, alto: Double, grueso: Double, marco: Double = 0.965, espejo: Bool, _ tono: Tono) {
        let puntos = formas[forma].map { CGPoint(x: x + $0.0 * ancho * (espejo ? -1 : 1), y: y + $0.1 * alto) }
        let n = Double(puntos.count), cx = puntos.map(\.x).reduce(0, +) / n, cy = puntos.map(\.y).reduce(0, +) / n
        let abajo = puntos.enumerated().map { i, p in CGPoint(x: cx + (p.x - cx) * 0.93, y: p.y + grueso * (0.85 + 0.35 * sin(Double(i) * 2.3))) }
        for i in puntos.indices {
            let j = (i + 1) % puntos.count
            l.poligono([puntos[i], puntos[j], abajo[j], abajo[i]], tono.lados[i % 3], borde: 7)
        }
        l.poligono(puntos, tono.orilla, borde: 16)
        l.poligono(puntos.map { CGPoint(x: cx + ($0.x - cx) * marco, y: cy + ($0.y - cy) * (marco - 0.01)) }, tono.cara, borde: 10)
    }

    /// Un asteroide de adorno.
    static func suelta(_ l: Lienzo, _ x: Double, _ y: Double, _ r: Double, giro: Double) {
        l.en(x, y, giro: giro) { b in
            let p = [(-1.0, 0.1), (-0.55, -0.6), (0.2, -0.85), (0.85, -0.55), (1, 0.05), (0.4, 0.6), (-0.5, 0.65)].map { CGPoint(x: $0.0 * r * 1.25, y: $0.1 * r * 0.8) }
            b.poligono(p, Color(hex: 0x414B8E), borde: 5)
            b.poligono(Array(p[0...3]) + [CGPoint(x: r * 0.3, y: -r * 0.05), CGPoint(x: -r * 0.5, y: r * 0.1)], Color(hex: 0x5360A6), borde: 3)
        }
    }
}
