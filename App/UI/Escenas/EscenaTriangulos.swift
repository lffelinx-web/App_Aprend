import SwiftUI

/// Palitos unidos por las puntas, y las figuras que arman.
enum EscenaTriangulos {
    static let colores = [Color.amarillo, Color(hex: 0xF2578A), Color(hex: 0x9D74C9)]

    static func dibujar(_ l: Lienzo, _ v: Valores, _ vista: Vista) {
        l.rect(0, 0, 600, 400, Color(hex: 0xE3F0FF))
        let p = TemaTriangulos.palitos(v), unidad = min(52, 300 / Double(max(p.izquierdo, p.derecho)), 460 / Double(p.base)), y = 340.0, x = 300 - Double(p.base) * unidad / 2
        // Si no alcanzan, se quedan acostados uno hacia el otro.
        let g = p.cerrados ?? (24, 24)
        palitos(l, p, izquierdo: g.izquierdo, derecho: g.derecho, x: x, y: y, unidad: unidad, grueso: 20)
        if vista == .completa { l.texto(p.cierra ? "Sí cierra" : "No alcanza", 300, 34, 34) }
    }

    /// Un palito con orilla, y su medida a la mitad.
    private static func palito(_ l: Lienzo, _ a: CGPoint, _ b: CGPoint, _ color: Color, _ grueso: Double, medida: Int?) {
        let camino = Path { p in
            p.move(to: a)
            p.addLine(to: b)
        }
        l.gc.stroke(camino, with: .color(.tinta), style: StrokeStyle(lineWidth: grueso + 5, lineCap: .round))
        l.gc.stroke(camino, with: .color(color), style: StrokeStyle(lineWidth: grueso, lineCap: .round))
        guard let medida else { return }
        let m = CGPoint(x: (a.x + b.x) / 2, y: (a.y + b.y) / 2)
        l.elipse(m.x, m.y, 15, 15, .white)
        l.aro(m.x, m.y, 15, .tinta, 2.5)
        l.texto("\(medida)", m.x, m.y, 19)
    }

    static func broche(_ l: Lienzo, _ p: CGPoint, _ r: Double = 8) {
        l.elipse(p.x, p.y, r + 2.5, r + 2.5, .tinta)
        l.elipse(p.x, p.y, r, r, .white)
    }

    /// `x, y` es la punta izquierda de la base. Los grados son lo que se abre cada palito desde la base.
    static func palitos(_ l: Lienzo, _ p: Palitos, izquierdo: Double, derecho: Double, x: Double, y: Double, unidad: Double, grueso: Double) {
        func lugar(_ q: (x: Double, y: Double)) -> CGPoint { CGPoint(x: x + q.x * unidad, y: y - q.y * unidad) }
        let a = lugar((0, 0)), b = lugar((Double(p.base), 0)), i = lugar(p.punta(.izquierdo, izquierdo)), d = lugar(p.punta(.derecho, derecho))
        palito(l, a, b, colores[0], grueso, medida: p.base)
        palito(l, a, i, colores[1], grueso, medida: p.izquierdo)
        palito(l, b, d, colores[2], grueso, medida: p.derecho)
        [a, b, i, d].forEach { broche(l, $0) }
    }

    /// Una figura de lados, con su relleno.
    static func poligono(_ l: Lienzo, _ p: Poligono, centro: CGPoint, escala k: Double) {
        let xs = p.puntos.map(\.x), ys = p.puntos.map(\.y), mx = (xs.min()! + xs.max()!) / 2, my = (ys.min()! + ys.max()!) / 2
        let q = p.puntos.map { CGPoint(x: centro.x + ($0.x - mx) * k, y: centro.y + ($0.y - my) * k) }
        let camino = Path { c in
            c.move(to: q[0])
            if p.curva {
                // Se abomba hacia afuera del centro.
                let m = CGPoint(x: (q[0].x + q[1].x) / 2, y: (q[0].y + q[1].y) / 2)
                c.addQuadCurve(to: q[1], control: CGPoint(x: m.x + (m.x - centro.x) * 0.9, y: m.y + (m.y - centro.y) * 0.9))
            } else { c.addLine(to: q[1]) }
            q.dropFirst(2).forEach { c.addLine(to: $0) }
            guard !p.abierta else {
                // El último lado se queda a la mitad.
                return c.addLine(to: CGPoint(x: (q.last!.x + q[0].x) / 2, y: (q.last!.y + q[0].y) / 2))
            }
            c.closeSubpath()
        }
        if !p.abierta { l.gc.fill(camino, with: .color(Color.amarillo.opacity(0.55))) }
        l.gc.stroke(camino, with: .color(.tinta), style: StrokeStyle(lineWidth: 5.5, lineCap: .round, lineJoin: .round))
    }

    /// Centrada en una tarjeta, tan grande como quepa.
    static func tarjeta(_ l: Lienzo, _ p: Poligono, _ tam: CGSize) {
        let xs = p.puntos.map(\.x), ys = p.puntos.map(\.y), ancho = max(1, xs.max()! - xs.min()!), alto = max(1, ys.max()! - ys.min()!)
        // A los lados se deja lugar para la palomita; abajo, para lo que se abomba un lado curvo.
        let curva = p.curva ? alto * 0.24 : 0, k = min((Double(tam.width) - 116) / ancho, (Double(tam.height) - 38) / (alto + curva), 2)
        poligono(l, p, centro: CGPoint(x: Double(tam.width) / 2, y: Double(tam.height) / 2 - curva * k / 2), escala: k)
    }
}
