import Foundation

/// El examen de Operaciones y jerarquía.
extension TemaJerarquia {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "sabes qué va primero, qué pasa si empatan y cómo escribir la cuenta de un problema.",
        lugares: [
            .init(.resuelve, [repartoPrimero]),
            .init(.resuelve, [conParentesis]),
            .init(.resuelve, [empatanPorYEntre]),
            .init(.resuelve, [cuentaLarga]),
            .init(.usalo, [comida, viaje, puntos]),
            .init(.usalo, [papeleria, asientos, ahorros]),
            .init(.usalo, [camion, cuenta, biblioteca]),
            .init(.usalo, [cine, uniformes, excursion, boletos, autobuses, estampas]),
            .init(.ayuda, [sumoPrimero, olvidoElParentesis, restoPrimero, sumoAntesDeRestar, multiplicoAntesDeDividir, multiplicoAntesDelParentesis]),
            .init(.ayuda, [voltearRestaFalso, voltearPorCierto, voltearEntreFalso, voltearSumaCierto]),
        ],
        seTurnan: [9, 10])

    /// El dibujo de la cuenta, si cabe en el experimento.
    private static func dibujo(_ a: Int, _ b: Int, _ c: Int, _ forma: Int) -> Valores? {
        (1...4).contains(a) && (1...4).contains(b) && (1...6).contains(c) ? v(a, b, c, forma) : nil
    }

    // MARK: Resuelve

    private static func repartoPrimero() -> Planteo {
        let a = Int.random(in: 5...20), c = Int.random(in: 2...9), n = Int.random(in: 2...9)
        return .calcula("reparto", Cuenta("\(a) + \(n * c) ÷ \(c) =", a + n), porque: "Primero la división: \(n * c) ÷ \(c) = \(n). Luego \(a) + \(n) = \(a + n).", clase: 1)
    }

    private static func conParentesis() -> Planteo {
        let a = Int.random(in: 2...9), b = Int.random(in: 2...9), c = Int.random(in: 3...8)
        if Bool.random() {
            return .calcula("parentesis", Cuenta("(\(a) + \(b)) × \(c) =", (a + b) * c), porque: "Primero el paréntesis: \(a) + \(b) = \(a + b). Luego \(a + b) × \(c) = \((a + b) * c).", clase: 4, muestra: dibujo(a, b, c, juntas))
        }
        return .calcula("parentesis", Cuenta("\(c) × (\(a + b) − \(b)) =", c * a), porque: "Primero el paréntesis: \(a + b) − \(b) = \(a). Luego \(c) × \(a) = \(c * a).", clase: 4)
    }

    private static func empatanPorYEntre() -> Planteo {
        let b = Int.random(in: 2...6), c = Int.random(in: 2...6), k = Int.random(in: 2...6)
        return .calcula("empate", Cuenta("\(b * k) ÷ \(b) × \(c) =", k * c), porque: "Empatan, así que va de izquierda a derecha: \(b * k) ÷ \(b) = \(k), y \(k) × \(c) = \(k * c).", clase: 6)
    }

    private static func cuentaLarga() -> Planteo {
        let a = Int.random(in: 10...20), b = Int.random(in: 2...6), c = Int.random(in: 3...6), d = Int.random(in: 2...9)
        return .calcula("larga", Cuenta("\(a) + \(b) × \(c) − \(d) =", a + b * c - d),
                        porque: "Primero \(b) × \(c) = \(b * c). Luego, de izquierda a derecha: \(a) + \(b * c) = \(a + b * c), y \(a + b * c) − \(d) = \(a + b * c - d).", clase: 7)
    }

    // MARK: Úsalo

    /// Algo suelto y varios paquetes iguales.
    private static func sueltoYPaquetes(_ tipo: String, de contexto: String, _ a: Int, _ n: Int, _ p: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", a + n * p, " \(unidad)"), porque: "Es \(a) + \(n) × \(p). Primero \(n) × \(p) = \(n * p). Luego \(a) + \(n * p) = \(a + n * p).", clase: 2)
    }

    private static func comida() -> Planteo {
        let a = Int.random(in: 3...6) * 5, n = Int.random(in: 3...5), p = Int.random(in: 4...7) * 5
        return sueltoYPaquetes("comida", de: "comida", a, n, p, "Pides un agua de \(a) pesos y \(n) tortas de \(p) pesos cada una.", "¿Cuánto pagas en total?", "pesos")
    }

    private static func viaje() -> Planteo {
        let a = Int.random(in: 12...30), n = Int.random(in: 3...6), p = Int.random(in: 5...12)
        return sueltoYPaquetes("viaje", de: "viaje", a, n, p, "Un ciclista recorrió \(a) kilómetros el lunes. Después hizo \(n) días de \(p) kilómetros.", "¿Cuántos kilómetros lleva?", "kilómetros")
    }

    private static func puntos() -> Planteo {
        let a = Int.random(in: 10...25), n = Int.random(in: 3...8), p = Int.random(in: 3...6)
        return sueltoYPaquetes("puntos", de: "juego", a, n, p, "En un juego tienes \(a) puntos. Superas \(n) niveles y en cada uno ganas \(p).", "¿Cuántos puntos tienes ahora?", "puntos")
    }

    /// Dos compras o dos grupos distintos.
    private static func dosPaquetes(_ tipo: String, de contexto: String, _ a: Int, _ p: Int, _ b: Int, _ q: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", a * p + b * q, " \(unidad)"),
                 porque: "Es \(a) × \(p) + \(b) × \(q). Primero los dos productos: \(a * p) y \(b * q). Luego \(a * p) + \(b * q) = \(a * p + b * q).", clase: 3)
    }

    private static func papeleria() -> Planteo {
        let a = Int.random(in: 2...4), p = Int.random(in: 4...7) * 5, b = Int.random(in: 3...6), q = Int.random(in: 6...12)
        return dosPaquetes("papeleria", de: "escuela", a, p, b, q, "Compras \(a) cuadernos de \(p) pesos y \(b) plumas de \(q) pesos.", "¿Cuánto pagas en total?", "pesos")
    }

    private static func asientos() -> Planteo {
        let a = Int.random(in: 3...6), p = Int.random(in: 8...12), b = Int.random(in: 2...5), q = Int.random(in: 4...7)
        return dosPaquetes("asientos", de: "viaje", a, p, b, q, "Un teatro tiene \(a) filas de \(p) asientos y \(b) filas de \(q) asientos.", "¿Cuántos asientos tiene?", "asientos")
    }

    private static func ahorros() -> Planteo {
        let a = Int.random(in: 3...6), b = Int.random(in: 2...5)
        return dosPaquetes("ahorros", de: "dinero", a, 20, b, 50, "En tu alcancía hay \(a) billetes de 20 pesos y \(b) billetes de 50 pesos.", "¿Cuánto dinero hay?", "pesos")
    }

    /// Primero baja y luego sube: + y − empatan.
    private static func bajaYSube(_ tipo: String, de contexto: String, _ a: Int, _ b: Int, _ c: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", a - b + c, " \(unidad)"), porque: "Es \(a) − \(b) + \(c), de izquierda a derecha: \(a) − \(b) = \(a - b), y \(a - b) + \(c) = \(a - b + c).", clase: 5)
    }

    private static func camion() -> Planteo {
        let a = Int.random(in: 25...38), b = Int.random(in: 8...15), c = Int.random(in: 3...12)
        return bajaYSube("camion", de: "viaje", a, b, c, "En un camión van \(a) personas. En la parada bajan \(b) y suben \(c).", "¿Cuántas personas van ahora?", "personas")
    }

    private static func cuenta() -> Planteo {
        let a = Int.random(in: 20...40) * 10, b = Int.random(in: 5...15) * 10, c = Int.random(in: 2...12) * 10
        return bajaYSube("cuenta", de: "dinero", a, b, c, "Tienes \(a) pesos en tu cuenta. Gastas \(b) y luego te depositan \(c).", "¿Cuánto tienes ahora?", "pesos")
    }

    private static func biblioteca() -> Planteo {
        let a = Int.random(in: 60...90), b = Int.random(in: 15...30), c = Int.random(in: 5...14)
        return bajaYSube("biblioteca", de: "escuela", a, b, c, "En un librero hay \(a) libros. Prestan \(b) y después regresan \(c).", "¿Cuántos libros hay ahora?", "libros")
    }

    /// Cada persona gasta en dos cosas: se puede juntar antes de multiplicar.
    private static func cadaQuien(_ tipo: String, de contexto: String, _ n: Int, _ a: Int, _ b: Int, _ situacion: String, _ pregunta: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", n * (a + b), " pesos"), porque: "Cada quien gasta \(a) + \(b) = \(a + b). Son \(n): \(n) × \(a + b) = \(n * (a + b)). Da igual que \(n * a) + \(n * b).", clase: 10)
    }

    private static func cine() -> Planteo {
        let n = Int.random(in: 3...6), a = Int.random(in: 6...9) * 10, b = Int.random(in: 3...5) * 10
        return cadaQuien("cine", de: "comida", n, a, b, "Van \(n) amigos al cine. Cada uno paga \(a) pesos de entrada y \(b) de palomitas.", "¿Cuánto pagan entre todos?")
    }

    private static func uniformes() -> Planteo {
        let n = Int.random(in: 5...9), a = Int.random(in: 8...12) * 10, b = Int.random(in: 3...6) * 10
        return cadaQuien("uniformes", de: "juego", n, a, b, "Un equipo de \(n) jugadoras compra uniformes. La playera cuesta \(a) pesos y el short, \(b).", "¿Cuánto pagan por todos los uniformes?")
    }

    private static func excursion() -> Planteo {
        let n = Int.random(in: 4...8), a = Int.random(in: 4...7) * 10, b = Int.random(in: 2...3) * 10
        return cadaQuien("excursion", de: "escuela", n, a, b, "A la excursión van \(n) alumnos. Cada uno paga \(a) pesos de transporte y \(b) de entrada.", "¿Cuánto pagan entre todos?")
    }

    /// Una multiplicación grande que sale por partes.
    private static func porPartes(_ tipo: String, de contexto: String, _ unidad: String, _ texto: (Int, Int) -> (situacion: String, pregunta: String)) -> Planteo {
        let n = Int.random(in: 3...8), d = Int.random(in: 1...3) * 10, u = Int.random(in: 2...6), t = texto(n, d + u)
        return .escribe(tipo, de: contexto, t.situacion, t.pregunta, Cuenta("", n * (d + u), " \(unidad)"),
                        porque: "Es \(n) × \(d + u). Parte el \(d + u) en \(d) y \(u): \(n) × \(d) = \(n * d) y \(n) × \(u) = \(n * u). Juntos, \(n * (d + u)).", clase: 9)
    }

    private static func boletos() -> Planteo { porPartes("boletos", de: "dinero", "pesos") { ("Compras \($0) boletos de \($1) pesos cada uno.", "¿Cuánto pagas?") } }
    private static func autobuses() -> Planteo { porPartes("autobuses", de: "viaje", "alumnos") { ("Salen \($0) autobuses con \($1) alumnos cada uno.", "¿Cuántos alumnos van?") } }
    private static func estampas() -> Planteo { porPartes("estampas", de: "juego", "estampas") { ("Tu álbum tiene \($0) hojas y en cada una caben \($1) estampas.", "¿Cuántas estampas lleva el álbum?") } }

    // MARK: Ayuda a Estela

    private static func mal(_ tipo: String, _ cuenta: String, salio: Int, error: String, otras: [String], porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        .corrige(tipo, "Hice \(cuenta) y me salió \(num(salio)).", error: error, otras: otras, arregla: cuenta, Cuenta("\(cuenta) =", Expresion(cuenta).valor), porque: porque, clase: clase, muestra: muestra)
    }

    private static func sumoPrimero() -> Planteo {
        let a = Int.random(in: 1...9), b = Int.random(in: 2...6), c = Int.random(in: 3...7)
        return mal("sumo", "\(a) + \(b) × \(c)", salio: (a + b) * c, error: "Sumó antes de multiplicar", otras: ["Se le olvidó sumar", "Restó en vez de sumar"],
                   porque: "Primero \(b) × \(c) = \(b * c). Luego \(a) + \(b * c) = \(a + b * c).", clase: 2, muestra: dibujo(a, b, c, aparte))
    }

    private static func olvidoElParentesis() -> Planteo {
        let b = Int.random(in: 2...6), c = Int.random(in: 3...7), a = (1...9).filter { $0 + b * c != ($0 - b) * c }.randomElement()!
        return mal("sin parentesis", "(\(a) + \(b)) × \(c)", salio: a + b * c, error: "No hizo caso al paréntesis", otras: ["Se le olvidó sumar", "Restó en vez de sumar"],
                   porque: "Primero el paréntesis: \(a) + \(b) = \(a + b). Luego \(a + b) × \(c) = \((a + b) * c).", clase: 4, muestra: dibujo(a, b, c, juntas))
    }

    private static func restoPrimero() -> Planteo {
        let b = Int.random(in: 2...5), c = Int.random(in: 2...6)
        let a = (b * c + 2...b * c + 12).filter { ($0 - b) * c != $0 + b * c }.randomElement()!
        return mal("resto", "\(a) − \(b) × \(c)", salio: (a - b) * c, error: "Restó antes de multiplicar", otras: ["Sumó en vez de restar", "Se le olvidó restar"],
                   porque: "Primero \(b) × \(c) = \(b * c). Luego \(a) − \(b * c) = \(a - b * c).", clase: 2)
    }

    private static func sumoAntesDeRestar() -> Planteo {
        let b = Int.random(in: 3...8), c = Int.random(in: 2...8), a = b + c + Int.random(in: 1...12)
        return mal("empate suma", "\(a) − \(b) + \(c)", salio: a - b - c, error: "Sumó antes de restar", otras: ["Se le olvidó restar", "Multiplicó en vez de sumar"],
                   porque: "Empatan, así que va de izquierda a derecha: \(a) − \(b) = \(a - b), y \(a - b) + \(c) = \(a - b + c).", clase: 5)
    }

    private static func multiplicoAntesDeDividir() -> Planteo {
        let b = Int.random(in: 2...3), c = Int.random(in: 2...4), k = Int.random(in: 1...4), a = b * c * k
        return mal("empate por", "\(a) ÷ \(b) × \(c)", salio: k, error: "Multiplicó antes de dividir", otras: ["Se le olvidó dividir", "Sumó en vez de multiplicar"],
                   porque: "Empatan, así que va de izquierda a derecha: \(a) ÷ \(b) = \(a / b), y \(a / b) × \(c) = \(a / b * c).", clase: 6)
    }

    private static func multiplicoAntesDelParentesis() -> Planteo {
        let a = Int.random(in: 2...6), c = Int.random(in: 1...5), b = c + Int.random(in: 2...6)
        return mal("adentro", "\(a) × (\(b) − \(c))", salio: a * b - c, error: "Multiplicó antes del paréntesis", otras: ["Sumó en vez de restar", "Se le olvidó restar"],
                   porque: "Primero el paréntesis: \(b) − \(c) = \(b - c). Luego \(a) × \(b - c) = \(a * (b - c)).", clase: 4)
    }

    private static func voltearRestaFalso() -> Planteo {
        let a = Int.random(in: 5...12), b = Int.random(in: 1...4)
        return .razon("resta", "\(a) − \(b) y \(b) − \(a) dan lo mismo.", cierto: false, motivo: "En la resta, el orden importa.", otros: ["Son los mismos dos números.", "\(b) − \(a) no se puede hacer."],
                      porque: "\(a) − \(b) = \(a - b), pero \(b) − \(a) = \(num(b - a)). No es lo mismo tener \(a) y gastar \(b) que al revés.", clase: 8)
    }

    private static func voltearPorCierto() -> Planteo {
        let a = Int.random(in: 6...12), b = Int.random(in: 3...5)
        return .razon("por", "\(a) × \(b) y \(b) × \(a) dan lo mismo.", cierto: true, motivo: "Al multiplicar, el orden no importa.", otros: ["El orden nunca importa.", "Los dos números son mayores que 1."],
                      porque: "\(a) × \(b) = \(a * b) y \(b) × \(a) = \(b * a). Pasa al sumar y al multiplicar, pero no al restar ni al dividir.", clase: 8)
    }

    private static func voltearEntreFalso() -> Planteo {
        let b = [2, 4, 5].randomElement()!, k = Int.random(in: 2...4), a = b * k
        return .razon("entre", "\(a) ÷ \(b) y \(b) ÷ \(a) dan lo mismo.", cierto: false, motivo: "En la división, el orden importa.", otros: ["Da lo mismo: es repartir.", "\(b) ÷ \(a) no se puede hacer."],
                      porque: "\(a) ÷ \(b) = \(k), pero \(b) ÷ \(a) es menos de 1: repartes \(b) entre \(a).", clase: 8)
    }

    private static func voltearSumaCierto() -> Planteo {
        let a = Int.random(in: 2...8), b = Int.random(in: 3...9), c = 10 - a
        return .razon("suma", "\(a) + \(b) + \(c) se puede sumar como \(a) + \(c) + \(b).", cierto: true, motivo: "Al sumar, el orden no importa.", otros: ["El orden nunca importa.", "Siempre va primero el más grande."],
                      porque: "\(a) + \(c) = 10, y 10 + \(b) = \(10 + b). Cambiar el orden te puede dar una suma más fácil.", clase: 8)
    }
}
