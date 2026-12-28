import Foundation

struct AvanceTema: Codable, Equatable {
    var hechas: Set<Int> = []
    /// Aciertos seguidos en Arma, Detecta y Explica. Con 2 la pieza queda reparada.
    var aciertos = [0, 0, 0]
    var aprobado = false
    /// Misiones de «descubre» cuya idea costó trabajo.
    var repasar: Set<Int> = []

    func reparada(_ pieza: Int) -> Bool { aciertos[pieza] >= Progreso.aciertosPorPieza }
    var siguientePieza: Int? { aciertos.indices.first { !reparada($0) } }
}

/// Todo lo que la app recuerda de quien aprende. Se guarda solo en su teléfono.
struct Progreso: Codable, Equatable {
    static let aciertosPorPieza = 2

    enum EstadoParada: Equatable { case dominado, abierto, cerrado, enPreparacion }

    var grado = 1
    private(set) var temas: [String: AvanceTema] = [:]

    subscript(id: String) -> AvanceTema { temas[id] ?? AvanceTema() }

    // MARK: Camino

    /// El examen es obligatorio: un tema se abre cuando el anterior está dominado.
    /// Cada grado empieza abierto, para que nadie tenga que repetir los anteriores.
    func estado(_ parada: Parada) -> EstadoParada {
        if let tema = parada.tema, self[tema.id].aprobado { return .dominado }
        if let anterior = Temario.anterior(a: parada), estado(anterior) != .dominado { return .cerrado }
        return parada.tema == nil ? .enPreparacion : .abierto
    }

    func dominados(grado: Int) -> Int {
        Temario.grados[grado - 1].filter { estado($0) == .dominado }.count
    }

    /// Dónde está parado: el primer tema sin dominar.
    func actual(grado: Int) -> Parada? {
        Temario.grados[grado - 1].first { estado($0) != .dominado }
    }

    // MARK: Misiones

    func siguienteMision(_ tema: any Tema) -> Int? {
        tema.misiones.indices.first { !self[tema.id].hechas.contains($0) }
    }

    /// Se puede repetir cualquier misión hecha, jugar la que sigue o abrir una que toca repasar.
    func puedeJugar(_ mision: Int, de tema: any Tema) -> Bool {
        let avance = self[tema.id]
        return avance.aprobado || avance.hechas.contains(mision) || avance.repasar.contains(mision) || siguienteMision(tema) == mision
    }

    mutating func cumplir(_ mision: Int, de id: String) {
        temas[id, default: AvanceTema()].hechas.insert(mision)
        temas[id]?.repasar.remove(mision)
    }

    mutating func anotarRepaso(_ mision: Int, de id: String) {
        temas[id, default: AvanceTema()].repasar.insert(mision)
    }

    // MARK: Examen

    /// Un error reinicia solo esa pieza y anota la idea que hay que repasar.
    mutating func responder(pieza: Int, bien: Bool, repaso: Int, de id: String) {
        var avance = self[id]
        if bien {
            avance.aciertos[pieza] = min(avance.aciertos[pieza] + 1, Self.aciertosPorPieza)
        } else {
            avance.aciertos[pieza] = 0
            avance.repasar.insert(repaso)
        }
        if avance.siguientePieza == nil { avance.aprobado = true }
        temas[id] = avance
    }

    /// Volver a presentar el examen no quita el tema dominado.
    mutating func repetirExamen(de id: String) {
        temas[id, default: AvanceTema()].aciertos = [0, 0, 0]
    }
}
