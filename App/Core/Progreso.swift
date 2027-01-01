import Foundation

struct AvanceTema: Codable, Equatable {
    /// Clases terminadas.
    var hechas: Set<Int> = []
    var aprobado = false
    /// Clases cuya idea costó trabajo.
    var repasar: Set<Int> = []
    /// 1: temas de 7 misiones. 2: temas de 4 clases con Gis. Desde el 3, sube uno cada vez que un tema crece.
    fileprivate(set) var formato = Self.formatoActual
    /// El examen de 10 preguntas que está a medias o recién terminado.
    fileprivate(set) var intento: Intento?
    fileprivate static let formatoActual = 14

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        hechas = try c.decode(Set<Int>.self, forKey: .hechas)
        aprobado = try c.decode(Bool.self, forKey: .aprobado)
        repasar = try c.decode(Set<Int>.self, forKey: .repasar)
        formato = try c.decodeIfPresent(Int.self, forKey: .formato) ?? 1
        intento = try? c.decodeIfPresent(Intento.self, forKey: .intento)
    }

    /// Pasa el avance de versiones anteriores a las clases de ahora. Un tema aprobado sigue aprobado.
    fileprivate mutating func convertir(_ tema: any Tema) {
        if formato == 1 {
            let misiones = hechas
            hechas = Set(tema.misionesDeCadaClase.indices.filter { tema.misionesDeCadaClase[$0].isSubset(of: misiones) })
            repasar = Set(repasar.compactMap { tema.claseDeCadaRepaso.indices.contains($0) ? tema.claseDeCadaRepaso[$0] : nil })
        }
        // Se aplica un crecimiento detrás de otro, por si alguien brincó varias versiones.
        for f in max(formato, 2)..<Self.formatoActual {
            guard let lugares = tema.crecimientos[f] else { continue }
            let nueva = { (i: Int) in lugares.indices.contains(i) ? lugares[i] : nil }
            hechas = Set(hechas.compactMap(nueva))
            repasar = Set(repasar.compactMap(nueva))
        }
        formato = Self.formatoActual
    }
}

/// Todo lo que la app recuerda de quien aprende. Se guarda solo en su teléfono.
struct Progreso: Codable, Equatable {
    enum EstadoParada: Equatable { case dominado, abierto, cerrado, enPreparacion }

    var grado = 1
    private(set) var temas: [String: AvanceTema] = [:]

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        grado = try c.decode(Int.self, forKey: .grado)
        temas = try c.decode([String: AvanceTema].self, forKey: .temas)
        for tema in Temario.construidos { temas[tema.id]?.convertir(tema) }
    }

    subscript(id: String) -> AvanceTema { temas[id] ?? AvanceTema() }

    // MARK: Camino

    /// El examen es obligatorio: un tema se abre cuando el anterior está dominado.
    /// Cada grado empieza abierto, para que nadie tenga que repetir los anteriores.
    func estado(_ parada: Parada) -> EstadoParada {
        if let tema = parada.tema, self[tema.id].aprobado { return .dominado }
        if let anterior = Temario.anterior(a: parada), estado(anterior) != .dominado { return .cerrado }
        return parada.tema == nil ? .enPreparacion : .abierto
    }

    /// Por qué no se puede abrir todavía.
    func aviso(_ parada: Parada) -> String {
        if parada.tema == nil { return "Este tema está en preparación." }
        return "Se abre cuando apruebes el examen de «\(Temario.anterior(a: parada)?.nombre ?? "")»."
    }

    func dominados(grado: Int) -> Int {
        Temario.grados[grado - 1].filter { estado($0) == .dominado }.count
    }

    /// Dónde está parado: el primer tema sin dominar.
    func actual(grado: Int) -> Parada? {
        Temario.grados[grado - 1].first { estado($0) != .dominado }
    }

    /// Clases terminadas de un grado, contando todos sus temas.
    func clasesHechas(grado: Int) -> Int {
        Temario.grados[grado - 1].compactMap(\.tema).reduce(0) { $0 + self[$1.id].hechas.count }
    }

    // MARK: Clases

    func siguienteClase(_ tema: any Tema) -> Int? {
        tema.clases.indices.first { !self[tema.id].hechas.contains($0) }
    }

    /// Se puede repetir cualquier clase hecha, tomar la que sigue o abrir una que toca repasar.
    func puedeAbrir(_ clase: Int, de tema: any Tema) -> Bool {
        let avance = self[tema.id]
        return avance.aprobado || avance.hechas.contains(clase) || avance.repasar.contains(clase) || siguienteClase(tema) == clase
    }

    /// Las clases que el examen señaló, en el orden del camino. La primera es la que se recomienda.
    var repasos: [(tema: any Tema, clase: Int)] {
        Temario.construidos.flatMap { tema in self[tema.id].repasar.sorted().map { (tema, $0) } }
    }

    mutating func terminar(_ clase: Int, de id: String) {
        temas[id, default: AvanceTema()].hechas.insert(clase)
        temas[id]?.repasar.remove(clase)
    }

    // MARK: Examen

    /// Empieza el examen de 10 preguntas, o uno nuevo si ya se había terminado. El tema dominado no se pierde.
    mutating func empezarExamen(de id: String, cola: [Int]) {
        temas[id, default: AvanceTema()].intento = Intento(cola: cola)
    }

    /// Lo que se falla vuelve al final y queda anotado para repasar. Al encender todas las luces, el tema queda dominado.
    mutating func contestar(bien: Bool, clase: Int, tipo: String = "", de id: String) {
        guard var intento = self[id].intento, intento.actual != nil else { return }
        intento.responder(bien: bien, tipo: tipo)
        temas[id]?.intento = intento
        if !bien { temas[id]?.repasar.insert(clase) }
        if intento.actual == nil { temas[id]?.aprobado = true }
    }
}
