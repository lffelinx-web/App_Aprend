import Foundation

extension Clave {
    static let pintadas = Clave("pintadas")
    static let porParte = Clave("porParte")
    static let unidad = Clave("unidad")
}

/// 1.º, tema 7. Experimento: una barra partida en 10 que vale dos cosas a la vez.
struct TemaProporciones: Tema {
    let id = "proporciones"
    let nombre = "Proporciones y porcentajes"
    let lema = "Pinta la barra y descubre precios, ofertas y porcentajes."
    let controles = [
        Control(clave: .pintadas, nombre: "Partes pintadas", rango: 0...10),
        Control(clave: .porParte, nombre: "Pesos por parte", rango: 1...50),
        Control(clave: .unidad, nombre: "Arriba", rango: 0...1, opciones: ["Kilos", "Porcentaje"]),
    ]
    let libre = v(3, 20, porciento: true)

    static func v(_ pintadas: Int, _ porParte: Int, porciento: Bool = false) -> Valores { [.pintadas: pintadas, .porParte: porParte, .unidad: porciento ? 1 : 0] }

    func resultado(_ v: Valores) -> Double { Double(v[.pintadas]! * v[.porParte]!) }

    /// «30 % de $200 = $60» o «3 kg = $60»
    func operacion(_ v: Valores, oculto: Bool) -> String {
        let n = v[.pintadas]!, p = v[.porParte]!
        return "\(v[.unidad] == 1 ? "\(n * 10) % de $\(p * 10)" : "\(n) kg") = \(oculto ? "?" : "$\(n * p)")"
    }

    let clases: [Leccion] = [Leccion.crecenJuntas, Leccion.multiplicarODividir, Leccion.elValorDeUno, Leccion.deCadaCien, Leccion.cincoYQuince,
                             Leccion.tresNombres, Leccion.quePorcentaje, Leccion.losDescuentos, Leccion.losAumentos]
    var paginas: [Pagina] { Self.cuaderno }
    let crecimientos = [8: [0, 2, 3, 7]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
