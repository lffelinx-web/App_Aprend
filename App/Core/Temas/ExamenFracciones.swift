import Foundation

/// El examen de Fracciones y decimales. A cada clase le toca una pregunta; las dos de números mixtos se turnan.
extension TemaFracciones {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "las comparas, las haces más simples, las pasas a decimal y de regreso.",
        lugares: [
            .init(.resuelve, [masSimple]),
            .init(.resuelve, [conDiezOCien]),
            .init(.resuelve, [dividiendo]),
            .init(.resuelve, [sinFin]),
            .init(.usalo, [pizzas, listones, terrenos]),
            .init(.usalo, [carrera, libro, botellas]),
            .init(.usalo, [taza, vueltas, pintura, pasteles, pelicula, liston]),
            .init(.usalo, [salto, sandias, distancias]),
            .init(.ayuda, [decimoComoPartes, centesimoComoDecimo, soloCambioElPunto]),
            .init(.ayuda, [nadieEnMedioFalso, muchosEnMedioCierto, estaEnMedioCierto, sigueElOtroFalso]),
        ],
        // Qué es una impropia y qué es un mixto se usa en las preguntas de convertir.
        sinPregunta: [0, 3], seTurnan: [4, 5])

    /// Fracciones que ya no se pueden hacer más simples.
    private static let simples = [(1, 2), (1, 3), (2, 3), (1, 4), (3, 4), (1, 5), (2, 5), (3, 5), (4, 5), (5, 6), (3, 8)]

    // MARK: Resuelve

    private static func masSimple() -> Planteo {
        let (a, b) = simples.randomElement()!, k = Int.random(in: 2...6)
        return .calcula("simple", pide: "Hazla más simple", Cuenta("\(a * k)/\(b * k) =", a, "/\(b)"), porque: "Divide los dos entre \(k): \(a * k) ÷ \(k) = \(a) y \(b * k) ÷ \(k) = \(b). Queda \(a)/\(b).", clase: 6)
    }

    private static func conDiezOCien() -> Planteo {
        let (b, k) = [(5, 2), (20, 5), (25, 4), (50, 2)].randomElement()!, base = b == 5 ? 10 : 100
        let a = (1..<b).filter { !$0.isMultiple(of: 5) && !$0.isMultiple(of: 2) }.randomElement()!, valor = Double(a) / Double(b)
        return .calcula("diez", pide: "Escríbela con punto decimal", Cuenta("\(a)/\(b) =", decimal: valor), porque: "Multiplica los dos por \(k): queda \(a * k)/\(base), que se escribe \(decimal(valor)).", clase: 8, muestra: b == 5 ? v(a, b) : nil)
    }

    private static func dividiendo() -> Planteo {
        let a = [1, 3, 5, 7].randomElement()!, valor = Double(a) / 8
        return .calcula("dividir", pide: "Escríbela con punto decimal", Cuenta("\(a)/8 =", decimal: valor), porque: "La raya es una división: \(a) ÷ 8 = \(decimal(valor)).", clase: 9, muestra: v(a, 8))
    }

    private static func sinFin() -> Planteo {
        let (a, b, bien, corto, pegado) = [(1, 3, "0.333…", "0.3", "1.3"), (2, 3, "0.666…", "0.6", "2.3"), (1, 9, "0.111…", "0.1", "1.9"), (4, 9, "0.444…", "0.4", "4.9"), (1, 6, "0.1666…", "0.16", "1.6")].randomElement()!
        return .elige("sin fin", "", "¿Cuál es igual a \(a)/\(b)?", [bien, corto, pegado], porque: "En \(a) ÷ \(b) siempre sobra algo, así que el decimal no termina: \(bien) El \(corto) se queda corto.", clase: 10, muestra: v(a, b))
    }

    // MARK: Úsalo

    /// Tres personas y tres números: gana la que cumple `mejor`.
    private static func quien(_ tipo: String, de contexto: String, _ situacion: ([String]) -> String, _ pregunta: String, gana: Int, porque: String, clase: Int) -> Planteo {
        let n = ["Ana", "Beto", "Lupe", "Memo", "Tere", "Luis"].shuffled()
        return .elige(tipo, de: contexto, situacion(n), pregunta, [n[gana]] + (0..<3).filter { $0 != gana }.map { n[$0] }, porque: porque, clase: clase)
    }

    private static func partes(_ tipo: String, de contexto: String, _ situacion: (([String], [Int]) -> String), _ pregunta: String) -> Planteo {
        let p = Array(Set([4, 5, 6, 8, 10, 12]).shuffled().prefix(3)), gana = p.indices.min { p[$0] < p[$1] }!
        return quien(tipo, de: contexto, { situacion($0, p) }, pregunta, gana: gana, porque: "Son del mismo tamaño: con menos partes, cada pedazo sale más grande. Con \(p[gana]) partes, cada uno es 1/\(p[gana]).", clase: 1)
    }

    private static func pizzas() -> Planteo {
        partes("pizzas", de: "comida", { "Las pizzas son iguales. \($0[0]) parte la suya en \($1[0]), \($0[1]) en \($1[1]) y \($0[2]) en \($1[2])." }, "¿Quién tiene las rebanadas más grandes?")
    }

    private static func listones() -> Planteo {
        partes("listones", de: "taller", { "Los listones miden lo mismo. \($0[0]) corta el suyo en \($1[0]) partes, \($0[1]) en \($1[1]) y \($0[2]) en \($1[2])." }, "¿A quién le quedan pedazos más largos?")
    }

    private static func terrenos() -> Planteo {
        partes("terrenos", de: "terreno", { "Tres terrenos son iguales. \($0[0]) divide el suyo en \($1[0]) lotes, \($0[1]) en \($1[1]) y \($0[2]) en \($1[2])." }, "¿Quién tiene los lotes más grandes?")
    }

    private static func comparar(_ tipo: String, de contexto: String, _ situacion: (String, String, String, String) -> String, _ pregunta: String) -> Planteo {
        let (a, b, c, d) = [(2, 3, 3, 4), (3, 4, 4, 5), (3, 5, 2, 3), (2, 5, 1, 3), (3, 4, 5, 6), (5, 8, 2, 3), (1, 2, 3, 5), (4, 5, 5, 6)].randomElement()!
        let n = ["Luis", "Rosa", "Memo", "Tere"].shuffled(), al = Bool.random()
        let gana = a * d > c * b ? n[0] : n[1], pierde = a * d > c * b ? n[1] : n[0]
        let texto = al ? situacion(n[0], "\(a)/\(b)", n[1], "\(c)/\(d)") : situacion(n[1], "\(c)/\(d)", n[0], "\(a)/\(b)")
        return .elige(tipo, de: contexto, texto, pregunta, [gana, pierde, "Van iguales"],
                      porque: "Con \(b * d) partes iguales, \(a)/\(b) son \(a * d)/\(b * d) y \(c)/\(d) son \(c * b)/\(b * d).", clase: 2)
    }

    private static func carrera() -> Planteo { comparar("carrera", de: "carrera", { "En la misma carrera, \($0) lleva \($1) del camino y \($2) lleva \($3)." }, "¿Quién va adelante?") }
    private static func libro() -> Planteo { comparar("libro", de: "escuela", { "Leen el mismo libro. \($0) va en \($1) del libro y \($2) va en \($3)." }, "¿Quién ha leído más?") }
    private static func botellas() -> Planteo { comparar("botellas", de: "comida", { "Sus botellas son iguales. \($0) se tomó \($1) de la suya y \($2) se tomó \($3)." }, "¿Quién tomó más agua?") }

    /// Cuántas veces cabe un pedazo en un número mixto.
    private static func mixta(_ tipo: String, de contexto: String, partes: [Int], _ situacion: (String, String) -> String, _ pregunta: String, _ unidad: String) -> Planteo {
        let b = partes.randomElement()!, e = Int.random(in: 2...4), a = b == 2 ? 1 : [1, b - 1].randomElement()!, total = e * b + a
        return .escribe(tipo, de: contexto, situacion("\(e) \(a)/\(b)", "1/\(b)"), pregunta, Cuenta("", total, " \(unidad)"),
                        porque: "En cada entero caben \(b): \(e) × \(b) = \(e * b). Con \(a == 1 ? "el que falta" : "los \(a) que faltan"), \(e * b) + \(a) = \(total).", clase: 4)
    }

    private static func taza() -> Planteo { mixta("taza", de: "comida", partes: [2, 3, 4], { "Una receta lleva \($0) tazas de harina, pero solo tienes una medida de \($1) de taza." }, "¿Cuántas veces la llenas?", "veces") }
    private static func vueltas() -> Planteo { mixta("vueltas", de: "carrera", partes: [4, 5], { "Dar una vuelta al parque es correr \($1) de kilómetro. Tere quiere correr \($0) kilómetros." }, "¿Cuántas vueltas tiene que dar?", "vueltas") }
    private static func pintura() -> Planteo { mixta("pintura", de: "taller", partes: [2, 3, 4], { "Para una pared se usan \($0) litros de pintura. Cada bote trae \($1) de litro." }, "¿Cuántos botes se necesitan?", "botes") }

    /// Tres decimales con distintas cifras: el de más cifras nunca es el mayor.
    /// Cuántos enteros salen de una fracción impropia.
    private static func enteros(_ tipo: String, de contexto: String, partes: [Int], _ situacion: (String) -> String, _ pregunta: String, _ unidad: String) -> Planteo {
        let b = partes.randomElement()!, e = Int.random(in: 2...5), r = Int.random(in: 1..<b), a = e * b + r
        return .escribe(tipo, de: contexto, situacion("\(a)/\(b)"), pregunta, Cuenta("", e, " \(unidad)"), porque: "El \(b) cabe \(e) veces en \(a): \(e) × \(b) = \(e * b). \(r == 1 ? "Sobra" : "Sobran") \(r)/\(b), que no \(r == 1 ? "alcanza" : "alcanzan") para otro.", clase: 5)
    }

    private static func pasteles() -> Planteo { enteros("pasteles", de: "comida", partes: [6, 8], { "En la fiesta sobraron \($0) de pastel." }, "¿Cuántos pasteles completos son?", "pasteles") }
    private static func pelicula() -> Planteo { enteros("pelicula", de: "tiempo", partes: [4], { "Un viaje en camión dura \($0) de hora." }, "¿Cuántas horas completas son?", "horas") }
    private static func liston() -> Planteo { enteros("liston", de: "taller", partes: [3, 4, 5], { "Compraste \($0) de metro de listón." }, "¿Cuántos metros completos son?", "metros") }

    private static func decimales(_ tipo: String, de contexto: String, entero: Int, _ situacion: (([String], [String]) -> String), _ pregunta: String) -> Planteo {
        let d = Int.random(in: 4...8), menor = Int.random(in: 2..<d), t = ["\(entero).\(d)", "\(entero).\(menor)\(Int.random(in: 1...9))", "\(entero).0\(Int.random(in: d...9))"], orden = [0, 1, 2].shuffled(), textos = orden.map { t[$0] }
        return quien(tipo, de: contexto, { situacion($0, textos) }, pregunta, gana: orden.firstIndex(of: 0)!, porque: "Primero se comparan los décimos: \(d), \(menor) y 0. Por eso \(t[0]) es el mayor, aunque tenga menos cifras.", clase: 7)
    }

    private static func salto() -> Planteo { decimales("salto", de: "deporte", entero: Int.random(in: 2...4), { "En salto de longitud, \($0[0]) saltó \($1[0]) metros, \($0[1]) saltó \($1[1]) y \($0[2]) saltó \($1[2])." }, "¿Quién saltó más lejos?") }
    private static func sandias() -> Planteo { decimales("sandias", de: "tienda", entero: Int.random(in: 2...5), { "\($0[0]) compró \($1[0]) kilos de fruta, \($0[1]) compró \($1[1]) y \($0[2]) compró \($1[2])." }, "¿Quién compró más fruta?") }
    private static func distancias() -> Planteo { decimales("distancias", de: "carrera", entero: Int.random(in: 1...5), { "\($0[0]) caminó \($1[0]) kilómetros, \($0[1]) caminó \($1[1]) y \($0[2]) caminó \($1[2])." }, "¿Quién caminó más?") }

    // MARK: Ayuda a Estela

    private static func decimoComoPartes() -> Planteo {
        let d = [3, 4, 6, 7, 9].randomElement()!
        return .corrige("decimos", "Pasé 0.\(d) a fracción y me salió 1/\(d).", error: "Usó el \(d) como número de partes", otras: ["Dividió al revés", "Le faltó un cero al decimal"],
                        arregla: "0.\(d)", Cuenta("0.\(d) =", d, "/10"), porque: "El \(d) está en los décimos: son \(d) de 10 partes, \(d)/10.", clase: 11, muestra: v(d, 10))
    }

    private static func centesimoComoDecimo() -> Planteo {
        let d = [3, 7, 9].randomElement()!
        return .corrige("centesimos", "Pasé 0.0\(d) a fracción y me salió \(d)/10.", error: "Leyó centésimos como décimos", otras: ["Usó el \(d) como número de partes", "Dividió al revés"],
                        arregla: "0.0\(d)", Cuenta("0.0\(d) =", d, "/100"), porque: "El \(d) está en el segundo lugar después del punto. Son \(d) centésimos: \(d)/100.", clase: 11)
    }

    private static func soloCambioElPunto() -> Planteo {
        let (n, a, b) = [(25, 1, 4), (75, 3, 4), (35, 7, 20), (45, 9, 20)].randomElement()!, k = 100 / b
        return .corrige("mitad", "Pasé 0.\(n) a fracción. Es \(n)/100, o sea \(a)/100.", error: "Solo dividió el de arriba", otras: ["Leyó centésimos como décimos", "Dividió al revés"],
                        arregla: "\(n)/100", Cuenta("\(n)/100 =", a, "/\(b)"), porque: "Los dos se dividen entre \(k): \(n) ÷ \(k) = \(a) y 100 ÷ \(k) = \(b). Queda \(a)/\(b).", clase: 11)
    }

    private static func nadieEnMedioFalso() -> Planteo {
        let d = Int.random(in: 1...8)
        return .razon("nadie", "Entre 0.\(d) y 0.\(d + 1) no hay ningún número.", cierto: false, motivo: "0.\(d)5 está en medio.", otros: ["Después del \(d) sigue el \(d + 1).", "Solo hay números enteros en medio."],
                      porque: "0.\(d) es 0.\(d)0 y 0.\(d + 1) es 0.\(d + 1)0. En medio caben 0.\(d)1, 0.\(d)2, 0.\(d)3 y muchos más.", clase: 12)
    }

    private static func muchosEnMedioCierto() -> Planteo {
        let d = Int.random(in: 1...8)
        return .razon("muchos", "Entre 0.\(d) y 0.\(d + 1) hay más de 100 números.", cierto: true, motivo: "Siempre cabe otro en medio.", otros: ["Los decimales llegan hasta el 100.", "0.\(d + 1) es mucho más grande que 0.\(d)."],
                      porque: "Entre 0.\(d) y 0.\(d + 1) está 0.\(d)5. Entre 0.\(d) y 0.\(d)5 está 0.\(d)2, y puedes seguir sin terminar.", clase: 12)
    }

    private static func estaEnMedioCierto() -> Planteo {
        let d = Int.random(in: 1...8), c = Int.random(in: 1...9)
        return .razon("esta", "0.\(d)\(c) está entre 0.\(d) y 0.\(d + 1).", cierto: true, motivo: "0.\(d) es lo mismo que 0.\(d)0.", otros: ["Tiene más cifras que los otros dos.", "\(d)\(c) es mayor que \(d + 1)."],
                      porque: "Con dos cifras se ve mejor: 0.\(d)0, 0.\(d)\(c) y 0.\(d + 1)0 van de menor a mayor.", clase: 12)
    }

    private static func sigueElOtroFalso() -> Planteo {
        let d = Int.random(in: 1...8)
        return .razon("sigue", "El número que sigue de 0.\(d) es 0.\(d)1.", cierto: false, motivo: "0.\(d)05 está antes que 0.\(d)1.", otros: ["El que sigue es 0.\(d + 1).", "Después de 0.\(d) no hay más números."],
                      porque: "Entre 0.\(d) y 0.\(d)1 cabe 0.\(d)05, y luego 0.\(d)01. Ningún decimal tiene uno que le siga.", clase: 12)
    }
}
