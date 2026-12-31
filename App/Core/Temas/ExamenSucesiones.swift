import Foundation

/// El examen de Sucesiones.
extension TemaSucesiones {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "encuentras la regla de una lista y con ella llegas a cualquier lugar.",
        lugares: [
            .init(.resuelve, [listaQueSube]),
            .init(.resuelve, [reglaQueResta]),
            .init(.resuelve, [listaQueBaja]),
            .init(.resuelve, [reglaConLetra]),
            .init(.usalo, [ahorro, planta, inscripcion]),
            .init(.usalo, [triangulos, cercas, casas]),
            .init(.usalo, [taxi, gimnasio, album]),
            .init(.usalo, [paginas, butacas, entrenamiento]),
            .init(.ayuda, [porElPrimeroMal, olvidoSumarMal, dioElLugarMal, sumoAlBajarMal]),
            .init(.ayuda, [dobleLugarFalso, noEstaCierto, cualquierLugarCierto, porElPrimeroFalso, primeroDeLaReglaCierto, bajoCeroFalso]),
        ],
        // El truco del lugar 0 se usa en todas las que piden la regla.
        sinPregunta: [0, 3])

    /// Una lista que sube, con su cuenta para llegar a un lugar lejano.
    private static func lista(por: Int, mas: Int) -> String { (1...4).map { "\(por * $0 + mas)" }.joined(separator: ", ") + "…" }
    private static func tres(por: Int, mas: Int) -> String { (1...3).map { "\(por * $0 + mas)" }.joined(separator: ", ") }

    // MARK: Resuelve

    private static func listaQueSube() -> Planteo {
        let k = Int.random(in: 3...8), b = (1...9).filter { $0 != k }.randomElement()!, n = [10, 12, 15, 20].randomElement()!
        return .escribe("sube", lista(por: k, mas: b), "¿Qué número va en el lugar \(n)?", Cuenta("", k * n + b),
                        porque: "Va de \(k) en \(k), y antes del \(k + b) iría un \(b). En el lugar \(n): \(n) × \(k) + \(b) = \(k * n + b).", clase: 4)
    }

    private static func reglaQueResta() -> Planteo {
        let k = Int.random(in: 4...8), b = Int.random(in: 1...(k - 1)), n = [10, 12, 20].randomElement()!
        return .escribe("resta", lista(por: k, mas: -b), "¿Qué número va en el lugar \(n)?", Cuenta("", k * n - b),
                        porque: "Va de \(k) en \(k), y antes del \(k - b) iría un −\(b). En el lugar \(n): \(n) × \(k) − \(b) = \(k * n - b).", clase: 6)
    }

    private static func listaQueBaja() -> Planteo {
        let d = Int.random(in: 3...7), antes = d * 5 + Int.random(in: 1...12)
        return .escribe("baja", (1...4).map { "\(antes - d * $0)" }.joined(separator: ", ") + "…", "¿Qué número va en el lugar 10?", Cuenta("", antes - 10 * d),
                        porque: "Baja de \(d) en \(d), y antes del \(antes - d) iría un \(antes). En el lugar 10: \(antes) − \(d) × 10 = \(num(antes - 10 * d)).", clase: 7)
    }

    private static func reglaConLetra() -> Planteo {
        let k = Int.random(in: 3...9), b = Int.random(in: 1...9), n = Int.random(in: 11...20), resta = Bool.random(), sale = resta ? k * n - b : k * n + b
        return .escribe("letra", "La regla de una lista es \(k)n \(resta ? "−" : "+") \(b).", "¿Qué número va en el lugar \(n)?", Cuenta("", sale),
                        porque: "La n es el lugar: \(k) × \(n) \(resta ? "−" : "+") \(b) = \(sale).", clase: 8)
    }

    // MARK: Úsalo

    /// Algo que ya había y algo que se agrega cada vez.
    private static func creciendo(_ tipo: String, de contexto: String, _ b: Int, _ k: Int, _ n: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", b + k * n, " \(unidad)"), porque: "Lo que aumenta se multiplica: \(n) × \(k) = \(n * k). Lo que ya había se suma: \(n * k) + \(b) = \(b + k * n).", clase: 2)
    }

    private static func ahorro() -> Planteo {
        let b = Int.random(in: 3...12) * 10, k = Int.random(in: 3...8) * 5, n = Int.random(in: 8...15)
        return creciendo("ahorro", de: "dinero", b, k, n, "Tienes \(b) pesos ahorrados y cada semana guardas \(k) más.", "¿Cuánto tendrás en \(n) semanas?", "pesos")
    }

    private static func planta() -> Planteo {
        let b = Int.random(in: 6...20), k = Int.random(in: 2...5), n = Int.random(in: 8...15)
        return creciendo("planta", de: "plantas", b, k, n, "Una planta mide \(b) centímetros y crece \(k) cada semana.", "¿Cuánto medirá en \(n) semanas?", "centímetros")
    }

    private static func inscripcion() -> Planteo {
        let b = Int.random(in: 10...30) * 10, k = Int.random(in: 8...20) * 10, n = Int.random(in: 6...12)
        return creciendo("inscripcion", de: "deporte", b, k, n, "Un club de natación cobra \(b) pesos de inscripción y \(k) cada mes.", "¿Cuánto pagas en total en \(n) meses?", "pesos")
    }

    /// Figuras pegadas que comparten una parte.
    private static func figura(_ tipo: String, _ k: Int, _ situacion: String, _ pregunta: (Int) -> String, _ unidad: String) -> Planteo {
        let n = Int.random(in: 8...20)
        return .escribe(tipo, de: tipo, situacion, pregunta(n), Cuenta("", k * n + 1, " \(unidad)"), porque: "Cada uno nuevo agrega \(k), y el primero usa uno más: \(n) × \(k) + 1 = \(k * n + 1).", clase: 5)
    }

    private static func triangulos() -> Planteo { figura("triangulos", 2, "Se arman triángulos pegados en fila. Uno usa 3 palillos, dos usan 5 y tres usan 7.", { "¿Cuántos palillos usan \($0) triángulos?" }, "palillos") }
    private static func cercas() -> Planteo { figura("cercas", 4, "Para una cerca de 1 tramo se usan 5 maderas; para 2 tramos, 9, y para 3 tramos, 13.", { "¿Cuántas maderas lleva una de \($0) tramos?" }, "maderas") }
    private static func casas() -> Planteo { figura("casas", 3, "Unas casas en fila comparten pared. Una tiene 4 paredes, dos tienen 7 y tres tienen 10.", { "¿Cuántas paredes tienen \($0) casas?" }, "paredes") }

    /// Se sabe a cuánto llegó y se busca el lugar.
    private static func deRegreso(_ tipo: String, de contexto: String, _ b: Int, _ k: Int, _ n: Int, _ situacion: String, _ pregunta: String, _ unidad: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", n, " \(unidad)"), porque: "De regreso: primero quita lo fijo, \(b + k * n) − \(b) = \(k * n). Luego reparte: \(k * n) ÷ \(k) = \(n).", clase: 9)
    }

    private static func taxi() -> Planteo {
        let b = Int.random(in: 8...20), k = Int.random(in: 5...9), n = Int.random(in: 4...12)
        return deRegreso("taxi", de: "viaje", b, k, n, "Un taxi cobra \(b) pesos al subir y \(k) por cada kilómetro. Pagaste \(b + k * n) pesos.", "¿Cuántos kilómetros recorriste?", "kilómetros")
    }

    private static func gimnasio() -> Planteo {
        let b = Int.random(in: 10...20) * 10, k = Int.random(in: 15...30) * 10, n = Int.random(in: 3...9)
        return deRegreso("gimnasio", de: "deporte", b, k, n, "Un gimnasio cobra \(b) pesos de inscripción y \(k) cada mes. Rosa lleva pagados \(b + k * n) pesos.", "¿Cuántos meses ha ido?", "meses")
    }

    private static func album() -> Planteo {
        let b = Int.random(in: 10...25), k = Int.random(in: 5...9), n = Int.random(in: 4...12)
        return deRegreso("album", de: "juego", b, k, n, "Memo empezó su álbum con \(b) estampas y pega \(k) cada semana. Ya tiene \(b + k * n).", "¿Cuántas semanas han pasado?", "semanas")
    }

    /// Los tres primeros lugares de una tabla.
    private static func tabla(_ tipo: String, de contexto: String, _ k: Int, _ b: Int, _ situacion: (Int, Int, Int) -> String, _ pregunta: (Int) -> String, _ unidad: String) -> Planteo {
        let n = Int.random(in: 6...8), t = 3 * k + b
        return .escribe(tipo, de: contexto, situacion(k + b, 2 * k + b, t), pregunta(n), Cuenta("", k * n + b, unidad.isEmpty ? "" : " \(unidad)"),
                        porque: "Aumenta \(k) cada vez. Del 3 al \(n) faltan \(n - 3) aumentos: \(t) + \(n - 3) × \(k) = \(k * n + b).", clase: 1)
    }

    private static func paginas() -> Planteo {
        tabla("paginas", de: "escuela", Int.random(in: 4...9), Int.random(in: 2...12), { "Lees un libro. El día 1 vas en la página \($0); el día 2, en la \($1), y el día 3, en la \($2)." }, { "Si sigues igual, ¿en cuál vas el día \($0)?" }, "")
    }

    private static func butacas() -> Planteo {
        tabla("butacas", de: "teatro", Int.random(in: 2...4), Int.random(in: 6...12), { "En un teatro, la fila 1 tiene \($0) asientos; la fila 2, \($1), y la fila 3, \($2)." }, { "¿Cuántos asientos tiene la fila \($0)?" }, "asientos")
    }

    private static func entrenamiento() -> Planteo {
        tabla("entrenamiento", de: "deporte", Int.random(in: 3...6), Int.random(in: 5...15), { "Tere hace abdominales: el día 1 hace \($0); el día 2, \($1), y el día 3, \($2)." }, { "Si sigue igual, ¿cuántos hace el día \($0)?" }, "abdominales")
    }

    // MARK: Ayuda a Estela

    private static func mal(_ tipo: String, _ n: Int, _ lista: String, salio: Int, bien: Int, error: String, otras: [String], porque: String, clase: Int) -> Planteo {
        .corrige(tipo, "En \(lista)… el lugar \(n) me salió \(num(salio)).", error: error, otras: otras, arregla: "\(lista)…", Cuenta("Lugar \(n):", bien), porque: porque, clase: clase)
    }

    private static func dos() -> (Int, Int) {
        let k = Int.random(in: 3...7)
        return (k, (1...6).filter { $0 != k }.randomElement()!)
    }

    private static func porElPrimeroMal() -> Planteo {
        let (k, b) = dos()
        return mal("primero", 10, tres(por: k, mas: b), salio: (k + b) * 10, bien: k * 10 + b, error: "Multiplicó por el primer número", otras: ["Se le olvidó sumar al final", "Se saltó un lugar"],
                   porque: "Se multiplica por lo que aumenta, que es \(k): 10 × \(k) + \(b) = \(k * 10 + b).", clase: 2)
    }

    private static func olvidoSumarMal() -> Planteo {
        let (k, b) = dos()
        return mal("olvido", 10, tres(por: k, mas: b), salio: k * 10, bien: k * 10 + b, error: "Se le olvidó sumar al final", otras: ["Multiplicó por el primer número", "Dio el lugar, no el número"],
                   porque: "Antes del \(k + b) iría un \(b), y falta sumarlo: 10 × \(k) + \(b) = \(k * 10 + b).", clase: 4)
    }

    private static func dioElLugarMal() -> Planteo {
        let (k, b) = dos(), n = Int.random(in: 5...7)
        return mal("lugar", n, tres(por: k, mas: b), salio: n, bien: k * n + b, error: "Dio el lugar, no el número", otras: ["Se le olvidó sumar al final", "Multiplicó por el primer número"],
                   porque: "\(n) es el lugar. El número que va ahí es \(n) × \(k) + \(b) = \(k * n + b).", clase: 1)
    }

    private static func sumoAlBajarMal() -> Planteo {
        let d = Int.random(in: 2...5), antes = d * 6 + Int.random(in: 1...9), bien = antes - 6 * d
        return mal("bajar", 6, (1...3).map { "\(antes - d * $0)" }.joined(separator: ", "), salio: antes + 6 * d, bien: bien, error: "Sumó, pero la lista baja", otras: ["Dio el lugar, no el número", "Multiplicó por el primer número"],
                   porque: "Baja de \(d) en \(d), y antes del \(antes - d) iría un \(antes): \(antes) − \(d) × 6 = \(bien).", clase: 7)
    }

    private static func dobleLugarFalso() -> Planteo {
        let (k, b) = dos()
        return .razon("doble", "En \(tres(por: k, mas: b))… el lugar 10 es el doble del lugar 5.", cierto: false, motivo: "El \(b) que se suma no se duplica.", otros: ["10 es el doble de 5.", "El lugar 10 solo aumenta \(k)."],
                      porque: "El lugar 5 es 5 × \(k) + \(b) = \(5 * k + b). El lugar 10 es 10 × \(k) + \(b) = \(10 * k + b), y no \(10 * k + 2 * b).", clase: 4)
    }

    private static func noEstaCierto() -> Planteo {
        let k = [3, 6, 7, 9].randomElement()!, n = k * Int.random(in: 11...15) + Int.random(in: 1..<k)
        return .razon("no esta", "El \(n) no está en \(k), \(2 * k), \(3 * k), \(4 * k)…", cierto: true, motivo: "\(n) entre \(k) no da exacto.", otros: ["\(n) es demasiado grande.", "La lista termina en \(4 * k)."],
                      porque: "La lista son los múltiplos de \(k). \(n / k) × \(k) = \(n / k * k) y \(n / k + 1) × \(k) = \((n / k + 1) * k): se salta el \(n).", clase: 9)
    }

    private static func cualquierLugarCierto() -> Planteo {
        let (k, b) = dos()
        return .razon("cualquiera", "Con \(k)n + \(b) puedo saber qué va en el lugar 500.", cierto: true, motivo: "La n puede ser cualquier lugar.", otros: ["La n siempre vale 500.", "Hay que escribir los 500 números."],
                      porque: "Pones 500 en lugar de la n: \(k) × 500 + \(b) = \(k * 500 + b). No hace falta escribir toda la lista.", clase: 8)
    }

    private static func porElPrimeroFalso() -> Planteo {
        .razon("empieza", "La regla de 4, 6, 8, 10… es 4n, porque empieza en 4.", cierto: false, motivo: "Se multiplica por lo que aumenta.", otros: ["Se multiplica por el primero.", "Esa lista no tiene regla."],
               porque: "Con 4n, en el lugar 2 habría un 8, pero hay un 6. Aumenta 2, así que la regla es 2n + 2.", clase: 2, muestra: v(4))
    }

    private static func primeroDeLaReglaCierto() -> Planteo {
        let k = Int.random(in: 3...8), b = Int.random(in: 1..<k)
        return .razon("primer numero", "La lista de \(k)n − \(b) empieza en \(k - b).", cierto: true, motivo: "En el lugar 1, la n vale 1.", otros: ["Se restan los dos números siempre.", "Las listas empiezan en el menor."],
                      porque: "El primer lugar es n = 1: \(k) × 1 − \(b) = \(k - b).", clase: 6)
    }

    private static func bajoCeroFalso() -> Planteo {
        let d = Int.random(in: 2...4), a = d * 4
        return .razon("bajo cero", "La lista \(a), \(a - d), \(a - 2 * d)… se acaba al llegar al cero.", cierto: false, motivo: "Puede seguir con negativos.", otros: ["Después del cero ya no hay nada.", "Nunca llega al cero."],
                      porque: "Después del 0 se sigue restando \(d): −\(d), −\(2 * d), −\(3 * d)… La regla sirve igual.", clase: 7)
    }
}
