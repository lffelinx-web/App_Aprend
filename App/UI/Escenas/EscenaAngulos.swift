import SwiftUI

/// El acordeón que se abre sin soltar una punta, y los ángulos ya sin acordeón.
enum EscenaAngulos {
    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista, _ grados: Double) {
        l.rect(0, 0, 600, 400, Color(hex: 0xE3F0FF))
        let lado = 110 + 45 * Double(v[.largo]!)
        acordeon(l, 300, 300, lado, grados)
        if vista == .completa { l.texto("\(v[.abertura]!)°", 300, 46, 52) }
    }

    private static let madera = Color(hex: 0xD01755)
    private static let pliegues = [Color(hex: 0xFF8FB3), Color(hex: 0xFFD0E0)]
    /// Lo que sobresale una tabla, comparado con el largo de su lado.
    static let grueso = 0.21

    /// El lugar que está a `r` del vértice, abierto `grados` desde la derecha.
    static func polar(_ x: Double, _ y: Double, _ r: Double, _ grados: Double) -> CGPoint {
        CGPoint(x: x + r * cos(grados * .pi / 180), y: y - r * sin(grados * .pi / 180))
    }

    static func sector(_ l: Lienzo, _ x: Double, _ y: Double, _ r: Double, _ de: Double, _ grados: Double, _ color: Color) {
        guard grados > 0.5 else { return }
        l.gc.fill(Path { p in
            p.move(to: CGPoint(x: x, y: y))
            p.addArc(center: CGPoint(x: x, y: y), radius: r, startAngle: .degrees(-de), endAngle: .degrees(-de - grados), clockwise: true)
            p.closeSubpath()
        }, with: .color(color))
    }

    private static func raya(_ l: Lienzo, _ a: CGPoint, _ b: CGPoint, _ ancho: CGFloat) {
        l.gc.stroke(Path { p in
            p.move(to: a)
            p.addLine(to: b)
        }, with: .color(.tinta), style: StrokeStyle(lineWidth: ancho, lineCap: .round))
    }

    /// Una tabla del acordeón: con teclas arriba o con botones abajo. El lado del ángulo es su orilla de adentro.
    private static func tabla(_ l: Lienzo, _ lado: Double, teclas: Bool) {
        let alto = lado * grueso, y = teclas ? -alto : 0.0
        l.rect(2, y, lado, alto, madera, radio: alto * 0.2)
        l.marco(2, y, lado, alto, .tinta, lado * 0.017, radio: alto * 0.2)
        if teclas {
            let ancho = (lado - 16) / 10
            for i in 0..<10 { l.rect(10 + Double(i) * ancho, y + alto * 0.18, ancho - 1, alto * 0.5, .white, radio: 1.5) }
            for i in 1..<10 where i != 3 && i != 7 { l.rect(10 + Double(i) * ancho - ancho * 0.24, y + alto * 0.18, ancho * 0.45, alto * 0.29, .tinta, radio: 1) }
        } else {
            for i in 0..<9 {
                let x = lado * (0.13 + Double(i) * 0.095)
                l.elipse(x, alto * 0.36, alto * 0.1, alto * 0.1, .amarillo)
                l.elipse(x, alto * 0.67, alto * 0.1, alto * 0.1, .white)
            }
        }
    }

    /// `x, y` es la punta fija.
    static func acordeon(_ l: Lienzo, _ x: Double, _ y: Double, _ lado: Double, _ grados: Double) {
        let partes = 12, paso = grados / Double(partes), largo = { (i: Int) in lado * (i.isMultiple(of: 2) ? 0.98 : 0.89) }
        for i in 0..<partes where grados > 0.5 {
            l.poligono([CGPoint(x: x, y: y), polar(x, y, largo(i), Double(i) * paso), polar(x, y, largo(i + 1), Double(i + 1) * paso)], pliegues[i % 2], borde: 0.8)
        }
        sector(l, x, y, lado * 0.32, 0, grados, .amarillo)
        l.en(x, y) { tabla($0, lado, teclas: false) }
        l.en(x, y, giro: -grados) { tabla($0, lado, teclas: true) }
        for g in [0, grados] { raya(l, CGPoint(x: x, y: y), polar(x, y, lado + 2, g), lado * 0.028) }
        vertice(l, x, y, lado * 0.045)
    }

    /// Abierto parejo. `y` es el lado de abajo.
    static func parejo(_ l: Lienzo, _ x: Double, _ y: Double, _ lado: Double, _ separacion: Double) {
        let partes = 12, paso = separacion / Double(partes), entra = { (i: Int) in lado * (i.isMultiple(of: 2) ? 0.01 : 0.07) }
        for i in 0..<partes {
            let (a, b) = (y - Double(i) * paso, y - Double(i + 1) * paso)
            l.poligono([CGPoint(x: x + entra(i), y: a), CGPoint(x: x + lado - entra(i), y: a), CGPoint(x: x + lado - entra(i + 1), y: b), CGPoint(x: x + entra(i + 1), y: b)], pliegues[i % 2], borde: 0.8)
        }
        l.en(x, y) { tabla($0, lado, teclas: false) }
        l.en(x, y - separacion) { tabla($0, lado, teclas: true) }
        for alto in [y, y - separacion] { raya(l, CGPoint(x: x, y: alto), CGPoint(x: x + lado, y: alto), lado * 0.028) }
    }

    static func lineas(_ l: Lienzo, _ x: Double, _ y: Double, _ lado: Double, _ grados: Double, giro: Double) {
        sector(l, x, y, min(34, lado * 0.4), giro, grados, .amarillo)
        for g in [giro, giro + grados] { raya(l, CGPoint(x: x, y: y), polar(x, y, lado, g), 6) }
        vertice(l, x, y, 6)
    }

    private static func vertice(_ l: Lienzo, _ x: Double, _ y: Double, _ r: Double) {
        l.elipse(x, y, r + 2.5, r + 2.5, .tinta)
        l.elipse(x, y, r, r, .amarillo)
    }

    // MARK: Una figura centrada en su tarjeta

    /// Lo que ocupa la figura si su vértice está en el cero.
    private static func marco(_ f: FiguraAngulo, _ lado: Double) -> CGRect {
        let g = Double(f.grados), t = lado * grueso
        if f.aspecto == .parejo { return CGRect(x: 0, y: -g - t, width: lado, height: g + 2 * t) }
        var puntos = [CGPoint.zero, polar(0, 0, lado, Double(f.giro)), polar(0, 0, lado, Double(f.giro) + g)]
        if f.aspecto == .acordeon {
            let arriba = polar(0, 0, t, g + 90)
            puntos += [arriba, CGPoint(x: puntos[2].x + arriba.x, y: puntos[2].y + arriba.y), CGPoint(x: lado, y: t)]
        }
        let xs = puntos.map(\.x), ys = puntos.map(\.y)
        return CGRect(x: xs.min()!, y: ys.min()!, width: xs.max()! - xs.min()!, height: ys.max()! - ys.min()!)
    }

    /// `largo` es lo que mide un lado de 1. Se encoge solo si la figura no cabe.
    static func figura(_ l: Lienzo, _ f: FiguraAngulo, en tam: CGSize, largo: Double) {
        let m = marco(f, largo * f.lado), k = min(1, (tam.width - 20) / m.width, (tam.height - 20) / m.height)
        l.en(tam.width / 2 - m.midX * k, tam.height / 2 - m.midY * k, escala: k) { b in
            switch f.aspecto {
            case .lineas: lineas(b, 0, 0, largo * f.lado, Double(f.grados), giro: Double(f.giro))
            case .acordeon: acordeon(b, 0, 0, largo * f.lado, Double(f.grados))
            case .parejo: parejo(b, 0, 0, largo * f.lado, Double(f.grados))
            }
        }
    }
}
