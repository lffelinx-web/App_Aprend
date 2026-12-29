import SwiftUI

enum Ruta: Hashable {
    case tema(String)
    case clase(String, Int)
    case libre(String)
    case examen(String)
}

/// Las pruebas de interfaz corren sin movimiento continuo, para que terminen pronto.
enum Pruebas {
    #if DEBUG
    static let activas = ProcessInfo.processInfo.arguments.contains("-pruebas")
    /// «-con-pizarron» deja que el pizarrón se dibuje a su ritmo.
    static let quietas = activas && !ProcessInfo.processInfo.arguments.contains("-con-pizarron")
    /// «-practicar» entra directo a los ejercicios de la clase.
    static let practicar = activas && ProcessInfo.processInfo.arguments.contains("-practicar")
    #else
    static let activas = false
    static let quietas = false
    static let practicar = false
    #endif
}

enum Pestana: Hashable { case camino, cuaderno }

/// Estado de la app: el progreso guardado y en qué pantalla está.
@Observable
final class Tienda {
    private static let llave = "progreso.v1"

    var progreso: Progreso { didSet { guardar() } }
    var pestana = Pestana.camino
    var ruta: [Ruta] = []

    init() {
        let datos = UserDefaults.standard.data(forKey: Self.llave)
        progreso = datos.flatMap { try? JSONDecoder().decode(Progreso.self, from: $0) } ?? Progreso()
        #if DEBUG
        prepararPruebas()
        #endif
    }

    private func guardar() {
        UserDefaults.standard.set(try? JSONEncoder().encode(progreso), forKey: Self.llave)
    }

    func borrarTodo() {
        progreso = Progreso()
        ruta = []
        pestana = .camino
    }

    /// Cambia la pantalla actual por otra, sin apilarlas.
    func reemplazar(por nueva: Ruta) {
        if ruta.isEmpty { ruta = [nueva] } else { ruta[ruta.count - 1] = nueva }
    }

    /// Verdadero si se llegó a repasar desde el examen.
    var vieneDelExamen: Bool {
        guard ruta.count > 1, case .examen = ruta[ruta.count - 2] else { return false }
        return true
    }

    #if DEBUG
    /// Las pruebas de interfaz arrancan con un progreso conocido.
    private func prepararPruebas() {
        let argumentos = ProcessInfo.processInfo.arguments
        guard argumentos.contains("-pruebas") else { return }
        var inicial = Progreso()
        if argumentos.contains("-clases-signos") { TemaSignos().clases.indices.forEach { inicial.terminar($0, de: "signos") } }
        if argumentos.contains("-signos-aprobado") {
            TemaSignos().clases.indices.forEach { inicial.terminar($0, de: "signos") }
            for pieza in 0..<3 { for _ in 0..<2 { inicial.responder(pieza: pieza, bien: true, repaso: 0, de: "signos") } }
        }
        // «-examen jerarquia» abre el examen de ese tema con sus clases terminadas.
        if let i = argumentos.firstIndex(of: "-examen"), argumentos.count > i + 1 {
            Temario.tema(argumentos[i + 1])?.clases.indices.forEach { inicial.terminar($0, de: argumentos[i + 1]) }
            ruta = [.tema(argumentos[i + 1]), .examen(argumentos[i + 1])]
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
