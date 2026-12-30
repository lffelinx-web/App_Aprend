import Foundation

extension Clave {
    static let equis = Clave("equis")
    static let veces = Clave("veces")
    static let mas = Clave("mas")
}

/// 1.º, tema 5. Experimento: cajas iguales que guardan un número y fichas sueltas.
struct TemaAlgebra: Tema {
    let id = "algebra"
    let nombre = "Del español al álgebra"
    let lema = "Guarda un número en la caja y escríbelo con una letra."
    let controles = [
        Control(clave: .equis, nombre: "Número de la caja", rango: 1...9),
        Control(clave: .veces, nombre: "Veces", rango: 1...3),
        Control(clave: .mas, nombre: "Fichas", rango: 0...5),
        Control(clave: .forma, nombre: "Fichas", rango: 0...1, opciones: ["Fichas aparte", "En cada grupo"]),
    ]
    let libre = v(5, 2, 3)

    static func v(_ equis: Int, _ veces: Int, _ mas: Int, grupos: Bool = false) -> Valores { [.equis: equis, .veces: veces, .mas: mas, .forma: grupos ? 1 : 0] }

    /// «2𝒙 + 3» o «2(𝒙 + 3)»
    static func expresion(_ v: Valores) -> String {
        let k = v[.veces]!, b = v[.mas]!, coeficiente = k == 1 ? "" : "\(k)"
        if b == 0 { return "\(coeficiente)𝒙" }
        return v[.forma] == 1 && k > 1 ? "\(k)(𝒙 + \(b))" : "\(coeficiente)𝒙 + \(b)"
    }

    func resultado(_ v: Valores) -> Double {
        let (x, k, b) = (v[.equis]!, v[.veces]!, v[.mas]!)
        return Double(v[.forma] == 1 ? k * (x + b) : k * x + b)
    }

    func operacion(_ v: Valores, oculto: Bool) -> String { "\(Self.expresion(v)) = \(oculto ? "?" : num(Int(resultado(v))))" }

    let clases: [Leccion] = [Leccion.elNumeroEscondido, Leccion.variasCajas, Leccion.dePalabrasASimbolos, Leccion.menosQueYMitad, Leccion.deSimbolosAPalabras,
                             Leccion.elOrdenImporta, Leccion.abrirElParentesis, Leccion.juntarLasEquis, Leccion.perimetroConLetras]
    var paginas: [Pagina] { Self.cuaderno }
    let crecimientos = [6: [0, 2, 5, 7]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
