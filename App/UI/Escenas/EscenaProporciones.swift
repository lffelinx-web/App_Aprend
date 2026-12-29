import SwiftUI

/// Una barra de 10 partes: arriba, kilos o porcentaje; abajo, pesos.
enum EscenaProporciones {
    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista) {
        let n = v[.pintadas]!, p = v[.porParte]!, porciento = v[.unidad] == 1
        l.rect(0, 0, 600, 400, Color(hex: 0xCDEBC9))
        l.rect(0, 0, 600, 20, Color(hex: 0x2B7A4B))
        for i in 0..<10 { l.elipse(30 + Double(i) * 60, 20, 30, 13, i.isMultiple(of: 2) ? Color(hex: 0x2B7A4B) : .white) }
        l.rect(40, 96, 520, 84, .white, radio: 12)
        if n > 0 { l.rect(40, 96, Double(n) * 52, 84, .amarillo, radio: 12) }
        for i in 1..<10 { l.linea("M\(40 + Double(i) * 52) 96V180", .tinta, 3) }
        l.marco(40, 96, 520, 84, .tinta, 5, radio: 12)
        if vista == .vacia { return }
        let x = min(max(84, 40 + Double(n) * 52), 516)
        l.texto(porciento ? "\(n * 10) %" : "\(n) kg", x, 70, 32)
        l.texto(vista == .oculta ? "¿?" : "$\(n * p)", x, 212, 32, .rosa)
        l.texto(TemaProporciones().operacion(v, oculto: vista == .oculta), 300, 286, 44, ancho: 560)
        l.texto("Cada parte: \(porciento ? "10 %" : "1 kg"), $\(p)", 300, 346, 30)
    }
}
