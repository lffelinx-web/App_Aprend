import SwiftUI

/// Cajas iguales que guardan un número, y fichas sueltas.
enum EscenaAlgebra {
    static func caja(_ l: Lienzo, _ x: Double, _ y: Double, _ lado: Double, _ adentro: String) {
        l.rect(x, y + lado * 0.14, lado, lado * 0.86, Color(hex: 0xE39A3F), radio: lado * 0.08)
        l.rect(x - lado * 0.05, y, lado * 1.1, lado * 0.24, Color(hex: 0xB5793F), radio: lado * 0.07)
        l.rect(x + lado * 0.22, y + lado * 0.34, lado * 0.56, lado * 0.54, .white, radio: lado * 0.1)
        l.texto(adentro, x + lado * 0.5, y + lado * 0.61, lado * 0.44)
    }

    static func ficha(_ l: Lienzo, _ x: Double, _ y: Double, _ r: Double) {
        l.elipse(x, y, r, r, .rosa)
        l.aro(x, y, r * 0.62, .white.opacity(0.85), r * 0.16)
    }

    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista) {
        let k = v[.veces]!, b = v[.mas]!, adentro = vista == .vacia ? equis : "\(v[.equis]!)"
        l.rect(0, 0, 600, 400, Color(hex: 0xB9DCFF))
        l.rect(0, 226, 600, 174, Color(hex: 0x7FB0EA))
        l.rect(0, 226, 600, 10, .white.opacity(0.5))
        if v[.forma] == 1 {
            for i in 0..<k {
                let x = 20 + Double(i) * 190
                l.rect(x, 24, 180, 194, .white.opacity(0.6), radio: 18)
                caja(l, x + 45, 38, 90, adentro)
                for j in 0..<b { ficha(l, x + 90 - Double(b - 1) * 16 + Double(j) * 32, 184, 14) }
            }
        } else {
            for i in 0..<k { caja(l, 30 + Double(i) * 134, 92, 118, adentro) }
            for j in 0..<b { ficha(l, 42 + Double(k) * 134 + Double(j % 3) * 50, 128 + Double(j / 3) * 52, 21) }
        }
        if vista == .vacia { return }
        l.texto(TemaAlgebra().operacion(v, oculto: vista == .oculta), 300, 292, 46, ancho: 560)
        l.texto("\(equis) = \(v[.equis]!)", 300, 348, 30)
    }
}
