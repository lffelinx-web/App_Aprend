import Foundation

extension Clave {
    static let piso = Clave("piso")
    static let operacion = Clave("operacion")
    static let numero = Clave("numero")
}

/// 1.º, tema 1. Experimento: un elevador que sube con globos y baja con pesas.
struct TemaSignos: Tema {
    static let sumar = 0, restar = 1

    let id = "signos"
    let nombre = "Números con signo"
    let lema = "Bajo cero también se cuenta: sube con globos, baja con pesas."
    let controles = [
        Control(clave: .piso, nombre: "Piso de salida", rango: -6...6),
        Control(clave: .operacion, nombre: "Operación", rango: 0...1, opciones: ["Sumar", "Restar"]),
        Control(clave: .numero, nombre: "Número", rango: -6...6),
    ]
    let libre = v(-2, restar, -3)

    static func v(_ piso: Int, _ operacion: Int, _ numero: Int) -> Valores {
        [.piso: piso, .operacion: operacion, .numero: numero]
    }

    static func suma(_ v: Valores) -> Bool { v[.operacion] == sumar }
    static func llegada(_ v: Valores) -> Int { v[.piso]! + (suma(v) ? 1 : -1) * v[.numero]! }

    /// «2 + (−5)»
    static func expresion(_ v: Valores) -> String {
        let n = v[.numero]!
        return "\(num(v[.piso]!)) \(suma(v) ? "+" : "−") \(n < 0 ? "(\(num(n)))" : num(n))"
    }

    /// El edificio va del −6 al 6: el número nunca saca al elevador.
    func ajustar(_ v: Valores) -> Valores {
        let menor = Self.suma(v) ? -6 - v[.piso]! : v[.piso]! - 6
        var nuevo = v
        nuevo[.numero] = max(-6, menor, min(6, menor + 12, v[.numero]!))
        return nuevo
    }

    func resultado(_ v: Valores) -> Double { Double(Self.llegada(v)) }
    func salida(_ v: Valores) -> Double { Double(v[.piso]!) }
    func operacion(_ v: Valores, oculto: Bool) -> String { "\(Self.expresion(v)) = \(oculto ? "?" : num(Self.llegada(v)))" }

    let clases: [Leccion] = [Leccion.bajoCero, Leccion.cualEsMayor, Leccion.subirDesdeAbajo, Leccion.sumarNegativos, Leccion.restarYCruzar, Leccion.restarNegativos,
                             Leccion.variasDeudas, Leccion.negativoPorNegativo, Leccion.repartirDeudas, Leccion.compruebaLaDivision, Leccion.negativosEnLaVida]
    var paginas: [Pagina] { Self.cuaderno }
    let crecimientos = [3: [0, 3, 5, 9], 13: [0, 1, 2, 3, 4, 5, 6, 7, 8, 10]]
    let misionesDeCadaClase: [Set<Int>] = [[0], [1, 3], [2, 4], [5, 6]]
    let claseDeCadaRepaso = [0, 1, 2]
}
