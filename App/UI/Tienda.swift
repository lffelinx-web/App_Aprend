import SwiftUI

enum Ruta: Hashable {
    case tema(String)
    case clase(String, Int)
    case libre(String)
    case examen(String)
    case practica
    case experimentos
    /// El índice de Matemáticas.
    case libro
}

/// Las pruebas de interfaz corren sin movimiento continuo, para que terminen pronto.
enum Pruebas {
    #if DEBUG
    static let activas = ProcessInfo.processInfo.arguments.contains("-pruebas")
    /// «-con-pizarron» deja que el pizarrón se dibuje a su ritmo.
    static let quietas = activas && !ProcessInfo.processInfo.arguments.contains("-con-pizarron")
    /// «-practicar» entra directo a los ejercicios de la clase.
    static let practicar = activas && ProcessInfo.processInfo.arguments.contains("-practicar")
    /// Solo salen preguntas del examen que terminan con un dibujo, si las hay.
    static let conDibujo = activas && ProcessInfo.processInfo.arguments.contains("-con-dibujo")
    #else
    static let activas = false
    static let quietas = false
    static let practicar = false
    static let conDibujo = false
    #endif
}

enum Pestana: Hashable { case inicio, materias, camino, cuaderno }

/// Estado de la app: el progreso guardado y en qué pantalla está.
@Observable
final class Tienda {
    private static let llave = "progreso.v1", llaveVista = "bienvenida.v1"

    var progreso: Progreso { didSet { guardar() } }
    var pestana = Pestana.inicio
    /// Solo sale la primera vez, o cuando se pide en Ajustes.
    var bienvenida = false
    /// Cada sección recuerda sus pantallas: al salir de una clase se vuelve a donde se abrió.
    var rutas: [Pestana: [Ruta]] = [:]
    /// Las de la sección que se está viendo.
    var ruta: [Ruta] {
        get { rutas[pestana] ?? [] }
        set { rutas[pestana] = newValue }
    }

    init() {
        let datos = UserDefaults.standard.data(forKey: Self.llave)
        progreso = datos.flatMap { try? JSONDecoder().decode(Progreso.self, from: $0) } ?? Progreso()
        // Quien ya tiene avance no la necesita.
        bienvenida = progreso == Progreso() && !UserDefaults.standard.bool(forKey: Self.llaveVista)
        #if DEBUG
        prepararPruebas()
        #endif
    }

    private func guardar() {
        UserDefaults.standard.set(try? JSONEncoder().encode(progreso), forKey: Self.llave)
    }

    func borrarTodo() {
        progreso = Progreso()
        rutas = [:]
        pestana = .inicio
    }

    func terminarBienvenida(conClase: Bool) {
        UserDefaults.standard.set(true, forKey: Self.llaveVista)
        pestana = .inicio
        ruta = []
        if conClase, let tema = progreso.actual(grado: progreso.grado)?.tema { continuar(tema) }
        bienvenida = false
    }

    func irAInicio() {
        ruta = []
        pestana = .inicio
        ruta = []
    }

    func irAlCamino() {
        ruta = []
        pestana = .camino
        ruta = []
    }

    /// Abre la clase que sigue o, si ya no hay, el examen.
    func continuar(_ tema: any Tema) {
        ruta = [.tema(tema.id), progreso.siguienteClase(tema).map { .clase(tema.id, $0) } ?? .examen(tema.id)]
    }

    /// Cambia la pantalla actual por otra, sin apilarlas.
    func reemplazar(por nueva: Ruta) {
        if ruta.isEmpty { ruta = [nueva] } else { ruta[ruta.count - 1] = nueva }
    }

    /// La pantalla desde la que se abrió esta.
    var anterior: Ruta? { ruta.count > 1 ? ruta[ruta.count - 2] : nil }

    #if DEBUG
    /// Las pruebas de interfaz arrancan con un progreso conocido.
    private func prepararPruebas() {
        let argumentos = ProcessInfo.processInfo.arguments
        guard argumentos.contains("-pruebas") else { return }
        bienvenida = argumentos.contains("-bienvenida")
        var inicial = Progreso()
        func aprobar(_ id: String) {
            inicial.empezarExamen(de: id, cola: [0])
            inicial.contestar(bien: true, clase: 0, de: id)
        }
        if argumentos.contains("-clases-signos") { TemaSignos().clases.indices.forEach { inicial.terminar($0, de: "signos") } }
        if argumentos.contains("-signos-aprobado") {
            TemaSignos().clases.indices.forEach { inicial.terminar($0, de: "signos") }
            aprobar("signos")
        }
        // «-avanzado»: tres temas dominados, el cuarto en su examen y algo que repasar.
        if argumentos.contains("-avanzado") {
            for id in ["signos", "fracciones", "jerarquia", "sucesiones"] {
                Temario.tema(id)?.clases.indices.forEach { inicial.terminar($0, de: id) }
                if id == "sucesiones" { continue }
                aprobar(id)
            }
            inicial.empezarExamen(de: "fracciones", cola: [0])
            inicial.contestar(bien: false, clase: 1, de: "fracciones")
        }
        // «-dominados 3» deja dominados los primeros tres temas.
        if let i = argumentos.firstIndex(of: "-dominados"), argumentos.count > i + 1, let cuantos = Int(argumentos[i + 1]) {
            for tema in Temario.construidos.prefix(cuantos) {
                tema.clases.indices.forEach { inicial.terminar($0, de: tema.id) }
                aprobar(tema.id)
            }
        }
        // «-examen jerarquia» abre el examen de ese tema con sus clases terminadas.
        if let i = argumentos.firstIndex(of: "-examen"), argumentos.count > i + 1 {
            Temario.tema(argumentos[i + 1])?.clases.indices.forEach { inicial.terminar($0, de: argumentos[i + 1]) }
            ruta = [.tema(argumentos[i + 1]), .examen(argumentos[i + 1])]
        }
        // «-cuaderno circulo» abre la libreta con todas las páginas de ese tema.
        if let i = argumentos.firstIndex(of: "-cuaderno"), argumentos.count > i + 1 {
            Temario.tema(argumentos[i + 1])?.clases.indices.forEach { inicial.terminar($0, de: argumentos[i + 1]) }
            pestana = .cuaderno
        }
        progreso = inicial
        // «-ir signos 1» abre directamente esa clase.
        if let i = argumentos.firstIndex(of: "-ir"), argumentos.count > i + 2, let clase = Int(argumentos[i + 2]) { ruta = [.clase(argumentos[i + 1], clase)] }
    }
    #endif
}

extension View {
    /// Marca la respuesta correcta para las pruebas de interfaz. No existe en la versión que se publica.
    @ViewBuilder
    func marcaCorrecta(_ correcta: Bool) -> some View {
        #if DEBUG
        if correcta, ProcessInfo.processInfo.arguments.contains("-pruebas") { accessibilityIdentifier("correcta") } else { self }
        #else
        self
        #endif
    }
}
