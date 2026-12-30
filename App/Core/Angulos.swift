import Foundation

/// Dos lados que salen de la misma punta. Los grados se cuentan al revés que las manecillas del reloj.
struct FiguraAngulo: Equatable {
    enum Aspecto { case lineas, acordeon, parejo }

    /// Cuánto se abre. En el acordeón abierto parejo no hay ángulo: es qué tanto se separan sus lados.
    let grados: Int
    /// Qué tan largos son los lados; 1 es lo más que cabe.
    var lado = 1.0
    /// Hacia dónde mira toda la figura.
    var giro = 0
    var aspecto = Aspecto.lineas

    /// Lo que se ve, para VoiceOver.
    var descripcion: String {
        let largo = lado > 0.75 ? "largos" : lado > 0.5 ? "medianos" : "cortos"
        return switch aspecto {
        case .parejo: "Acordeón abierto parejo, sin esquina"
        case .acordeon: "Acordeón con una punta fija, abierto \(grados) grados"
        case .lineas: "Ángulo de lados \(largo), abierto \(grados) grados"
        }
    }
}

/// Tocar uno o varios ángulos, en orden.
struct Angulos {
    let figuras: [FiguraAngulo]
    /// Los que hay que tocar, del primero al último.
    let toques: [Int]

    /// Las mismas figuras en otro orden.
    func mezclados() -> Angulos {
        let orden = figuras.indices.shuffled()
        return Angulos(figuras: orden.map { figuras[$0] }, toques: toques.map { orden.firstIndex(of: $0)! })
    }
}

/// Abrir el acordeón igual que un modelo.
struct Abertura {
    static let rango = 0...180
    /// Con el dedo no se puede ser exacto: unos grados de más o de menos cuentan como iguales.
    static let tolerancia = 6

    let inicio: Int
    let modelo: FiguraAngulo

    var meta: Int { modelo.grados }
    func acepta(_ grados: Int) -> Bool { abs(grados - meta) <= Self.tolerancia }
    /// Falta o sobra poquito: Gis dice hacia dónde moverlo.
    func cerca(_ grados: Int) -> Bool { abs(grados - meta) <= 30 }
}
