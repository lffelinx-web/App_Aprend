import Foundation

extension Clave {
    static let base = Clave("base")
    static let altura = Clave("altura")
}

/// 1.º, tema 11. Experimento: un patio con losetas (área) y un listón que lo rodea (perímetro).
struct TemaCirculo: Tema {
    let id = "circulo"
    let nombre = "Círculo, perímetro y área"
    let lema = "Rodea con listón, cubre con losetas y descubre qué mide cada uno."
    let controles = [
        Control(clave: .base, nombre: "Base", rango: Patio.bases),
        Control(clave: .altura, nombre: "Altura", rango: Patio.alturas),
    ]
    let libre = [Clave.base: 5, .altura: 3]

    func resultado(_ v: Valores) -> Double { Double(Patio.area(v[.base]!, v[.altura]!)) }
    func operacion(_ v: Valores, oculto: Bool) -> String { "\(v[.base]!) × \(v[.altura]!)" + (oculto ? "" : " = \(Patio.area(v[.base]!, v[.altura]!)) m²") }

    let clases: [Leccion] = [Leccion.laOrillaYLoDeAdentro, Leccion.lasRectasDelCirculo, Leccion.trazaTuCirculo, Leccion.elListon, Leccion.queEsPi, Leccion.laVueltaCompleta,
                              Leccion.lasLosetas, Leccion.cortaYMueve, Leccion.laMitadDeUnRomboide, Leccion.dosTrapeciosJuntos, Leccion.elRomboYSusDiagonales, Leccion.figurasConMuchosLados, Leccion.elCirculoEnRebanadas, Leccion.listonOLosetas]
    /// Falta: se escribe cuando estén todas las clases.
    var evaluacion: Evaluacion { Evaluacion(logro: "mides la orilla y lo de adentro de una figura.", lugares: []) }
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
