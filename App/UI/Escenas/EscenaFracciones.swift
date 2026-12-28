import SwiftUI

/// La jarra de un litro con su regla decimal.
enum EscenaFracciones {
    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista, _ meta: Double?, _ posicion: Double) {
        func y(_ nivel: Double) -> Double { 364 - 316 * nivel }
        let partes = v[.partes]!, llenas = v[.llenas]!

        l.rect(0, 0, 600, 400, Color(hex: 0xFFB8A1))
        l.elipse(330, 150, 96, 96, Color(hex: 0xFFD0B0))
        l.rect(0, 0, 600, 22, Color(hex: 0xF28C7D))
        l.rect(0, 236, 600, 164, Color(hex: 0x7A3B69))
        l.rect(0, 236, 600, 10, Color(hex: 0x96508A))
        l.elipse(140, 376, 112, 12, Color(hex: 0x5A2850))

        // Asa, vidrio y agua
        l.linea("M62 120H34Q18 120 18 138V250Q18 268 34 268H62", .white.opacity(0.85), 13)
        l.forma("M60 34H218V356Q218 372 202 372H76Q60 372 60 356z", Color(hex: 0xE8F7FF))
        if vista == .completa, posicion > 0.004 {
            let agua = y(posicion)
            l.forma("M66 \(agua)H212V352Q212 364 200 364H78Q66 364 66 352z", Color(hex: 0x4AA3E0))
            l.rect(66, agua, 146, 8, Color(hex: 0x8FD0F5))
            l.linea("M80 \(min(350, agua + 18))V350", .white.opacity(0.5), 7, redonda: true)
        }
        if vista != .vacia {
            for i in 1..<max(partes, 2) where i < partes { l.linea("M66 \(y(Double(i) / Double(partes)))H212", .tinta, 3, guiones: [9, 6]) }
        }
        l.linea("M60 34V356Q60 372 76 372H202Q218 372 218 356V34", .white, 7)
        l.linea("M52 32H226", .white, 10, redonda: true)

        // Regla
        l.rect(228, 36, 70, 340, Color(hex: 0xFFF4D6), radio: 8)
        for i in 0...10 { l.linea("M228 \(y(Double(i) / 10))h\(i.isMultiple(of: 5) ? 20 : 12)", .tinta, 3) }
        l.texto("0", 290, y(0) - 6, ancla: .trailing)
        l.texto("0.5", 290, y(0.5), ancla: .trailing)
        l.texto("1", 290, y(1) + 6, ancla: .trailing)

        if vista == .oculta {
            l.forma("M48 22H230V330Q212 346 194 330Q176 314 158 330Q140 346 122 330Q104 314 86 330Q67 346 48 330z", .rosa)
            l.linea("M84 22V328M140 22V336M196 22V330", .white.opacity(0.35), 10)
            l.texto("?", 140, 176, 110, .white)
        }
        if let meta, vista == .completa { l.estrella(312, y(meta)) }
        if vista == .vacia { return }

        l.texto(TemaFracciones().operacion(v, oculto: vista == .oculta), 456, 56, 42, ancho: 256)
        l.texto("\(llenas) de \(plural(partes, "parte"))", 456, 104)
        let ancho = 252 / Double(partes)
        for i in 0..<partes {
            let x = 330 + Double(i) * ancho
            l.rect(x, 134, ancho, 44, i < llenas ? Color(hex: 0x4AA3E0) : .white)
            l.marco(x, 134, ancho, 44, .tinta, 3)
        }
    }
}
