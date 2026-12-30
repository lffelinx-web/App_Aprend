import Foundation

extension Clave {
    static let abertura = Clave("abertura")
    static let largo = Clave("largo")
}

/// 1.º, tema 9. Experimento: un acordeón que se abre sin soltar una punta.
struct TemaAngulos: Tema {
    let id = "angulos"
    let nombre = "Ángulos y trazos"
    let lema = "Abre el acordeón y descubre qué es un ángulo."
    let controles = [
        Control(clave: .abertura, nombre: "Cuánto se abre", rango: 0...180),
        Control(clave: .largo, nombre: "Largo de los lados", rango: 1...3),
    ]
    let libre = [Clave.abertura: 45, .largo: 3]

    func resultado(_ v: Valores) -> Double { Double(v[.abertura]!) }
    func operacion(_ v: Valores, oculto: Bool) -> String { oculto ? "¿?" : "\(v[.abertura]!)°" }

    let clases: [Leccion] = [Leccion.queEsUnAngulo, Leccion.cuantosGrados, Leccion.elTransportador, Leccion.puntosYNombres,
                             Leccion.losQueSeCompletan, Leccion.rectasQueSeCruzan, Leccion.elCompas, Leccion.laMitadJusta, Leccion.partirUnAngulo,
                             Leccion.copiarUnAngulo, Leccion.elCaminoMasCorto, Leccion.rectasQueNoSeTocan]
    /// Falta: se escribe cuando estén todas las clases.
    var evaluacion: Evaluacion { Evaluacion(logro: "mides ángulos y haces trazos con regla y compás.", lugares: []) }
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
