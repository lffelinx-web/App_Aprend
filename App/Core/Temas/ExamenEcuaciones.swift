import Foundation

/// El examen de Ecuaciones lineales.
extension TemaEcuaciones {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "resuelves ecuaciones, las usas en problemas y sabes comprobar tu respuesta.",
        lugares: [
            .init(.resuelve, [multiplicaYSuma]),
            .init(.resuelve, [division]),
            .init(.resuelve, [multiplicaYResta]),
            .init(.resuelve, [enLosDosLados]),
            .init(.usalo, [boletos, renta, clases]),
            .init(.usalo, [gasto, regalo, bajan]),
            .init(.usalo, [subioLaTemperatura, deposito, subioElBuzo]),
            .init(.usalo, [reparto, equipos, liston]),
            .init(.ayuda, [noDividio, volvioARestar, restoEnVezDeDividir, volvioADividir, restoAlReves]),
            .init(.ayuda, [unSoloLadoFalso, comprobarCierto, negativaFalso, conPuntoCierto, restarElTresFalso, quitarEquisCierto]),
        ])

    /// La comprobación en el experimento, si cabe.
    private static func dibujo(_ x: Int, _ k: Int, _ b: Int) -> Valores? {
        (1...9).contains(x) && (1...3).contains(k) && (0...6).contains(b) && k * x + b <= 33 ? v(x, k, b, k * x + b) : nil
    }

    private static func resuelve(_ tipo: String, _ ecuacion: String, _ x: Int, porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        .escribe(tipo, ecuacion, "¿Cuánto vale 𝒙?", Cuenta("𝒙 =", x), porque: porque, clase: clase, muestra: muestra)
    }

    // MARK: Resuelve

    private static func multiplicaYSuma() -> Planteo {
        let k = Int.random(in: 2...7), x = Int.random(in: 3...12), b = Int.random(in: 2...15), t = k * x + b
        return resuelve("suma", "\(k)𝒙 + \(b) = \(t)", x, porque: "Quita \(b) de los dos lados: \(t) − \(b) = \(k * x). Luego divide: \(k * x) ÷ \(k) = \(x).", clase: 1, muestra: dibujo(x, k, b))
    }

    private static func division() -> Planteo {
        let k = Int.random(in: 3...9), t = Int.random(in: 4...12)
        return resuelve("division", "𝒙 ÷ \(k) = \(t)", k * t, porque: "Una división se deshace multiplicando: \(t) × \(k) = \(t * k).", clase: 3)
    }

    private static func multiplicaYResta() -> Planteo {
        let k = Int.random(in: 2...7), x = Int.random(in: 3...12), b = Int.random(in: 1...(k * x - 1)), t = k * x - b
        return resuelve("resta", "\(k)𝒙 − \(b) = \(t)", x, porque: "Primero suma \(b) a los dos lados: \(t) + \(b) = \(k * x). Luego divide: \(k * x) ÷ \(k) = \(x).", clase: 4)
    }

    private static func enLosDosLados() -> Planteo {
        let c = Int.random(in: 1...4), k = c + Int.random(in: 2...4), x = Int.random(in: 2...9), b = Int.random(in: 1...12), d = (k - c) * x + b
        return resuelve("dos lados", "\(k)𝒙 + \(b) = \(c == 1 ? "" : "\(c)")𝒙 + \(d)", x,
                        porque: "Quita \(c == 1 ? "" : "\(c)")𝒙 de los dos lados: \(k - c)𝒙 + \(b) = \(d). Luego \(d) − \(b) = \(d - b), y \(d - b) ÷ \(k - c) = \(x).", clase: 5)
    }

    // MARK: Úsalo

    /// Varias cosas iguales y algo aparte.
    private static func iguales(_ tipo: String, de contexto: String, _ k: Int, _ x: Int, _ b: Int, _ situacion: (Int) -> String, _ pregunta: String, _ unidad: String) -> Planteo {
        let t = k * x + b
        return .escribe(tipo, de: contexto, situacion(t), pregunta, Cuenta("", x, " \(unidad)"), porque: "Es \(k)𝒙 + \(b) = \(t). Quita lo que va aparte: \(t) − \(b) = \(k * x). Luego divide: \(k * x) ÷ \(k) = \(x).", clase: 6)
    }

    private static func boletos() -> Planteo {
        let k = Int.random(in: 3...6), x = Int.random(in: 8...16) * 5, b = Int.random(in: 4...9) * 5
        return iguales("boletos", de: "dinero", k, x, b, { "Pagaste \($0) pesos por \(k) boletos iguales y un refresco de \(b) pesos." }, "¿Cuánto cuesta cada boleto?", "pesos")
    }

    private static func renta() -> Planteo {
        let k = Int.random(in: 6...12), x = Int.random(in: 2...7), b = Int.random(in: 2...6) * 10
        return iguales("renta", de: "viaje", k, x, b, { "Rentar una bici cuesta \(b) pesos, más \(k) por cada hora. Pagaste \($0) pesos." }, "¿Cuántas horas la usaste?", "horas")
    }

    private static func clases() -> Planteo {
        let k = Int.random(in: 4...8), x = Int.random(in: 5...12), b = Int.random(in: 5...20)
        return iguales("clases", de: "escuela", k, x, b, { "Para un examen de \($0) ejercicios ya hiciste \(b). Quieres terminar en \(k) días, haciendo los mismos cada día." }, "¿Cuántos harás por día?", "ejercicios")
    }

    /// Se quita algo y se sabe lo que queda.
    private static func quedo(_ tipo: String, de contexto: String, _ b: Int, _ t: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", t + b, " \(unidad)"), porque: "Es 𝒙 − \(b) = \(t). Una resta se deshace sumando: \(t) + \(b) = \(t + b).", clase: 2)
    }

    private static func gasto() -> Planteo {
        let b = Int.random(in: 12...60), t = Int.random(in: 15...90)
        return quedo("gasto", de: "dinero", b, t, "Gastaste \(b) pesos en la tienda y te quedan \(t).", "¿Cuánto dinero tenías?", "pesos")
    }

    private static func regalo() -> Planteo {
        let b = Int.random(in: 8...25), t = Int.random(in: 20...60)
        return quedo("regalo", de: "juego", b, t, "Rosa le regaló \(b) estampas a su primo y se quedó con \(t).", "¿Cuántas estampas tenía?", "estampas")
    }

    private static func bajan() -> Planteo {
        let b = Int.random(in: 6...18), t = Int.random(in: 9...30)
        return quedo("bajan", de: "viaje", b, t, "En una parada bajan \(b) personas de un camión y quedan \(t).", "¿Cuántas personas iban?", "personas")
    }

    /// La respuesta sale bajo cero.
    private static func bajoCero(_ tipo: String, de contexto: String, _ b: Int, _ t: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", t - b, " \(unidad)"), porque: "Es 𝒙 + \(b) = \(num(t)). Quita \(b) de los dos lados: \(num(t)) − \(b) = \(num(t - b)). Puede ser negativo.", clase: 7)
    }

    private static func subioLaTemperatura() -> Planteo {
        let t = Int.random(in: 1...6), b = t + Int.random(in: 2...8)
        return bajoCero("temperatura", de: "temperatura", b, t, "La temperatura subió \(b) grados y ahora hay \(t) °C.", "¿Qué temperatura había antes?", "°C")
    }

    private static func deposito() -> Planteo {
        let t = Int.random(in: 1...8) * 10, b = t + Int.random(in: 2...9) * 10
        return bajoCero("deposito", de: "dinero", b, t, "Depositaron \(b) pesos en una cuenta y ahora su saldo es de \(t) pesos.", "¿Qué saldo tenía antes?", "pesos")
    }

    private static func subioElBuzo() -> Planteo {
        let t = -Int.random(in: 2...9), b = Int.random(in: 4...12)
        return bajoCero("buzo", de: "mar", b, t, "Un buzo subió \(b) metros y ahora está a \(num(t)) metros. La superficie es el 0.", "¿A qué altura estaba antes?", "metros")
    }

    /// Algo se reparte y se sabe cuánto le toca a cada uno.
    private static func toca(_ tipo: String, de contexto: String, _ k: Int, _ t: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", k * t, " \(unidad)"), porque: "Es 𝒙 ÷ \(k) = \(t). Una división se deshace multiplicando: \(t) × \(k) = \(t * k).", clase: 3)
    }

    private static func reparto() -> Planteo {
        let k = Int.random(in: 4...9), t = Int.random(in: 5...12)
        return toca("reparto", de: "comida", k, t, "Una bolsa de dulces se repartió entre \(k) niños. A cada uno le tocaron \(t).", "¿Cuántos dulces traía la bolsa?", "dulces")
    }

    private static func equipos() -> Planteo {
        let k = Int.random(in: 4...8), t = Int.random(in: 5...11)
        return toca("equipos", de: "escuela", k, t, "Un grupo se dividió en \(k) equipos iguales. Quedaron \(t) alumnos en cada equipo.", "¿Cuántos alumnos hay en el grupo?", "alumnos")
    }

    private static func liston() -> Planteo {
        let k = Int.random(in: 3...8), t = Int.random(in: 6...15)
        return toca("liston", de: "taller", k, t, "Un listón se cortó en \(k) partes iguales. Cada parte mide \(t) centímetros.", "¿Cuánto medía el listón?", "centímetros")
    }

    // MARK: Ayuda a Estela

    private static func mal(_ tipo: String, _ ecuacion: String, salio: Int, bien: Int, error: String, otras: [String], porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        .corrige(tipo, "En \(ecuacion) me salió 𝒙 = \(num(salio)).", error: error, otras: otras, arregla: ecuacion, Cuenta("𝒙 =", bien), porque: porque, clase: clase, muestra: muestra)
    }

    private static func noDividio() -> Planteo {
        let k = Int.random(in: 2...5), x = Int.random(in: 3...9)
        // Que olvidar o sumar el número suelto no dé lo mismo que olvidar dividir.
        let b = (1...9).filter { $0 != k * x * (k - 1) && $0 * 2 != k * x * (k - 1) }.randomElement()!, t = k * x + b
        return mal("no dividio", "\(k)𝒙 + \(b) = \(t)", salio: k * x, bien: x, error: "Se le olvidó dividir entre \(k)", otras: ["Se le olvidó quitar el \(b)", "Sumó en vez de restar"],
                   porque: "\(k * x) es lo que valen las \(k) 𝒙 juntas. Una sola vale \(k * x) ÷ \(k) = \(x).", clase: 1, muestra: dibujo(x, k, b))
    }

    private static func volvioARestar() -> Planteo {
        let b = Int.random(in: 2...9), t = b + Int.random(in: 1...12)
        return mal("volvio a restar", "𝒙 − \(b) = \(t)", salio: t - b, bien: t + b, error: "Restó en vez de sumar", otras: ["Sumó en vez de restar", "Se le olvidó el \(b)"],
                   porque: "Una resta se deshace sumando: \(t) + \(b) = \(t + b).", clase: 2)
    }

    private static func restoEnVezDeDividir() -> Planteo {
        let k = Int.random(in: 3...7), x = Int.random(in: 3...9)
        return mal("resto", "\(k)𝒙 = \(k * x)", salio: k * x - k, bien: x, error: "Restó en vez de dividir", otras: ["Multiplicó en vez de restar", "Dividió dos veces"],
                   porque: "\(k)𝒙 es \(k) veces 𝒙. Para saber cuánto vale una: \(k * x) ÷ \(k) = \(x).", clase: 1, muestra: dibujo(x, k, 0))
    }

    private static func volvioADividir() -> Planteo {
        let k = Int.random(in: 2...5), t = k * Int.random(in: 3...6)
        return mal("volvio a dividir", "𝒙 ÷ \(k) = \(t)", salio: t / k, bien: t * k, error: "Volvió a dividir", otras: ["Restó en vez de dividir", "Se le olvidó el \(k)"],
                   porque: "Una división se deshace multiplicando: \(t) × \(k) = \(t * k).", clase: 3)
    }

    private static func restoAlReves() -> Planteo {
        let t = Int.random(in: 1...6), b = t + (2...8).filter { $0 != t }.randomElement()!
        return mal("al reves", "𝒙 + \(b) = \(t)", salio: b - t, bien: t - b, error: "Restó al revés: \(b) − \(t)", otras: ["Sumó en vez de restar", "Se le olvidó el \(b)"],
                   porque: "Se quitan \(b) de los dos lados: \(t) − \(b) = \(num(t - b)). Sí puede ser negativo.", clase: 7)
    }

    private static func unSoloLadoFalso() -> Planteo {
        let x = Int.random(in: 3...9), b = Int.random(in: 2...6)
        return .razon("un lado", "En 𝒙 + \(b) = \(x + b) basta con quitar \(b) del lado de la 𝒙.", cierto: false, motivo: "También se quita del otro lado.", otros: ["El otro lado nunca cambia.", "Primero hay que dividir."],
                      porque: "Si solo quitas de un lado, ya no son iguales. En los dos: \(x + b) − \(b) = \(x).", clase: 0, muestra: dibujo(x, 1, b))
    }

    private static func comprobarCierto() -> Planteo {
        let x = Int.random(in: 3...9), b = Int.random(in: 1...6)
        return .razon("comprobar", "Si 2𝒙 + \(b) = \(2 * x + b), puedo comprobar que 𝒙 = \(x).", cierto: true, motivo: "Pones el \(x) en lugar de la 𝒙.", otros: ["Todas las respuestas están bien.", "Basta con volver a resolverla."],
                      porque: "2 × \(x) + \(b) = \(2 * x + b). Los dos lados dan lo mismo, así que está bien.", clase: 0, muestra: dibujo(x, 2, b))
    }

    private static func negativaFalso() -> Planteo {
        let t = Int.random(in: 1...6), b = t + Int.random(in: 2...8)
        return .razon("negativa", "En 𝒙 + \(b) = \(t) me salió \(num(t - b)). Es negativo: está mal.", cierto: false, motivo: "Al comprobarlo sí da \(t).", otros: ["La 𝒙 siempre es positiva.", "Hay que quitarle el signo."],
                      porque: "\(num(t - b)) + \(b) = \(t). La 𝒙 puede ser cualquier número, también uno negativo.", clase: 7)
    }

    private static func conPuntoCierto() -> Planteo {
        let e = Int.random(in: 2...8)
        return .razon("con punto", "En 2𝒙 = \(2 * e + 1), la 𝒙 vale \(e).5.", cierto: true, motivo: "2 veces \(e).5 da \(2 * e + 1).", otros: ["Toda 𝒙 lleva punto.", "\(2 * e + 1) − 2 da \(e).5."],
                      porque: "\(2 * e + 1) ÷ 2 = \(e).5. La 𝒙 también puede ser un número con punto.", clase: 7)
    }

    private static func restarElTresFalso() -> Planteo {
        let k = Int.random(in: 3...6), x = Int.random(in: 3...9)
        return .razon("restar", "En \(k)𝒙 = \(k * x) hay que restar \(k) para dejar sola la 𝒙.", cierto: false, motivo: "El \(k) está multiplicando.", otros: ["Siempre se resta para despejar.", "Hay que sumar \(k)."],
                      porque: "\(k)𝒙 es \(k) por 𝒙, y se deshace dividiendo: \(k * x) ÷ \(k) = \(x).", clase: 1, muestra: dibujo(x, k, 0))
    }

    private static func quitarEquisCierto() -> Planteo {
        let x = Int.random(in: 2...9)
        return .razon("quitar equis", "En 3𝒙 = 𝒙 + \(2 * x) puedo quitar una 𝒙 de cada lado.", cierto: true, motivo: "A los dos se les quita lo mismo.", otros: ["La 𝒙 vale 0 cuando está sola.", "La 𝒙 solo puede ir de un lado."],
                      porque: "Queda 2𝒙 = \(2 * x), y \(2 * x) ÷ 2 = \(x). Las dos 𝒙 que quitas valen lo mismo.", clase: 5)
    }
}
