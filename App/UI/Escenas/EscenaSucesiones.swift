import SwiftUI

/// Las mesas de la fiesta, vistas desde arriba.
enum EscenaSucesiones {
    /// Dibuja la fila centrada en `x`.
    static func fila(_ l: Lienzo, mesas: Int, larga: Bool, separadas: Bool = false, x: Double, y: Double, ancho: Double, lado maximo: Double = 80) {
        let hueco = separadas ? 52.0 : 0, n = Double(mesas), lado = min(maximo, (ancho - 60 - hueco * (n - 1)) / n), alto = min(maximo, lado * 1.15)
        let inicio = x - (lado * n + hueco * (n - 1)) / 2, s = min(24, lado * 0.36)
        func silla(_ cx: Double, _ cy: Double, punta: Bool) { l.rect(cx - s / 2, cy - s / 2, s, s, Color(hex: punta ? 0x1B5CC0 : 0xE0336D), radio: s * 0.3) }
        for i in 0..<mesas {
            let mx = inicio + Double(i) * (lado + hueco), separacion = s / 2 + 7
            for lugar in larga ? [0.27, 0.73] : [0.5] {
                silla(mx + lado * lugar, y - alto / 2 - separacion, punta: false)
                silla(mx + lado * lugar, y + alto / 2 + separacion, punta: false)
            }
            if separadas || i == 0 { silla(mx - separacion, y, punta: true) }
            if separadas || i == mesas - 1 { silla(mx + lado + separacion, y, punta: true) }
            l.rect(mx + 1.5, y - alto / 2, lado - 3, alto, .crema, radio: 7)
            l.marco(mx + 1.5, y - alto / 2, lado - 3, alto, Color(hex: 0xB5793F), 5, radio: 7)
        }
    }

    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista) {
        let n = v[.mesas]!
        l.rect(0, 0, 600, 400, Color(hex: 0x8FD1A5))
        l.linea("M0 14Q150 44 300 14T600 14", .white, 3)
        for i in 0..<10 {
            let x = 30 + Double(i) * 60, y = 24 + sin((x - 0) / 300 * .pi) * 12 * (x < 300 ? 1 : -1)
            l.rect(x - 17, y, 34, 26, [Color.rosa, .amarillo, .azul][i % 3], radio: 3)
        }
        fila(l, mesas: n, larga: v[.tamano] == 1, separadas: v[.juntas] == 1, x: 300, y: 158, ancho: 580)
        if vista == .vacia { return }
        l.texto(TemaSucesiones().operacion(v, oculto: vista == .oculta), 300, 292, 46, ancho: 560)
        l.texto("\(plural(n, "mesa")), \(vista == .oculta ? "¿?" : "\(TemaSucesiones.sillas(v))") sillas", 300, 348, 30)
    }
}
