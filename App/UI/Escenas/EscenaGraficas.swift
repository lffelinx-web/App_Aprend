import SwiftUI

/// La gráfica a la izquierda y la cubeta que se llena a la derecha.
enum EscenaGraficas {
    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista, _ litros: Double) {
        l.rect(0, 0, 600, 400, Color(hex: 0xE3F0FF))
        if let x = v[.puntoX], let y = v[.puntoY] {
            ejes(l, derecha: 8, arriba: 8, pasoX: 26, pasoY: 38, cada: 2)
            let (px, py) = (52 + Double(x) * 26, 352 - Double(y) * 38)
            l.elipse(px, py, 13, 13, .rosa)
            l.aro(px, py, 13, .tinta, 3)
            l.texto("Este es", 446, 150, 30)
            l.texto("el \(Punto(x, y).texto)", 446, 206, 50)
            return
        }
        let sube = Double(v[.sube]!), empieza = Double(v[.empieza]!), minutos = v[.minutos]!
        ejes(l, derecha: 4, arriba: 16, pasoX: 50, pasoY: 19, cada: 4)
        l.linea("M52 \(352 - empieza * 19)L\(52 + 4.2 * 50) \(352 - (empieza + sube * 4.2) * 19)", .azul, 6, redonda: true)
        cubeta(l, vista == .completa ? litros : empieza)
        if vista == .vacia { return }
        l.elipse(52 + Double(minutos) * 50, 352 - (empieza + sube * Double(minutos)) * 19, 11, 11, .rosa)
        l.texto(TemaGraficas().operacion(v, oculto: false), 446, 292, 44, ancho: 280)
        l.texto("Minuto \(minutos): \(vista == .oculta ? "¿?" : plural(Int(sube) * minutos + Int(empieza), "litro"))", 446, 346, 27, ancho: 280)
    }

    private static func ejes(_ l: Lienzo, derecha: Int, arriba: Int, pasoX: Double, pasoY: Double, cada: Int) {
        let suave = Color(hex: 0xB9CDE8)
        l.rect(12, 16, 262, 368, .white, radio: 14)
        for i in 1...derecha { l.linea("M\(52 + Double(i) * pasoX) 352V\(352 - Double(arriba) * pasoY)", suave, 2) }
        for j in 1...arriba where j.isMultiple(of: cada) || arriba <= 8 {
            l.linea("M52 \(352 - Double(j) * pasoY)H\(52 + Double(derecha) * pasoX)", suave, 2)
            if j.isMultiple(of: cada) { l.texto("\(j)", 44, 352 - Double(j) * pasoY, 18, ancla: .trailing) }
        }
        for i in 1...derecha where derecha <= 4 || i.isMultiple(of: 2) { l.texto("\(i)", 52 + Double(i) * pasoX, 370, 18) }
        l.linea("M52 30V352H\(52 + Double(derecha) * pasoX + 8)", .tinta, 5)
    }

    private static func cubeta(_ l: Lienzo, _ litros: Double) {
        l.rect(420, 20, 26, 34, Color(hex: 0x8A97A8), radio: 5)
        l.rect(420, 20, 62, 18, Color(hex: 0x8A97A8), radio: 5)
        // Los lados de la cubeta se inclinan: el agua sigue esa forma.
        let y = 226 - 9 * min(16, max(0, litros)), orilla = (226 - y) / 156 * 20
        l.forma("M354 66L374 230H518L538 66Z", .white.opacity(0.7))
        if litros > 0.01 { l.forma("M\(374 - orilla) \(y)L374 230H518L\(518 + orilla) \(y)Z", Color(hex: 0x4AA3E0)) }
        l.linea("M354 66L374 230H518L538 66", .tinta, 6, redonda: true)
    }
}
