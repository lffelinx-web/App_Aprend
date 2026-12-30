import Foundation

/// El examen de Proporciones y porcentajes.
extension TemaProporciones {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "calculas precios y porcentajes, y sabes qué pasa con un descuento o un aumento.",
        lugares: [
            .init(.resuelve, [deCadaDiez]),
            .init(.resuelve, [conCinco]),
            .init(.resuelve, [conPunto, conFraccion]),
            .init(.resuelve, [quePorciento]),
            .init(.usalo, [receta, agua, copias]),
            .init(.usalo, [cuadernos, trabajo, gasolina]),
            .init(.usalo, [tenis, boleto, curso]),
            .init(.usalo, [pasaje, renta, alumnos]),
            .init(.ayuda, [sumoEnVez, porcentajeFijo, multiplicoMal, puntoMal, parteComoPorcentaje, pagoElDescuento]),
            .init(.ayuda, [subeYBajaFalso, masPorcentajeFalso, todoCreceFalso, laMitadCierto, loQuePagasCierto, mitadDelDiezCierto]),
        ])

    // MARK: Resuelve

    private static func deCadaDiez() -> Planteo {
        let q = [2, 3, 4, 6, 7, 8, 9].randomElement()!, p = Int.random(in: 3...25)
        return .calcula("diez", Cuenta("\(q * 10) % de \(p * 10) =", q * p), porque: "El 10 % de \(p * 10) son \(p). El \(q * 10) % son \(q) veces eso: \(q) × \(p) = \(q * p).", clase: 3, muestra: v(q, p, porciento: true))
    }

    private static func conCinco() -> Planteo {
        let diez = Int.random(in: 2...12) * 2, q = [5, 15, 25].randomElement()!, sale = diez * q / 10
        return .calcula("cinco", Cuenta("\(q) % de \(diez * 10) =", sale),
                        porque: q == 5 ? "El 10 % son \(diez), y el 5 % es la mitad: \(diez) ÷ 2 = \(sale)." : "El 10 % son \(diez) y el 5 % son \(diez / 2). El \(q) % es \(q == 15 ? "\(diez)" : "\(diez) + \(diez)") + \(diez / 2) = \(sale).", clase: 4)
    }

    private static func conPunto() -> Planteo {
        let q = Bool.random() ? Int.random(in: 2...9) : Int.random(in: 11...99)
        return .calcula("punto", pide: "Escríbelo con punto decimal", Cuenta("\(q) % =", decimal: Double(q) / 100), porque: "Por ciento quiere decir de cada 100: \(q) ÷ 100 = \(decimal(Double(q) / 100)).", clase: 5)
    }

    private static func conFraccion() -> Planteo {
        let (a, b) = [(1, 4), (3, 4), (1, 5), (2, 5), (3, 5), (4, 5), (7, 10), (3, 20), (9, 20)].randomElement()!, k = 100 / b
        return .calcula("fraccion", pide: "Escríbela como porcentaje", Cuenta("\(a)/\(b) =", a * k, " %"), porque: "Haz que abajo quede 100. Multiplica los dos por \(k): \(a) × \(k) = \(a * k), así que es el \(a * k) %.", clase: 5)
    }

    private static func quePorciento() -> Planteo {
        let total = [20, 25, 40, 50, 80].randomElement()!, q = (total == 25 ? [12, 20, 40, 60, 80] : total == 50 ? [6, 10, 30, 60, 70] : [10, 30, 60, 70, 90]).filter { $0 * total % 100 == 0 }.randomElement()!, parte = total * q / 100
        return .calcula("parte", pide: "¿Qué porcentaje es?", Cuenta("\(parte) de \(total) =", q, " %"), porque: "La parte entre el total: \(parte) ÷ \(total) = \(decimal(Double(q) / 100)). Eso es el \(q) %.", clase: 6)
    }

    // MARK: Úsalo

    /// Las dos cantidades se multiplican o se dividen por lo mismo.
    private static func alParejo(_ tipo: String, de contexto: String, _ a: Int, _ p: Int, _ veces: Int, _ situacion: (Int, Int, Int) -> String, _ pregunta: (Int) -> String, _ unidad: String) -> Planteo {
        if Bool.random() {
            return .escribe(tipo, de: contexto, situacion(a, p, a * veces), pregunta(a * veces), Cuenta("", p * veces, " \(unidad)"),
                            porque: "De \(a) a \(a * veces) se multiplica por \(veces), y lo otro también: \(p) × \(veces) = \(p * veces).", clase: 1)
        }
        return .escribe(tipo, de: contexto, situacion(a * veces, p * veces, a), pregunta(a), Cuenta("", p, " \(unidad)"),
                        porque: "De \(a * veces) a \(a) se divide entre \(veces), y lo otro también: \(p * veces) ÷ \(veces) = \(p).", clase: 1)
    }

    private static func receta() -> Planteo {
        alParejo("receta", de: "comida", Int.random(in: 2...4), Int.random(in: 5...9), Int.random(in: 2...4), { a, p, _ in "Para \(a) personas, una receta lleva \(p) jitomates." }, { "¿Cuántos se necesitan para \($0) personas?" }, "jitomates")
    }

    private static func agua() -> Planteo {
        alParejo("agua", de: "casa", Int.random(in: 2...5), Int.random(in: 7...15), Int.random(in: 2...5), { a, p, _ in "Una llave abierta gasta \(p) litros de agua en \(a) minutos." }, { "¿Cuántos litros gasta en \($0) minutos?" }, "litros")
    }

    private static func copias() -> Planteo {
        alParejo("copias", de: "escuela", Int.random(in: 4...9), Int.random(in: 10...15), Int.random(in: 2...5), { a, p, _ in "En la papelería, \(a) copias cuestan \(p) pesos." }, { "¿Cuánto cuestan \($0) copias?" }, "pesos")
    }

    /// Primero cuánto vale uno.
    private static func porUno(_ tipo: String, de contexto: String, _ uno: Int, _ situacion: (Int, Int) -> String, _ pregunta: (Int) -> String, _ unidad: String) -> Planteo {
        let n = Int.random(in: 3...6), m = n + Int.random(in: 1...2)
        return .escribe(tipo, de: contexto, situacion(n, n * uno), pregunta(m), Cuenta("", m * uno, " \(unidad)"), porque: "Primero, lo de uno: \(n * uno) ÷ \(n) = \(uno). Luego \(m) × \(uno) = \(m * uno).", clase: 2)
    }

    private static func cuadernos() -> Planteo { porUno("cuadernos", de: "escuela", Int.random(in: 15...32), { "\($0) cuadernos iguales cuestan \($1) pesos." }, { "¿Cuánto cuestan \($0) cuadernos?" }, "pesos") }
    private static func trabajo() -> Planteo { porUno("trabajo", de: "dinero", Int.random(in: 4...9) * 10, { "Por \($0) horas de trabajo te pagan \($1) pesos." }, { "¿Cuánto te pagan por \($0) horas?" }, "pesos") }
    private static func gasolina() -> Planteo { porUno("gasolina", de: "viaje", Int.random(in: 11...16), { "Con \($0) litros de gasolina, un coche recorre \($1) kilómetros." }, { "¿Cuántos kilómetros recorre con \($0) litros?" }, "kilómetros") }

    private static func descuento(_ tipo: String, de contexto: String, _ precio: Int, _ situacion: (Int) -> String) -> Planteo {
        let q = [10, 20, 30, 40].randomElement()!, menos = precio * q / 100
        return .escribe(tipo, de: contexto, situacion(q), "¿Cuánto pagas?", Cuenta("", precio - menos, " pesos"), porque: "El \(q) % de \(precio) son \(menos), y eso te lo quitan: \(precio) − \(menos) = \(precio - menos).", clase: 7)
    }

    private static func tenis() -> Planteo { let p = Int.random(in: 6...12) * 100; return descuento("tenis", de: "deporte", p) { "Unos tenis cuestan \(p) pesos y tienen \($0) % de descuento." } }
    private static func boleto() -> Planteo { let p = Int.random(in: 12...40) * 10; return descuento("boleto", de: "viaje", p) { "Un boleto de autobús cuesta \(p) pesos. A los estudiantes les descuentan el \($0) %." } }
    private static func curso() -> Planteo { let p = Int.random(in: 3...9) * 100; return descuento("curso", de: "escuela", p) { "Un curso cuesta \(p) pesos. Si te inscribes hoy, te descuentan el \($0) %." } }

    private static func aumento(_ tipo: String, de contexto: String, _ antes: Int, _ situacion: (Int) -> String, _ pregunta: String, _ unidad: String) -> Planteo {
        let q = [10, 20, 30, 50].randomElement()!, mas = antes * q / 100
        return .escribe(tipo, de: contexto, situacion(q), pregunta, Cuenta("", antes + mas, " \(unidad)"), porque: "El \(q) % de \(antes) son \(mas), y eso se agrega: \(antes) + \(mas) = \(antes + mas).", clase: 8)
    }

    private static func pasaje() -> Planteo { let p = Int.random(in: 1...4) * 10; return aumento("pasaje", de: "viaje", p, { "Un pasaje costaba \(p) pesos y subió \($0) %." }, "¿Cuánto cuesta ahora?", "pesos") }
    private static func renta() -> Planteo { let p = Int.random(in: 20...45) * 100; return aumento("renta", de: "dinero", p, { "La renta de un local era de \(p) pesos y aumentó \($0) %." }, "¿De cuánto es ahora?", "pesos") }
    private static func alumnos() -> Planteo { let p = Int.random(in: 12...40) * 10; return aumento("alumnos", de: "escuela", p, { "Una escuela tenía \(p) alumnos. Este año tiene \($0) % más." }, "¿Cuántos alumnos tiene ahora?", "alumnos") }

    // MARK: Ayuda a Estela

    private static func sumoEnVez() -> Planteo {
        let a = Int.random(in: 2...4), veces = Int.random(in: 2...4), b = a * veces, p = Int.random(in: 12...30)
        return .corrige("sumo", "Si \(a) tacos son \(p) pesos, \(b) tacos son \(p + b - a).", error: "Sumó en vez de multiplicar", otras: ["Restó en vez de sumar", "Cobró un taco de más"],
                        arregla: "\(a) tacos son \(p) pesos", Cuenta("\(b) tacos:", p * veces, " pesos"), porque: "\(b) tacos son \(veces) veces \(a) tacos: \(veces) × \(p) = \(p * veces).", clase: 0)
    }

    private static func porcentajeFijo() -> Planteo {
        let q = [10, 20, 30].randomElement()!, total = [60, 80, 200, 300, 400].randomElement()!, bien = total * q / 100
        return .corrige("fijo", "Dije que el \(q) % de \(total) pesos son \(q) pesos.", error: "Creyó que \(q) % son \(q) pesos", otras: ["Calculó el \(q + 10) %", "Se le olvidó un cero"],
                        arregla: "el \(q) % de \(total)", Cuenta("\(q) % de \(total) =", bien), porque: "El \(q) % son \(q) de cada 100. El 10 % de \(total) son \(total / 10), así que el \(q) % son \(bien).", clase: 3, muestra: total / 10 <= 50 ? v(q / 10, total / 10, porciento: true) : nil)
    }

    private static func multiplicoMal() -> Planteo {
        let n = Int.random(in: 3...6), uno = Int.random(in: 4...9), t = n * uno
        return .corrige("uno", "\(n) lápices son \(t) pesos. Dije que uno cuesta \(t * n).", error: "Multiplicó en vez de dividir", otras: ["Dividió en vez de restar", "Contó un lápiz de más"],
                        arregla: "\(n) lápices son \(t) pesos", Cuenta("1 lápiz:", uno, " pesos"), porque: "Uno cuesta menos que todos: \(t) ÷ \(n) = \(uno).", clase: 2)
    }

    private static func puntoMal() -> Planteo {
        let q = Int.random(in: 2...9)
        return .corrige("punto mal", "Escribí el \(q) % con punto y me quedó 0.\(q).", error: "Le faltó un cero", otras: ["Le sobró un cero", "Era \(q).0"],
                        arregla: "el \(q) % con punto", Cuenta("\(q) % =", decimal: Double(q) / 100), porque: "\(q) ÷ 100 = 0.0\(q). El 0.\(q) es el \(q * 10) %.", clase: 5)
    }

    private static func parteComoPorcentaje() -> Planteo {
        let (parte, total, q) = [(12, 20, 60), (9, 30, 30), (14, 20, 70), (8, 40, 20), (15, 50, 30)].randomElement()!
        return .corrige("parte mal", "Acerté \(parte) de \(total). Dije que es el \(parte) %.", error: "Creyó que \(parte) aciertos son \(parte) %", otras: ["Dividió al revés", "Contó un acierto de más"],
                        arregla: "\(parte) de \(total)", Cuenta("\(parte) de \(total) =", q, " %"), porque: "La parte entre el total: \(parte) ÷ \(total) = \(decimal(Double(q) / 100)), que es el \(q) %.", clase: 6)
    }

    private static func pagoElDescuento() -> Planteo {
        let q = [10, 20, 30, 40].randomElement()!, p = Int.random(in: 2...9) * 100, menos = p * q / 100
        return .corrige("pago mal", "Con \(q) % de descuento en \(p) pesos, pagué \(menos).", error: "Pagó lo que le descontaban", otras: ["Sumó el descuento", "Calculó el \(q + 10) %"],
                        arregla: "lo que paga", Cuenta("Paga:", p - menos, " pesos"), porque: "\(menos) es lo que le quitan. Lo que paga es \(p) − \(menos) = \(p - menos).", clase: 7, muestra: p / 10 <= 50 ? v(10 - q / 10, p / 10, porciento: true) : nil)
    }

    private static func subeYBajaFalso() -> Planteo {
        let q = [10, 20, 50].randomElement()!, arriba = 100 + q, quita = arriba * q / 100
        return .razon("sube y baja", "Si algo sube \(q) % y luego baja \(q) %, queda en lo mismo.", cierto: false, motivo: "El segundo \(q) % es de más dinero.", otros: ["Sumar y restar \(q) es lo mismo.", "Los precios nunca bajan."],
                      porque: "De 100 sube a \(arriba). El \(q) % de \(arriba) son \(quita), y \(arriba) − \(quita) = \(arriba - quita).", clase: 8)
    }

    private static func masPorcentajeFalso() -> Planteo {
        let a = [20, 40, 60].randomElement()!
        return .razon("mas", "El 50 % de \(a) es más que el 20 % de 200.", cierto: false, motivo: "Depende de qué cantidad es.", otros: ["50 es más que 20.", "El 50 % siempre es más."],
                      porque: "El 50 % de \(a) es la mitad: \(a / 2). El 20 % de 200 son 40, que es más.", clase: 3, muestra: v(2, 20, porciento: true))
    }

    private static func todoCreceFalso() -> Planteo {
        let e = Int.random(in: 6...8), alto = Int.random(in: 115...125)
        return .razon("todo", "A los \(e) años medía \(alto) cm; a los \(e * 2) mediré \(alto * 2) cm.", cierto: false, motivo: "La estatura no crece así.", otros: ["\(e * 2) es el doble de \(e).", "Solo creces hasta los \(e) años."],
                      porque: "El doble de años no da el doble de estatura. \(alto * 2) cm es más alto que una puerta.", clase: 0)
    }

    private static func laMitadCierto() -> Planteo {
        let a = Int.random(in: 3...20) * 10
        return .razon("mitad", "El 50 % de \(a) es la mitad de \(a).", cierto: true, motivo: "50 es la mitad de 100.", otros: ["50 % siempre son 50.", "Todo porcentaje es la mitad."],
                      porque: "El 100 % es todo, así que el 50 % es la mitad: \(a) ÷ 2 = \(a / 2).", clase: 5)
    }

    private static func loQuePagasCierto() -> Planteo {
        let q = [10, 20, 30, 40].randomElement()!
        return .razon("lo que pagas", "Con \(q) % de descuento, pagas el \(100 - q) % del precio.", cierto: true, motivo: "Es lo que queda del 100 %.", otros: ["Siempre se paga más de la mitad.", "El descuento es lo que pagas."],
                      porque: "El precio completo es el 100 %. Si te quitan el \(q) %, 100 − \(q) = \(100 - q).", clase: 7)
    }

    private static func mitadDelDiezCierto() -> Planteo {
        let a = Int.random(in: 2...15) * 20
        return .razon("mitad del diez", "El 5 % de \(a) es la mitad del 10 % de \(a).", cierto: true, motivo: "5 es la mitad de 10.", otros: ["5 % siempre son 5.", "El 10 % de todo es 10."],
                      porque: "El 10 % de \(a) son \(a / 10), y su mitad es \(a / 10) ÷ 2 = \(a / 20). Ese es el 5 %.", clase: 4)
    }
}
