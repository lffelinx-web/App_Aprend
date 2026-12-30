import Foundation

/// Lo que se hace en cada pregunta del examen.
enum Parte: Int, CaseIterable, Codable, Identifiable {
    case resuelve, usalo, ayuda
    var id: Int { rawValue }
    var nombre: String { ["Resuelve", "Úsalo", "Ayuda a Estela"][rawValue] }
    var detalle: String { ["Preguntas cortas, sin ayudas", "Situaciones reales", "¿En qué falló? ¿Tiene razón?"][rawValue] }
}

/// Algo que afirma Estela. A veces tiene razón: hay que pensarlo.
struct Razon {
    let dice: String
    let cierto: Bool
    let motivos: [String]
    let correcto: Int

    init(_ dice: String, cierto: Bool, porque motivo: String, otros: [String]) {
        motivos = ([motivo] + otros).shuffled()
        correcto = motivos.firstIndex(of: motivo)!
        (self.dice, self.cierto) = (dice, cierto)
    }
}

/// Una pregunta del examen. No usa el material de las clases: el dibujo sale después, en el porqué.
struct Planteo {
    /// Para no repetir la misma situación al volver a intentarla.
    let tipo: String
    /// De qué trata el problema (dinero, temperatura…), para no contar dos veces lo mismo en un examen.
    var contexto = ""
    /// Lo que pasa, si es un problema. La pregunta es la instrucción del ejercicio.
    var situacion = ""
    let ejercicio: Ejercicio
    let porque: String
    /// Clase que explica la idea.
    let clase: Int
    /// Valores con los que el experimento del tema muestra la respuesta.
    var muestra: Valores?
    /// O un dibujo de pizarrón que la explica.
    var explica: Lamina?

    /// El mismo planteo, con un dibujo en el porqué.
    func con(_ l: Lamina) -> Planteo {
        var p = self
        p.explica = l
        return p
    }

    /// Una respuesta que se escribe, con lo que va después: «−35 metros».
    static func escribe(_ tipo: String, de contexto: String = "", _ situacion: String, _ pregunta: String, _ cuenta: Cuenta, porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        Planteo(tipo: tipo, contexto: contexto, situacion: situacion, ejercicio: ejercicio(pregunta, .escribir([cuenta])), porque: porque, clase: clase, muestra: muestra)
    }

    /// Una cuenta sola. `pide` dice cómo se quiere la respuesta, si no es obvio.
    static func calcula(_ tipo: String, pide: String = "Resuelve", _ cuenta: Cuenta, porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        escribe(tipo, "", pide, cuenta, porque: porque, clase: clase, muestra: muestra)
    }

    /// La primera opción es la correcta; al presentarla se revuelven.
    static func elige(_ tipo: String, de contexto: String = "", _ situacion: String, _ pregunta: String, _ opciones: [String], porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        Planteo(tipo: tipo, contexto: contexto, situacion: situacion, ejercicio: ejercicio(pregunta, .elegir(opciones, correcta: 0)), porque: porque, clase: clase, muestra: muestra)
    }

    /// Estela dice qué hizo: primero se encuentra su error y luego se arregla.
    static func corrige(_ tipo: String, _ dice: String, error: String, otras: [String], arregla: String, _ cuenta: Cuenta, porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        Planteo(tipo: tipo, ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
            dice: dice, error: error, otras: otras, arregla: "Ahora arréglalo: \(arregla)", .escribir([cuenta]), guia: "¡Eso fue! Escribe el resultado correcto.")),
            guia: "Solo hay un error. Tócalo.", casi: "", bien: ""), porque: porque, clase: clase, muestra: muestra)
    }

    static func razon(_ tipo: String, _ dice: String, cierto: Bool, motivo: String, otros: [String], porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        Planteo(tipo: tipo, ejercicio: ejercicio("¿Tiene razón?", .razon(Razon(dice, cierto: cierto, porque: motivo, otros: otros))), porque: porque, clase: clase, muestra: muestra)
    }

    static func ejercicio(_ instruccion: String, _ tipo: Ejercicio.Tipo) -> Ejercicio {
        Ejercicio(instruccion: instruccion, tipo: tipo, guia: "", casi: "", bien: "")
    }
}

/// El examen de un tema: 10 lugares, casi uno por clase. Cada lugar tiene su idea y varias formas de preguntarla.
struct Evaluacion {
    struct Lugar {
        let parte: Parte
        let variantes: [() -> Planteo]

        init(_ parte: Parte, _ variantes: [() -> Planteo]) { (self.parte, self.variantes) = (parte, variantes) }
    }

    static let cuantas = 10
    /// Las partes van mezcladas, y se empieza con una cuenta.
    static let orden: [Parte] = [.resuelve, .usalo, .resuelve, .ayuda, .usalo, .resuelve, .usalo, .ayuda, .resuelve, .usalo]

    /// Termina la frase «Ya dominas X: …».
    let logro: String
    let lugares: [Lugar]
    /// Clases sin pregunta propia: la bienvenida, y las que se usan para entender las demás preguntas.
    var sinPregunta: Set<Int> = [0]
    /// Clases que comparten un lugar: en cada examen sale al menos una.
    var seTurnan: Set<Int> = []

    /// El orden en que se preguntan los lugares en un intento.
    func cola() -> [Int] {
        var porParte = Dictionary(grouping: lugares.indices.shuffled()) { lugares[$0].parte }
        return Self.orden.compactMap { porParte[$0]?.popLast() }
    }
}

/// Escoge cómo se pregunta cada lugar: primero lo que no ha salido, y nunca dos veces seguidas la misma versión.
struct Baraja {
    private let evaluacion: Evaluacion
    private var usados: [String: Int] = [:]
    private var anteriores: [Int: String] = [:]
    /// Lugares que siempre preguntan la misma clase. Se cuentan una sola vez, desde el principio.
    private var fijos: Set<Int> = []

    /// `salieron` es lo que ya se preguntó, para seguir igual después de una pausa.
    init(_ evaluacion: Evaluacion, salieron: [Intento.Salida] = []) {
        self.evaluacion = evaluacion
        // Las clases que tienen su propio lugar ya cuentan: así, los que pueden escoger cubren las que faltan.
        for (i, l) in evaluacion.lugares.enumerated() {
            let clases = Set(l.variantes.map { $0().clase })
            if clases.count == 1 {
                fijos.insert(i)
                usados["clase \(clases.first!)", default: 0] += 1
            }
        }
        for s in salieron where evaluacion.lugares.indices.contains(s.lugar) {
            if let p = evaluacion.lugares[s.lugar].variantes.lazy.map({ $0() }).first(where: { $0.tipo == s.tipo }) { anotar(p, s.lugar) }
        }
    }

    mutating func sacar(_ lugar: Int) -> Planteo {
        let todos = evaluacion.lugares[lugar].variantes.shuffled().map { $0() }
        let p = todos.min { peso($0, lugar) < peso($1, lugar) }!
        anotar(p, lugar)
        return p
    }

    private mutating func anotar(_ p: Planteo, _ lugar: Int) {
        if !fijos.contains(lugar) { usados["clase \(p.clase)", default: 0] += 1 }
        usados[enSuParte(p, lugar), default: 0] += 1
        if !p.contexto.isEmpty { usados[p.contexto, default: 0] += 1 }
        anteriores[lugar] = p.tipo
    }

    /// Dos preguntas de la misma parte no deben tratar la misma idea: una daría la respuesta de la otra.
    private func enSuParte(_ p: Planteo, _ lugar: Int) -> String { "\(evaluacion.lugares[lugar].parte) \(p.clase)" }

    private func peso(_ p: Planteo, _ lugar: Int) -> Int {
        (p.tipo == anteriores[lugar] ? 1000 : 0) + (usados["clase \(p.clase)"] ?? 0) + 10 * (usados[enSuParte(p, lugar)] ?? 0) + (p.contexto.isEmpty ? 0 : usados[p.contexto] ?? 0)
    }
}

/// Cómo va quien presenta el examen. Se guarda, para poder pausarlo sin perder las luces.
struct Intento: Codable, Equatable {
    /// Qué versión de la pregunta salió en un lugar.
    struct Salida: Codable, Equatable { let lugar: Int, tipo: String }

    /// Lugares que faltan, en orden. Lo que se falla vuelve al final.
    private(set) var cola: [Int]
    /// Cuántas veces se ha fallado cada lugar.
    private(set) var fallos: [Int: Int] = [:]
    private(set) var luces = 0
    private(set) var salieron: [Salida] = []

    init(cola: [Int]) { self.cola = cola }

    var actual: Int? { cola.first }
    var total: Int { luces + cola.count }
    var aLaPrimera: Int { total - fallos.count }
    /// Ya se vio cada pregunta una vez y se está volviendo a las que costaron.
    var enRepaso: Bool { luces + fallos.values.reduce(0, +) >= total }

    /// Cada dos fallos de la misma idea conviene volver a la clase.
    func convieneRepasar(_ lugar: Int) -> Bool { (fallos[lugar] ?? 0) > 0 && fallos[lugar]!.isMultiple(of: 2) }

    mutating func responder(bien: Bool, tipo: String) {
        guard !cola.isEmpty else { return }
        let lugar = cola.removeFirst()
        salieron.append(Salida(lugar: lugar, tipo: tipo))
        if bien {
            luces += 1
        } else {
            fallos[lugar, default: 0] += 1
            cola.append(lugar)
        }
    }
}
