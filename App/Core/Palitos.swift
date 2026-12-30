import Foundation

/// Tres palitos unidos por las puntas: uno acostado y dos que giran. Hay que juntar las puntas de arriba.
struct Palitos {
    enum Lado { case izquierdo, derecho }

    let base: Int
    let izquierdo: Int
    let derecho: Int

    init(_ base: Int, _ izquierdo: Int, _ derecho: Int) { (self.base, self.izquierdo, self.derecho) = (base, izquierdo, derecho) }

    /// Solo cierran si dos palitos juntos son más largos que el otro.
    var cierra: Bool { izquierdo + derecho > base && base + izquierdo > derecho && base + derecho > izquierdo }

    /// Qué tan cerca, en unidades de los palitos, cuentan como juntas las puntas.
    static let alcance = 0.45

    /// La punta de cada palito. La base va de (0, 0) a (base, 0), con la altura hacia arriba. Los grados son lo que se abre desde la base.
    func punta(_ lado: Lado, _ grados: Double) -> (x: Double, y: Double) {
        let r = grados * .pi / 180
        return lado == .izquierdo ? (Double(izquierdo) * cos(r), Double(izquierdo) * sin(r)) : (Double(base) - Double(derecho) * cos(r), Double(derecho) * sin(r))
    }

    /// Los grados con los que cierran.
    var cerrados: (izquierdo: Double, derecho: Double)? {
        guard cierra else { return nil }
        func abre(_ junto: Int, _ enfrente: Int) -> Double {
            let (a, b, c) = (Double(base), Double(junto), Double(enfrente))
            return acos((a * a + b * b - c * c) / (2 * a * b)) * 180 / .pi
        }
        return (abre(izquierdo, derecho), abre(derecho, izquierdo))
    }

    func seTocan(_ izquierda: Double, _ derecha: Double) -> Bool {
        let p = punta(.izquierdo, izquierda), q = punta(.derecho, derecha)
        return cierra && hypot(p.x - q.x, p.y - q.y) <= Self.alcance
    }
}

/// Una figura de lados, para reconocerla en una tarjeta. Las medidas son relativas: se acomoda sola.
struct Poligono: Equatable {
    let puntos: [Lugar]
    /// Le falta cerrar el último lado.
    var abierta = false
    /// El primer lado está curvo.
    var curva = false
    let ve: String
}
