import Foundation

extension Clave {
    static let sube = Clave("sube")
    static let empieza = Clave("empieza")
    static let minutos = Clave("minutos")
    static let puntoX = Clave("puntoX")
    static let puntoY = Clave("puntoY")
}

/// 1.º, tema 8. Experimento: una cubeta que se llena y la recta que va dibujando.
struct TemaGraficas: Tema {
    let id = "graficas"
    let nombre = "Gráficas y rectas"
    let lema = "Llena una cubeta y mira la recta que dibuja."
    let controles = [
        Control(clave: .minutos, nombre: "Minutos", rango: 0...4),
        Control(clave: .sube, nombre: "Litros por minuto", rango: 0...3),
        Control(clave: .empieza, nombre: "Agua al empezar", rango: 0...4),
    ]
    let libre = [Clave.minutos: 2, .sube: 2, .empieza: 1]

    /// La recta completa, con la cubeta en el minuto 3.
    static func recta(_ sube: Int, _ empieza: Int, minutos: Int = 3) -> Valores { [.minutos: minutos, .sube: sube, .empieza: empieza] }
    /// Un solo punto en la cuadrícula, sin cubeta.
    static func punto(_ x: Int, _ y: Int) -> Valores { recta(0, 0, minutos: 0).merging([.puntoX: x, .puntoY: y]) { $1 } }

    func resultado(_ v: Valores) -> Double { Double(v[.sube]! * v[.minutos]! + v[.empieza]!) }

    func operacion(_ v: Valores, oculto: Bool) -> String {
        if let x = v[.puntoX], let y = v[.puntoY] { return Punto(x, y).texto }
        return "\(Recta(sube: v[.sube]!, empieza: v[.empieza]!).texto)"
    }

    let clases: [Leccion] = [Leccion.dondeEsta, Leccion.elMapaCompleto, Leccion.deLaTablaALaRecta, Leccion.dosLetras, Leccion.leerUnaGrafica,
                             Leccion.queTanRapidoSube, Leccion.dondeEmpieza, Leccion.esProporcionalONo, Leccion.rectasQueBajan]
    var paginas: [Pagina] { Self.cuaderno }
    let crecimientos = [9: [0, 2, 5, 6]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
