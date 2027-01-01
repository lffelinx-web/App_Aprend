import SwiftUI

/// Un patio visto desde arriba: losetas adentro y un listón en la orilla.
enum EscenaPatio {
    static let pasto = Color(hex: 0x8FD3A6)

    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista) {
        l.rect(0, 0, 600, 400, pasto)
        let (base, altura) = (v[.base]!, v[.altura]!), lado = min(400 / Double(base), 250 / Double(altura), 62), x = 300 - Double(base) * lado / 2, y = 205 + Double(altura) * lado / 2
        patio(l, base: base, altura: altura, x: x, y: y, lado: lado)
        medidas(l, base: base, altura: altura, x: x, y: y, lado: lado)
        if vista == .completa { l.texto("Adentro: \(Patio.area(base, altura)) m²   Orilla: \(Patio.perimetro(base, altura)) m", 300, 32, 28) }
    }

    /// `x, y` es la esquina de abajo a la izquierda.
    static func patio(_ l: Lienzo, base: Int, altura: Int, x: Double, y: Double, lado: Double) {
        let w = Double(base) * lado, h = Double(altura) * lado, o = max(1, lado * 0.035)
        l.rect(x - 7, y - h - 7, w + 14, h + 14, .rosa, radio: 6)
        l.rect(x, y - h, w, h, Color(hex: 0xC79A3A))
        for f in 0..<altura { for c in 0..<base {
            l.rect(x + Double(c) * lado + o, y - Double(f + 1) * lado + o, lado - 2 * o, lado - 2 * o, (f + c).isMultiple(of: 2) ? .amarillo : Color(hex: 0xFFE08A), radio: lado * 0.08)
        } }
    }

    static func medidas(_ l: Lienzo, base: Int, altura: Int, x: Double, y: Double, lado: Double) {
        l.texto("\(base) m", x + Double(base) * lado / 2, y + 27, 26)
        l.texto("\(altura) m", x - 36, y - Double(altura) * lado / 2, 26)
    }
}
