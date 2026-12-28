import SwiftUI

/// El elevador que va del piso −6 al 6.
enum EscenaSignos {
    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista, _ meta: Double?, _ posicion: Double) {
        func y(_ piso: Double) -> Double { 200 - 30 * piso }
        let salida = Double(v[.piso]!), llegada = Double(TemaSignos.llegada(v))

        l.rect(0, 0, 600, 400, Color(hex: 0x7FD0F5))
        l.elipse(580, 12, 44, 44, Color(hex: 0xFFF3B0))
        l.forma("M250 215Q330 150 420 190Q510 230 600 165V215z", Color(hex: 0xA9DFF7))
        l.rect(0, 215, 600, 185, Color(hex: 0xA5623D))
        l.forma("M0 300Q170 275 320 310Q470 345 600 290V400H0z", Color(hex: 0x8A4C2D))
        for (x, y, r) in [(300.0, 250.0, 12.0), (560, 238, 12), (590, 380, 16), (330, 384, 13)] { l.elipse(x, y, r * 1.4, r, Color(hex: 0xC48A63)) }

        l.rect(56, 5, 194, 210, Color(hex: 0xFFF4D6))
        l.rect(226, 5, 24, 210, Color(hex: 0xE8CF9C))
        l.rect(56, 215, 194, 180, Color(hex: 0x5B3A63))
        l.rect(118, 5, 74, 390, .tinta)
        l.linea("M0 215H600", Color(hex: 0x5FA845), 7)
        for piso in -6...6 {
            let py = y(Double(piso))
            l.linea("M56 \(py + 15)H250", .tinta.opacity(0.28), 2)
            l.rect(202, py - 8, 17, 16, piso < 0 ? .amarillo : Color(hex: 0x4AA3E0), radio: 2)
            l.texto(num(piso), 108, py, 24, piso < 0 ? .white : .tinta, ancla: .trailing)
        }

        l.marco(121, y(salida) - 13, 68, 26, .white, 2, radio: 4, guiones: [5, 5])
        if let meta { l.estrella(236, y(meta)) }
        let py = y(posicion)
        l.linea("M155 5V\(py - 13)", Color(hex: 0xB9B7C6), 3)
        l.rect(122, py - 13, 66, 26, Color(hex: 0xE0336D), radio: 4)
        l.rect(128, py - 9, 25, 19, Color(hex: 0xFFD9E5), radio: 2)
        l.rect(157, py - 9, 25, 19, Color(hex: 0xFFB9CF), radio: 2)
        if vista == .vacia { return }

        if vista == .completa, llegada != salida {
            let d = llegada > salida ? -1.0 : 1.0, fin = y(llegada)
            l.linea("M276 \(y(salida))V\(fin - d * 12)", .tinta, 6)
            l.forma("M262 \(fin - d * 14)h28L276 \(fin + d * 2)z", .tinta)
        }

        let n = v[.numero]!, cuantos = abs(n), suma = TemaSignos.suma(v)
        l.texto(TemaSignos.expresion(v), 446, 44, 42, ancho: 270)
        l.texto(cuantos == 0 ? "Sin globos ni pesas" : "\(suma ? "Pones" : "Quitas") \(plural(cuantos, n < 0 ? "pesa" : "globo"))", 446, 88)
        for i in 0..<cuantos {
            let x = 446 + (Double(i) - Double(cuantos - 1) / 2) * 46
            l.en(x, 142) { n < 0 ? pesa($0) : globo($0) }
            if !suma { l.linea("M\(x - 16) 126l32 34m0-34l-32 34", .rosa, 5, redonda: true) }
        }
    }

    private static func globo(_ l: Lienzo) {
        l.linea("M0 17q5 9 0 18", .tinta, 2)
        l.elipse(0, 0, 15, 18, Color(hex: 0xE0336D))
        l.forma("M4-17Q15-12 15 0Q14 16 0 18Q10 4 4-17z", Color(hex: 0xA8124A))
        l.elipse(-5, -7, 3, 5, .white.opacity(0.7))
    }

    private static func pesa(_ l: Lienzo) {
        l.aro(0, -12, 7, .tinta, 4)
        l.forma("M-11-6h22l6 28h-34z", Color(hex: 0x4A5578))
        l.forma("M3-6h8l6 28h-9z", Color(hex: 0x2F3857))
        l.linea("M-8-2h9", .white.opacity(0.6), 3, redonda: true)
    }
}
