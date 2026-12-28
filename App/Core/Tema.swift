import Foundation

/// Identifica uno de los controles de un experimento. Cada tema declara los suyos.
struct Clave: Hashable {
    let nombre: String
    init(_ nombre: String) { self.nombre = nombre }
}

typealias Valores = [Clave: Int]

struct Control: Identifiable {
    let clave: Clave
    let nombre: String
    let rango: ClosedRange<Int>
    /// Si tiene opciones, se muestra como botones y el valor es el índice elegido.
    var opciones: [String] = []
    var id: Clave { clave }
}

/// Una de las 7 misiones de un tema: 3 de descubrir, 3 de practicar y 1 reto.
struct Mision {
    enum Tipo { case descubre, practica, reto }

    /// Solo en «descubre»: la predicción y la idea que se guarda en el cuaderno.
    struct Prediccion {
        let pregunta: String
        let opciones: [String]
        let correcta: Int
        let idea: String
        let ejemplo: String
    }

    let tipo: Tipo
    let titulo: String
    let tarea: String
    let inicio: Valores
    /// Controles que no se pueden mover en esta misión.
    let fijos: Set<Clave>
    let porque: String
    var prediccion: Prediccion?
    /// Solo en «practica» y «reto»: el resultado que hay que lograr, sin verlo hasta comprobar.
    var meta: Double?
    var pista = ""
    /// Mensaje cuando llega a la meta pero todavía falta algo.
    var mitad = ""
    /// Misión de «descubre» que explica la idea si se equivoca.
    var repaso = 0
    /// Condición extra. Recibe los valores actuales y todos los intentos, incluido el actual.
    var listo: (Valores, [Valores]) -> Bool = { _, _ in true }
}

/// Primera pieza del examen: lograr un resultado moviendo el experimento.
struct Armado {
    let titulo: String
    let tarea: String
    let meta: Double
    let inicio: Valores
    let fijos: Set<Clave>
    let solucion: Valores
    let porque: String
    let repaso: Int
}

/// Segunda y tercera pieza: encontrar el primer error, o responder a una confusión.
struct Pregunta {
    enum Enunciado: Equatable {
        case error(problema: String, salio: String)
        case duda(String)
    }

    let clase: String
    let enunciado: Enunciado
    let opciones: [String]
    let correcta: Int
    /// Valores con los que el experimento muestra la respuesta.
    let muestra: Valores
    let porque: String
    let repaso: Int

    static func detecta(_ clase: String, problema: String, salio: String, pasos: [String], error: Int,
                        muestra: Valores, porque: String, repaso: Int) -> Pregunta {
        Pregunta(clase: clase, enunciado: .error(problema: problema, salio: salio), opciones: pasos,
                 correcta: error, muestra: muestra, porque: porque, repaso: repaso)
    }

    /// Mezcla la respuesta correcta con las otras y recuerda dónde quedó.
    static func explica(_ clase: String, dice: String, correcta: String, otras: [String],
                        muestra: Valores, porque: String, repaso: Int) -> Pregunta {
        let opciones = ([correcta] + otras).shuffled()
        return Pregunta(clase: clase, enunciado: .duda(dice), opciones: opciones,
                        correcta: opciones.firstIndex(of: correcta)!, muestra: muestra, porque: porque, repaso: repaso)
    }
}

struct Examen {
    let titulo: String
    let roto: String
    let reparado: String
    /// Lo que se hace en Arma, Detecta y Explica.
    let acciones: [String]
    /// Termina la frase «Dominaste X: …».
    let logro: String
    /// `aciertos` vale 0 o 1: el segundo ejercicio seguido es más difícil.
    let arma: (_ aciertos: Int) -> Armado
    let detecta: (_ anterior: String?) -> Pregunta
    let explica: (_ anterior: String?) -> Pregunta
}

/// Un tema es un solo experimento más el contenido que se construye sobre él.
protocol Tema {
    var id: String { get }
    var nombre: String { get }
    var lema: String { get }
    var controles: [Control] { get }
    var libre: Valores { get }
    var misiones: [Mision] { get }
    var examen: Examen { get }
    /// Clases con Gis. La llave es la misión a la que sustituyen.
    var lecciones: [Int: Leccion] { get }

    /// Corrige combinaciones imposibles, como llenar más partes de las que hay.
    func ajustar(_ v: Valores) -> Valores
    func rango(_ control: Control, _ v: Valores) -> ClosedRange<Int>
    /// Lo que se compara con la meta y lo que anima la escena.
    func resultado(_ v: Valores) -> Double
    /// Dónde empieza la escena mientras el resultado está oculto.
    func salida(_ v: Valores) -> Double
    func operacion(_ v: Valores, oculto: Bool) -> String
    func lectura(_ v: Valores) -> (nombre: String, valor: String)
}

extension Tema {
    var lecciones: [Int: Leccion] { [:] }
    func ajustar(_ v: Valores) -> Valores { v }
    func rango(_ control: Control, _ v: Valores) -> ClosedRange<Int> { control.rango }
    func salida(_ v: Valores) -> Double { 0 }

    func cambiar(_ clave: Clave, a valor: Int, en v: Valores) -> Valores {
        guard let control = controles.first(where: { $0.clave == clave }) else { return v }
        let r = rango(control, v)
        var nuevo = v
        nuevo[clave] = min(max(valor, r.lowerBound), r.upperBound)
        return ajustar(nuevo)
    }
}
