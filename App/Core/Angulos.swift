import Foundation

/// Dos lados que salen de la misma punta. Los grados se cuentan al revés que las manecillas del reloj.
struct FiguraAngulo: Equatable {
    enum Aspecto: Equatable {
        case lineas, acordeon, parejo
        /// Con el transportador encima. `centro` y `cero` dicen si está bien puesto.
        case medido(centro: Bool, cero: Bool)
        /// Dos rectas sueltas: los grados son lo que una se inclina de más.
        case pareja
        /// Una figura cualquiera, con sus lados.
        case poligono(Poligono)
    }

    /// Cuánto se abre. En el acordeón abierto parejo no hay ángulo: es qué tanto se separan sus lados.
    let grados: Int
    /// Qué tan largos son los lados; 1 es lo más que cabe.
    var lado = 1.0
    /// Hacia dónde mira toda la figura.
    var giro = 0
    var aspecto = Aspecto.lineas

    static func figura(_ p: Poligono) -> FiguraAngulo { FiguraAngulo(grados: 0, aspecto: .poligono(p)) }

    /// Lo que se ve, para VoiceOver.
    var descripcion: String {
        let largo = lado > 0.75 ? "largos" : lado > 0.5 ? "medianos" : "cortos"
        return switch aspecto {
        case .parejo: "Acordeón abierto parejo, sin esquina"
        case .acordeon: "Acordeón con una punta fija, abierto \(grados) grados"
        case .lineas: "Ángulo de lados \(largo), abierto \(grados) grados"
        case let .medido(centro, cero): "Transportador con el centro \(centro ? "en" : "fuera d")\(centro ? " el" : "el") vértice y el cero \(cero ? "sobre un lado" : "fuera del lado")"
        case let .poligono(p): p.ve
        case .pareja: grados == 0 ? "Dos rectas que siempre están igual de separadas" : "Dos rectas que se van acercando"
        }
    }
}

/// Tocar uno o varios dibujos, en orden.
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

/// Abrir el acordeón igual que un modelo, o tantos grados.
struct Abertura {
    enum Ayuda { case nada, lectura, transportador }

    static let rango = 0...180

    let inicio: Int
    let meta: Int
    let modelo: FiguraAngulo?
    /// Si se ven los grados que llevas, o el transportador para leerlos.
    let ayuda: Ayuda
    /// Con el dedo no se puede ser exacto: unos grados de más o de menos cuentan como iguales.
    let tolerancia: Int

    init(inicio: Int, modelo: FiguraAngulo) { (self.inicio, meta, self.modelo, ayuda, tolerancia) = (inicio, modelo.grados, modelo, .nada, 6) }
    init(inicio: Int, meta: Int, ayuda: Ayuda) { (self.inicio, self.meta, modelo, self.ayuda, tolerancia) = (inicio, meta, nil, ayuda, ayuda == .lectura ? 1 : ayuda == .transportador ? 3 : 10) }

    func acepta(_ grados: Int) -> Bool { abs(grados - meta) <= tolerancia }
    /// Falta o sobra poquito: Gis dice hacia dónde moverlo.
    func cerca(_ grados: Int) -> Bool { abs(grados - meta) <= 30 }
}

/// Un dibujo de pizarrón arriba de la pregunta.
struct Lamina {
    static let ancho = 334.0
    static let alto = 150.0

    let trazos: [Trazo]
    let ve: String
    init(_ trazos: [Trazo], ve: String) { (self.trazos, self.ve) = (trazos, ve) }
}
