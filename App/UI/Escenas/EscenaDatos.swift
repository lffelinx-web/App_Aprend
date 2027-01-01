import SwiftUI

/// Una bolsa transparente con canicas.
enum EscenaDatos {
    static let colores: [Color] = [.rosa, .amarillo, .white]
    private static let vidrio = Color(hex: 0xCFE6FA), orilla = Color(hex: 0x7FA9D6)

    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista) {
        l.rect(0, 0, 600, 400, Color(hex: 0xEAF4FD))
        bolsa(l, [v[.rosas]!, v[.amarillas]!, 0], x: 300, y: 372, ancho: 320, alto: 300, r: 27, columnas: 4)
        if vista == .completa { l.texto("Rosas: \(v[.rosas]!) de \(v[.rosas]! + v[.amarillas]!)", 300, 34, 30) }
    }

    static func canica(_ l: Lienzo, _ color: Int, _ x: Double, _ y: Double, _ r: Double) {
        l.elipse(x, y, r, r, .tinta)
        l.elipse(x, y, r - max(1.2, r * 0.1), r - max(1.2, r * 0.1), colores[color])
        l.elipse(x - r * 0.32, y - r * 0.36, r * 0.2, r * 0.16, .white.opacity(color == 2 ? 0 : 0.75))
    }

    /// `x` es el centro e `y`, el piso. `canicas` dice cuántas hay de cada color.
    static func bolsa(_ l: Lienzo, _ canicas: [Int], x: Double, y: Double, ancho: Double, alto: Double, r: Double, columnas: Int) {
        let a = ancho / 2, cuello = a * 0.5, arriba = y - alto, hombro = arriba + alto * 0.16
        let silueta = "M\(x - cuello) \(arriba)Q\(x - cuello + 7) \(arriba + alto * 0.08) \(x - cuello) \(hombro)C\(x - a - 10) \(arriba + alto * 0.34) \(x - a - 10) \(y) \(x - a * 0.6) \(y)H\(x + a * 0.6)C\(x + a + 10) \(y) \(x + a + 10) \(arriba + alto * 0.34) \(x + cuello) \(hombro)Q\(x + cuello - 7) \(arriba + alto * 0.08) \(x + cuello) \(arriba)Z"
        l.forma(silueta, vidrio)
        // Van revueltas, siempre en el mismo orden: así no brincan al dibujar otra vez.
        let todas = revueltas(canicas), paso = r * 2 + 3
        for (i, c) in todas.enumerated() {
            let f = i / columnas, enFila = min(columnas, todas.count - f * columnas)
            canica(l, c, x + (Double(i % columnas) - Double(enFila - 1) / 2) * paso, y - 9 - r - Double(f) * paso, r)
        }
        l.linea(silueta, orilla, 4)
        l.linea("M\(x - cuello) \(hombro)H\(x + cuello)", .rosa, 6, redonda: true)
    }

    /// Toma una de cada color por turnos, mientras haya.
    private static func revueltas(_ canicas: [Int]) -> [Int] {
        var quedan = canicas, orden: [Int] = []
        while quedan.contains(where: { $0 > 0 }) {
            for c in quedan.indices where quedan[c] > 0 {
                orden.append(c)
                quedan[c] -= 1
            }
        }
        return orden
    }

    /// Una torre de cubos desde el piso. El de hasta arriba se puede ver levantado.
    static func torre(_ l: Lienzo, _ cubos: Int, x: Double, y: Double, lado: Double, _ color: Color, levantado: Bool = false) {
        for k in 0..<cubos {
            let sube = levantado && k == cubos - 1 ? lado * 0.45 : 0
            l.rect(x - lado / 2 + 1, y - Double(k + 1) * lado - sube + 1, lado - 2, lado - 2, sube > 0 ? .rosa : color, radio: lado * 0.16)
            l.marco(x - lado / 2 + 1, y - Double(k + 1) * lado - sube + 1, lado - 2, lado - 2, .tinta, 2, radio: lado * 0.16)
        }
    }
}
