import SwiftUI

/// La panadería: conchas sueltas y charolas completas.
enum EscenaJerarquia {
    static func concha(_ l: Lienzo, _ x: Double, _ y: Double, _ r: Double, rosa: Bool = false) {
        l.elipse(x, y, r, r, Color(hex: rosa ? 0xF27A9B : 0xE39A3F))
        l.en(x, y, escala: r / 14) { $0.linea("M-9-5Q0-13 9-5M-11 2Q0-6 11 2M-8 8Q0 1 8 8", .crema, 3, redonda: true) }
    }

    static func charola(_ l: Lienzo, _ x: Double, _ y: Double, _ lado: Double, panes: Int, rosa: Bool = false) {
        l.rect(x, y, lado, lado, .tinta, radio: lado * 0.16)
        let columnas = panes == 1 ? 1 : 2, filas = (panes + columnas - 1) / columnas
        let r = min(lado * 0.19, lado * 0.4 / Double(filas))
        for i in 0..<panes {
            let ultima = panes > 1 && panes % 2 == 1 && i == panes - 1
            let cx = columnas == 1 || ultima ? 0.5 : i % 2 == 0 ? 0.28 : 0.72
            concha(l, x + lado * cx, y + lado * (0.06 + 0.88 * (Double(i / columnas) + 0.5) / Double(filas)), r, rosa: rosa)
        }
    }

    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista) {
        let (a, b, c) = (v[.sueltas]!, v[.charolas]!, v[.porCharola]!)
        l.rect(0, 0, 600, 400, Color(hex: 0xFFE3B8))
        l.rect(0, 0, 600, 26, .rosa)
        for i in 0..<10 { l.elipse(30 + Double(i) * 60, 26, 30, 14, i.isMultiple(of: 2) ? .rosa : .white) }
        l.rect(0, 356, 600, 44, Color(hex: 0xB5793F))
        l.rect(0, 356, 600, 8, Color(hex: 0x8F5A2A))
        if v[.forma] == TemaJerarquia.juntas {
            let lado = a + b > 6 ? 82.0 : 90
            for i in 0..<(a + b) { charola(l, 24 + Double(i % 3) * (lado + 8), 58 + Double(i / 3) * (lado + 8), lado, panes: c, rosa: i < a) }
        } else {
            for i in 0..<a { concha(l, 52 + Double(i) * 58, 82, 23, rosa: true) }
            for i in 0..<b { charola(l, 34 + Double(i % 2) * 124, 118 + Double(i / 2) * 116, 108, panes: c) }
        }
        if vista == .vacia { return }
        l.texto(TemaJerarquia().operacion(v, oculto: vista == .oculta), 456, 92, 42, ancho: 264)
        l.texto(v[.forma] == TemaJerarquia.juntas ? "\(plural(a + b, "charola")) de \(c)" : "\(a) y \(plural(b, "charola")) de \(c)", 456, 142, 26, ancho: 264)
    }
}
