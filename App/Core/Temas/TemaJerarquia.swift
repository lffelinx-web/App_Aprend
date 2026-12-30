import Foundation

extension Clave {
    static let sueltas = Clave("sueltas")
    static let charolas = Clave("charolas")
    static let porCharola = Clave("porCharola")
    static let forma = Clave("forma")
}

/// 1.º, tema 3. Experimento: una panadería con conchas sueltas y charolas completas.
struct TemaJerarquia: Tema {
    /// Las sueltas aparte, «2 + 3 × 4», o acomodadas también en charolas, «(2 + 3) × 4».
    static let aparte = 0, juntas = 1

    let id = "jerarquia"
    let nombre = "Operaciones y jerarquía"
    let lema = "Primero las charolas, después las sueltas."
    let controles = [
        Control(clave: .sueltas, nombre: "Primer número", rango: 1...4),
        Control(clave: .charolas, nombre: "Segundo número", rango: 1...4),
        Control(clave: .porCharola, nombre: "Conchas por charola", rango: 1...6),
        Control(clave: .forma, nombre: "Paréntesis", rango: 0...1, opciones: ["Sin paréntesis", "Con paréntesis"]),
    ]
    let libre = v(2, 3, 4, aparte)

    static func v(_ sueltas: Int, _ charolas: Int, _ porCharola: Int, _ forma: Int) -> Valores {
        [.sueltas: sueltas, .charolas: charolas, .porCharola: porCharola, .forma: forma]
    }

    static func expresion(_ v: Valores) -> Expresion {
        let (a, b, c) = (v[.sueltas]!, v[.charolas]!, v[.porCharola]!)
        return Expresion(v[.forma] == juntas ? "(\(a) + \(b)) × \(c)" : "\(a) + \(b) × \(c)")
    }

    func resultado(_ v: Valores) -> Double { Double(Self.expresion(v).valor) }
    func operacion(_ v: Valores, oculto: Bool) -> String {
        let e = Self.expresion(v)
        return "\(e.texto) = \(oculto ? "?" : num(e.valor))"
    }

    let clases: [Leccion] = [Leccion.charolasYSueltas, Leccion.repartirVaAntes, Leccion.queVaPrimero, Leccion.dosPaquetes, Leccion.losParentesisMandan,
                             Leccion.empateSumaYResta, Leccion.empatePorYEntre, Leccion.cuentasLargas, Leccion.importaElOrden, Leccion.porPartes, Leccion.repartirElPor]
    var paginas: [Pagina] { Self.cuaderno }
    let crecimientos = [4: [0, 2, 4, 7], 12: [0, 1, 2, 3, 4, 5, 6, 7, 8, 10]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
