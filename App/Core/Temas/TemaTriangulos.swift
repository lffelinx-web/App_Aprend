import Foundation

extension Clave {
    static let ladoA = Clave("ladoA")
    static let ladoB = Clave("ladoB")
    static let ladoC = Clave("ladoC")
}

/// 1.º, tema 10. Experimento: palitos unidos por las puntas. Con tres no se mueve; con cuatro, sí.
struct TemaTriangulos: Tema {
    let id = "triangulos"
    let nombre = "Triángulos y cuadriláteros"
    let lema = "Arma figuras con palitos y descubre cuáles no se mueven."
    let controles = [
        Control(clave: .ladoA, nombre: "Palito de abajo", rango: 1...9),
        Control(clave: .ladoB, nombre: "Palito izquierdo", rango: 1...9),
        Control(clave: .ladoC, nombre: "Palito derecho", rango: 1...9),
    ]
    let libre = [Clave.ladoA: 6, .ladoB: 5, .ladoC: 4]

    static func palitos(_ v: Valores) -> Palitos { Palitos(v[.ladoA]!, v[.ladoB]!, v[.ladoC]!) }
    func resultado(_ v: Valores) -> Double { Double(v[.ladoA]! * 100 + v[.ladoB]! * 10 + v[.ladoC]!) }
    func operacion(_ v: Valores, oculto: Bool) -> String { oculto ? "¿?" : Self.palitos(v).cierra ? "Sí cierra" : "No alcanza" }

    let clases: [Leccion] = [Leccion.tresLados, Leccion.siempreCierran, Leccion.porSusLados, Leccion.porSusAngulos, Leccion.losTresJuntan, Leccion.elAnguloQueFalta, Leccion.conSusTresLados,
                              Leccion.conOtrosDatos, Leccion.lasAlturas, Leccion.lasMedianas, Leccion.mediatricesYBisectrices,
                              Leccion.cuatroLados, Leccion.cuatroParalelogramos, Leccion.lasDiagonales, Leccion.losCuatroJuntan]
    /// Falta: se escribe cuando estén todas las clases.
    var evaluacion: Evaluacion { Evaluacion(logro: "clasificas y trazas triángulos y cuadriláteros.", lugares: []) }
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
