import Foundation

extension Clave {
    static let total = Clave("total")
}

/// 1.º, tema 6. Experimento: una balanza con cajas y fichas de un lado y un peso del otro.
struct TemaEcuaciones: Tema {
    let id = "ecuaciones"
    let nombre = "Ecuaciones lineales"
    let lema = "Equilibra la balanza y descubre cuánto vale 𝒙."
    let controles = [
        Control(clave: .equis, nombre: "Número de la caja", rango: 1...9),
        Control(clave: .veces, nombre: "Cajas", rango: 1...3),
        Control(clave: .mas, nombre: "Fichas", rango: 0...6),
        Control(clave: .total, nombre: "Del otro lado", rango: 1...33),
    ]
    let libre = v(3, 2, 3, 11)

    static func v(_ equis: Int, _ veces: Int, _ mas: Int, _ total: Int) -> Valores { [.equis: equis, .veces: veces, .mas: mas, .total: total] }

    /// «2𝒙 + 3 = 11»
    static func ecuacion(_ k: Int, _ b: Int, _ total: Int) -> String { Balanza(cajas: k, fichas: b, igualA: total).texto }

    /// Lo que pesa el lado de las cajas.
    func resultado(_ v: Valores) -> Double { Double(v[.veces]! * v[.equis]! + v[.mas]!) }

    func operacion(_ v: Valores, oculto: Bool) -> String {
        let (x, k, b) = (v[.equis]!, v[.veces]!, v[.mas]!)
        return "\(k == 1 ? "" : "\(k) × ")\(x)\(b == 0 ? "" : " + \(b)") = \(oculto ? "?" : num(Int(resultado(v))))"
    }

    let clases: [Leccion] = [Leccion.laBalanza, Leccion.masDeUnaCaja, Leccion.deRegreso, Leccion.deshacerUnaDivision, Leccion.dosPasosConResta,
                             Leccion.cajasEnLosDosLados, Leccion.historiasConEquis, Leccion.respuestasInesperadas]
    var paginas: [Pagina] { Self.cuaderno }
    let crecimientos = [7: [0, 1, 2, 5]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
