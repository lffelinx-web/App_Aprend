import SwiftUI

/// Una balanza: cajas y fichas de un lado, un peso del otro.
enum EscenaEcuaciones {
    static func apoyo(_ l: Lienzo, _ x: Double, _ y: Double, _ alto: Double) {
        l.forma("M\(x) \(y)L\(x + alto * 0.8) \(y + alto)H\(x - alto * 0.8)Z", .tinta)
    }

    /// La tabla de la balanza, centrada en el origen.
    static func viga(_ l: Lienzo, _ largo: Double) {
        l.rect(-largo / 2, -5, largo, 11, Color(hex: 0xB5793F), radio: 5)
        l.elipse(0, 0, 8, 8, .amarillo)
    }

    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista, _ izquierda: Double) {
        let (x, k, b, total) = (v[.equis]!, v[.veces]!, v[.mas]!, v[.total]!)
        l.rect(0, 0, 600, 400, Color(hex: 0xD9CCF5))
        l.rect(0, 226, 600, 174, Color(hex: 0xA993DD))
        l.rect(0, 226, 600, 10, .white.opacity(0.4))
        apoyo(l, 300, 166, 72)
        let giro = vista == .vacia ? -7 : min(9, max(-9, (Double(total) - izquierda) * 1.8))
        l.en(300, 166, giro: giro) { v in
            viga(v, 540)
            for i in 0..<k { EscenaAlgebra.caja(v, -262 + Double(i) * 66, -64, 58, vista == .vacia ? equis : "\(x)") }
            for i in 0..<b { EscenaAlgebra.ficha(v, -262 + Double(k) * 66 + 16 + Double(i % 2) * 28, -19 - Double(i / 2) * 27, 12) }
            v.forma("M110 -5L124 -74H216L230 -5Z", .tinta)
            v.texto(vista == .vacia ? "?" : "\(total)", 170, -38, 40, .white)
        }
        if vista == .vacia { return }
        l.texto(TemaEcuaciones().operacion(v, oculto: vista == .oculta), 300, 292, 46, ancho: 560)
        l.texto("Del otro lado hay \(total)", 300, 348, 30)
    }
}
