import Foundation

/// El examen de Números con signo. Cada pregunta trae números al azar y se contesta sin el elevador.
extension TemaSignos {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "los comparas, haces las cuatro operaciones y los usas en problemas de verdad.",
        lugares: [
            .init(.resuelve, [restaQueCruza]),
            .init(.resuelve, [restarUnNegativo]),
            .init(.resuelve, [negativoPorNegativo]),
            .init(.resuelve, [dividirConSigno, comprobarLaDivision]),
            .init(.usalo, [masFrio, masArriba, vaGanando]),
            .init(.usalo, [subeLaTemperatura, depositaEnSuCuenta, subeElBuzo]),
            .init(.usalo, [puntosPorErrores, congelador, bajaElSubmarino]),
            .init(.usalo, [submarino, diaFrio, puntosEnElJuego]),
            .init(.ayuda, [sumaMalSinDibujo, restaAlRevesSinDibujo, subeMalSinDibujo, signoMalSinDibujo]),
            .init(.ayuda, [mayorCierto, mayorFalso, restarNegativoCierto, restarBajaFalso, menosMasMenosFalso, porCierto]),
        ],
        seTurnan: [8, 9])

    /// El dibujo de `a + b`, si cabe en el edificio.
    private static func dibujo(_ a: Int, mas b: Int) -> Valores? {
        (-6...6).contains(a) && (-6...6).contains(a + b) && abs(b) <= 6 ? v(a, sumar, b) : nil
    }

    // MARK: Resuelve

    private static func restaQueCruza() -> Planteo {
        let a = Int.random(in: 1...9), b = a + Int.random(in: 2...9)
        return .calcula("cruza", Cuenta("\(a) − \(b) =", a - b), porque: "\(a) para llegar al cero y \(b - a) más abajo: \(a) − \(b) = \(num(a - b)).", clase: 4, muestra: dibujo(a, mas: -b) == nil ? nil : v(a, restar, b))
    }

    private static func restarUnNegativo() -> Planteo {
        let a = Int.random(in: 1...9), b = Int.random(in: 2...9)
        return .calcula("negativo", Cuenta("−\(a) − (−\(b)) =", b - a),
                        porque: "Restar un negativo es como sumar: −\(a) − (−\(b)) = −\(a) + \(b) = \(num(b - a)).", clase: 5, muestra: a <= 6 && b <= 6 ? v(-a, restar, -b) : nil)
    }

    private static func negativoPorNegativo() -> Planteo {
        let a = Int.random(in: 2...9), b = Int.random(in: 3...9)
        return .calcula("por", Cuenta("−\(a) × (−\(b)) =", a * b), porque: "Al multiplicar, signos iguales dan positivo: −\(a) × (−\(b)) = \(a * b).", clase: 7)
    }

    private static func dividirConSigno() -> Planteo {
        let a = Int.random(in: 2...9), b = Int.random(in: 3...9), total = a * b
        let (cuenta, sale) = [("−\(total) ÷ \(b)", -a), ("\(total) ÷ (−\(b))", -a), ("−\(total) ÷ (−\(b))", a)].randomElement()!
        return .calcula("entre", Cuenta("\(cuenta) =", sale),
                        porque: "Al dividir, los signos \(sale > 0 ? "iguales dan positivo" : "distintos dan negativo"): \(cuenta) = \(num(sale)).", clase: 8)
    }

    private static func comprobarLaDivision() -> Planteo {
        let a = Int.random(in: 2...9), b = (3...9).filter { $0 != a }.randomElement()!, total = a * b
        return .elige("comprobar", "", "¿Con cuál compruebas −\(total) ÷ \(b) = −\(a)?", ["−\(a) × \(b) = −\(total)", "\(a) × \(b) = \(total)", "−\(total) − \(b) = −\(total + b)"],
                      porque: "Multiplica lo que salió por el número que divide: −\(a) × \(b) = −\(total). Regresa al primero: está bien.", clase: 9)
    }

    // MARK: Úsalo

    /// Tres números distintos, con al menos dos negativos.
    private static func tres(positivo: Bool) -> [Int] {
        let negativos = Array(1...12).shuffled().prefix(3).map { -$0 }
        return positivo ? [negativos[0], negativos[1], Int.random(in: 1...5)] : negativos
    }

    private static func masFrio() -> Planteo {
        let lugares = ["Toluca", "Creel", "Zacatecas", "Pachuca"].shuffled(), t = tres(positivo: true).shuffled(), i = t.indices.min { t[$0] < t[$1] }!
        let otros = t.indices.filter { $0 != i }.map { "En \(lugares[$0])" }
        return .elige("frio", de: "temperatura", "Al amanecer había \(num(t[0])) °C en \(lugares[0]), \(num(t[1])) °C en \(lugares[1]) y \(num(t[2])) °C en \(lugares[2]).", "¿Dónde hizo más frío?",
                      ["En \(lugares[i])"] + otros, porque: "El número más bajo es \(num(t[i])): está más lejos del cero, hacia abajo.", clase: 1)
    }

    private static func masArriba() -> Planteo {
        let t = tres(positivo: false), mayor = t.max()!
        return .elige("buzos", de: "mar", "Tres buzos están a \(num(t[0])), \(num(t[1])) y \(num(t[2])) metros. La superficie es el 0.", "¿Cuál está más cerca de la superficie?",
                      ([mayor] + t.filter { $0 != mayor }).map { "El de \(num($0)) metros" }, porque: "\(num(mayor)) es el mayor de los tres: es el más cercano al cero.", clase: 1)
    }

    private static func vaGanando() -> Planteo {
        let nombres = ["Beto", "Lupe", "Memo", "Tere"].shuffled(), t = tres(positivo: false), i = t.indices.max { t[$0] < t[$1] }!
        return .elige("juego", de: "puntos", "En un juego, \(nombres[0]) va en \(num(t[0])) puntos, \(nombres[1]) en \(num(t[1])) y \(nombres[2]) en \(num(t[2])).", "¿Quién va ganando?",
                      [nombres[i]] + t.indices.filter { $0 != i }.map { nombres[$0] }, porque: "\(num(t[i])) es el mayor de los tres: es el más cercano al cero.", clase: 1)
    }

    /// Un número negativo al que se le suma algo.
    private static func subir(_ tipo: String, de contexto: String, _ a: Int, _ b: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", b - a, " \(unidad)"), porque: "Empieza en −\(a) y sube \(b): −\(a) + \(b) = \(num(b - a)).", clase: 2, muestra: dibujo(-a, mas: b))
    }

    private static func subeLaTemperatura() -> Planteo {
        let a = Int.random(in: 2...9), b = a + Int.random(in: 2...9)
        return subir("temperatura", de: "temperatura", a, b, "En la madrugada había −\(a) °C. Al mediodía ya había subido \(b) grados.", "¿Qué temperatura había al mediodía?", "°C")
    }

    private static func depositaEnSuCuenta() -> Planteo {
        let a = Int.random(in: 3...9) * 10, b = Int.random(in: 1...15) * 10 + 5
        return subir("cuenta", de: "dinero", a, b, "El saldo de una cuenta es de −\(a) pesos. Depositan \(b) pesos.", "¿Qué saldo queda?", "pesos")
    }

    private static func subeElBuzo() -> Planteo {
        let b = Int.random(in: 3...9), a = b + Int.random(in: 2...9)
        return subir("buzo", de: "mar", a, b, "Un buzo está a −\(a) metros. Sube \(b) metros y se detiene.", "¿A qué altura queda?", "metros")
    }

    /// Algo que baja lo mismo varias veces.
    private static func veces(_ tipo: String, de contexto: String, _ veces: Int, _ baja: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", -veces * baja, " \(unidad)"), porque: "Son \(veces) veces −\(baja): \(veces) × (−\(baja)) = −\(veces * baja).", clase: 6)
    }

    private static func puntosPorErrores() -> Planteo {
        let n = Int.random(in: 3...8), p = Int.random(in: 2...6)
        return veces("errores", de: "puntos", n, p, "En un concurso, cada error vale −\(p) puntos. Un equipo tuvo \(n) errores.", "¿Cuántos puntos llevan por sus errores?", "puntos")
    }

    private static func congelador() -> Planteo {
        let n = Int.random(in: 3...6), p = Int.random(in: 2...4)
        return veces("congelador", de: "temperatura", n, p, "Un congelador está a 0 °C y baja \(p) grados cada hora.", "¿A qué temperatura está en \(n) horas?", "°C")
    }

    private static func bajaElSubmarino() -> Planteo {
        let n = Int.random(in: 3...9), p = Int.random(in: 3...9)
        return veces("baja", de: "mar", n, p, "Un submarino sale de la superficie, que es el 0, y baja \(p) metros por minuto.", "¿A qué altura está en \(n) minutos?", "metros")
    }

    /// Dos cambios seguidos.
    private static func dosPasos(_ tipo: String, de contexto: String, _ a: Int, _ sube: Int, _ baja: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", sube - a - baja, " \(unidad)"), porque: "Un paso a la vez: −\(a) + \(sube) = \(num(sube - a)), y \(num(sube - a)) − \(baja) = \(num(sube - a - baja)).", clase: 10)
    }

    private static func submarino() -> Planteo {
        let sube = Int.random(in: 1...4) * 5, a = sube + Int.random(in: 2...6) * 5, baja = Int.random(in: 1...4) * 5
        return dosPasos("submarino", de: "mar", a, sube, baja, "Un submarino está a −\(a) metros. Sube \(sube) metros y luego baja \(baja).", "¿A qué altura queda?", "metros")
    }

    private static func diaFrio() -> Planteo {
        let a = Int.random(in: 1...6), sube = a + Int.random(in: 2...7), baja = Int.random(in: 3...12)
        return dosPasos("dia", de: "temperatura", a, sube, baja, "Amaneció a −\(a) °C. Subió \(sube) grados y en la noche bajó \(baja).", "¿Qué temperatura hubo en la noche?", "°C")
    }

    private static func puntosEnElJuego() -> Planteo {
        let a = Int.random(in: 3...12), sube = Int.random(in: 2...9), baja = Int.random(in: 2...9)
        return dosPasos("puntos", de: "puntos", a, sube, baja, "Vas en −\(a) puntos. Ganas \(sube) y después pierdes \(baja).", "¿Con cuántos puntos te quedas?", "puntos")
    }

    // MARK: Ayuda a Estela

    private static func corrige(_ tipo: String, _ cuenta: String, salio: Int, bien: Int, error: String, otras: [String], porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        .corrige(tipo, "Hice \(cuenta) y me salió \(num(salio)).", error: error, otras: otras, arregla: cuenta, Cuenta("\(cuenta) =", bien),
                 porque: "\(porque) \(cuenta) = \(num(bien)).", clase: clase, muestra: muestra)
    }

    private static func sumaMalSinDibujo() -> Planteo {
        let a = Int.random(in: 1...8), b = Int.random(in: 2...8)
        return corrige("suma", "−\(a) + (−\(b))", salio: a + b, bien: -a - b, error: "Creyó que menos y menos da más", otras: ["Restó en vez de sumar", "Contó un lugar de menos"],
                       porque: "Esa regla no sirve para sumar: ya estás bajo cero y bajas \(b) más.", clase: 3, muestra: dibujo(-a, mas: -b))
    }

    private static func restaAlRevesSinDibujo() -> Planteo {
        let a = Int.random(in: 1...6), b = a + Int.random(in: 2...5)
        return corrige("reves", "\(a) + (−\(b))", salio: b - a, bien: a - b, error: "Restó al revés: \(b) − \(a)", otras: ["Sumó \(a) y \(b)", "Contó un lugar de más"],
                       porque: "Sales del \(a) y bajas \(b).", clase: 3, muestra: dibujo(a, mas: -b))
    }

    private static func subeMalSinDibujo() -> Planteo {
        let a = Int.random(in: 1...8), b = Int.random(in: 2...8)
        return corrige("bajar", "−\(a) − (−\(b))", salio: -a - b, bien: b - a, error: "Bajó en vez de subir", otras: ["Se le olvidaron los signos", "Contó un lugar de más"],
                       porque: "Restar un negativo sube.", clase: 5, muestra: a <= 6 && b <= 6 ? v(-a, restar, -b) : nil)
    }

    private static func signoMalSinDibujo() -> Planteo {
        let a = Int.random(in: 2...9), b = Int.random(in: 3...9)
        return corrige("signo", "−\(a) × \(b)", salio: a * b, bien: -a * b, error: "Le puso el signo equivocado", otras: ["Sumó en vez de multiplicar", "Se equivocó en \(a) × \(b)"],
                       porque: "Al multiplicar, signos distintos dan negativo.", clase: 6)
    }

    private static func mayorCierto() -> Planteo {
        let a = Int.random(in: 1...4), b = a + Int.random(in: 2...7)
        return .razon("mayor", "−\(a) es mayor que −\(b).", cierto: true, motivo: "−\(a) está más arriba en la recta.", otros: ["\(a) es mayor que \(b).", "Todos los negativos valen lo mismo."],
                      porque: "En la recta, −\(a) queda más arriba que −\(b), más cerca del cero. Por eso es mayor.", clase: 1)
    }

    private static func mayorFalso() -> Planteo {
        let a = Int.random(in: 1...4), b = a + Int.random(in: 2...7)
        return .razon("menor", "−\(b) es mayor que −\(a), porque \(b) es mayor que \(a).", cierto: false, motivo: "−\(b) está más abajo en la recta.", otros: ["El signo no cambia cuál es mayor.", "Los dos son negativos: empatan."],
                      porque: "En la recta, −\(b) queda más abajo que −\(a), más lejos del cero. Por eso es menor.", clase: 1)
    }

    private static func restarNegativoCierto() -> Planteo {
        let a = Int.random(in: 3...6), b = Int.random(in: 1...(a - 1))
        return .razon("quitar", "−\(a) − (−\(b)) da lo mismo que −\(a) + \(b).", cierto: true, motivo: "Restar un negativo es como sumar.", otros: ["Las dos usan un \(a) y un \(b).", "Al restar siempre queda negativo."],
                      porque: "Es como quitarte una deuda de \(b): las dos dan \(num(b - a)).", clase: 5, muestra: v(-a, restar, -b))
    }

    private static func restarBajaFalso() -> Planteo {
        let a = Int.random(in: 1...3), b = Int.random(in: 2...5)
        return .razon("siempre", "Cuando restas, el resultado siempre es más chico.", cierto: false, motivo: "Si restas un negativo, sube.", otros: ["Restar es quitar, y siempre baja.", "Al restar siempre queda positivo."],
                      porque: "Por ejemplo, −\(a) − (−\(b)) = \(num(b - a)), que es mayor que −\(a).", clase: 5, muestra: v(-a, restar, -b))
    }

    private static func menosMasMenosFalso() -> Planteo {
        let a = Int.random(in: 1...3), b = Int.random(in: 1...3)
        return .razon("regla", "−\(a) + (−\(b)) da \(a + b), porque menos y menos da más.", cierto: false, motivo: "Esa regla no sirve para sumar.", otros: ["Dos negativos siempre dan positivo.", "Dos negativos se cancelan y dan 0."],
                      porque: "Es una suma: sales del −\(a) y bajas \(b). Llegas al \(num(-a - b)).", clase: 3, muestra: v(-a, sumar, -b))
    }

    private static func porCierto() -> Planteo {
        let a = Int.random(in: 2...9), b = Int.random(in: 2...9)
        return .razon("producto", "−\(a) × (−\(b)) da un número positivo.", cierto: true, motivo: "Tienen signos iguales.", otros: ["Toda multiplicación da positivo.", "Al multiplicar no importa el signo."],
                      porque: "Al multiplicar, signos iguales dan positivo: −\(a) × (−\(b)) = \(a * b).", clase: 7)
    }
}
