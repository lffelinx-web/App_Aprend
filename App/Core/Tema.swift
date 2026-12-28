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

/// Primera pieza del examen: resolver un ejercicio al primer intento.
struct Reactivo {
    let ejercicio: Ejercicio
    let porque: String
    /// Clase que explica la idea si se equivoca.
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
    /// `aciertos` vale 0 o 1: el primer ejercicio se toca y el segundo se resuelve sin dibujo.
    let arma: (_ aciertos: Int) -> Reactivo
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
    /// Las clases, en orden. Al terminarlas toca el examen.
    var clases: [Leccion] { get }
    var examen: Examen { get }

    /// Corrige combinaciones imposibles, como llenar más partes de las que hay.
    func ajustar(_ v: Valores) -> Valores
    func rango(_ control: Control, _ v: Valores) -> ClosedRange<Int>
    /// Lo que se compara con la meta y lo que anima la escena.
    func resultado(_ v: Valores) -> Double
    /// Dónde empieza la escena mientras el resultado está oculto.
    func salida(_ v: Valores) -> Double
    func operacion(_ v: Valores, oculto: Bool) -> String
    /// Clases que ya cuentan como hechas para quien usó la versión de 7 misiones.
    var misionesDeCadaClase: [Set<Int>] { get }
    /// A qué clase corresponde el repaso de cada misión anterior de «descubre».
    var claseDeCadaRepaso: [Int] { get }
}

extension Tema {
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
