import Foundation

extension Clave {
    static let partes = Clave("partes")
    static let llenas = Clave("llenas")
}

/// 1.º, tema 2. Experimento: una jarra de 1 litro que se parte en trozos iguales y se llena.
struct TemaFracciones: Tema {
    let id = "fracciones"
    let nombre = "Fracciones y decimales"
    let lema = "El mismo pedazo, escrito de dos formas."
    let controles = [
        Control(clave: .partes, nombre: "Partes iguales", rango: 1...10),
        Control(clave: .llenas, nombre: "Partes llenas", rango: 0...10),
    ]
    let libre = v(3, 4)

    /// v(3, 4) es 3/4
    static func v(_ llenas: Int, _ partes: Int) -> Valores { [.llenas: llenas, .partes: partes] }
    static func nivel(_ v: Valores) -> Double { Double(v[.llenas]!) / Double(v[.partes]!) }

    /// No se pueden llenar más partes de las que hay.
    func ajustar(_ v: Valores) -> Valores { Self.v(min(v[.llenas]!, v[.partes]!), v[.partes]!) }
    func rango(_ control: Control, _ v: Valores) -> ClosedRange<Int> { control.clave == .llenas ? 0...v[.partes]! : control.rango }

    func resultado(_ v: Valores) -> Double { Self.nivel(v) }
    func operacion(_ v: Valores, oculto: Bool) -> String { "\(v[.llenas]!)/\(v[.partes]!) = \(oculto ? "?" : decimal(Self.nivel(v)))" }
    func lectura(_ v: Valores) -> (nombre: String, valor: String) { ("La jarra marca", decimal(Self.nivel(v))) }

    let misiones: [Mision] = [
        Mision(tipo: .descubre, titulo: "¿Qué pedazo es mayor?", tarea: "Aquí hay 1/4. Cambia la jarra a 3 partes y mira el agua.",
               inicio: v(1, 4), fijos: [.llenas], porque: "Con menos partes, cada una es más grande: 1/3 llega a 0.333… y 1/4 solo a 0.25.",
               prediccion: .init(pregunta: "Partes una jarra en 3 y otra igual en 4. ¿Qué pedazo es mayor, 1/3 o 1/4?", opciones: ["1/3", "1/4", "Son iguales"], correcta: 0,
                                 idea: "Más partes, pedazos más chicos.", ejemplo: "1/3 > 1/4"),
               listo: { v, _ in v[.partes] == 3 }),
        Mision(tipo: .descubre, titulo: "La raya divide", tarea: "La jarra tiene 4 partes. Llena 3 y lee la regla.",
               inicio: v(0, 4), fijos: [.partes], porque: "3/4 es 3 dividido entre 4, y eso da 0.75. La fracción y el decimal marcan el mismo nivel.",
               prediccion: .init(pregunta: "¿Qué decimal marca la jarra con 3/4 de litro?", opciones: ["3.4", "0.34", "0.75"], correcta: 2,
                                 idea: "La raya de la fracción es una división.", ejemplo: "3/4 = 3 ÷ 4 = 0.75"),
               listo: { v, _ in v[.llenas] == 3 }),
        Mision(tipo: .descubre, titulo: "El que nunca termina", tarea: "Cambia 3/10 por 1/3 y compara el nivel.",
               inicio: v(3, 10), fijos: [], porque: "Al dividir 1 entre 3 siempre sobra 1, así que el 3 se repite sin fin. 1/3 es un poquito más que 0.3.",
               prediccion: .init(pregunta: "La jarra marca 0.3 exacto con 3/10. ¿Qué marcará con 1/3?", opciones: ["También 0.3 exacto", "0.333… sin terminar", "1.3"], correcta: 1,
                                 idea: "Hay decimales que nunca terminan.", ejemplo: "1/3 = 0.333…"),
               listo: { v, _ in v == Self.v(1, 3) }),
        Mision(tipo: .practica, titulo: "Con quintos", tarea: "Llena la jarra hasta 0.6 usando quintos.",
               inicio: v(0, 5), fijos: [.partes], porque: "0.2 + 0.2 + 0.2 = 0.6. Por eso 3/5 y 0.6 son lo mismo.",
               meta: 0.6, pista: "Cada quinto vale 1 ÷ 5 = 0.2. ¿Cuántos juntas?", repaso: 1),
        Mision(tipo: .practica, titulo: "Medio con décimos", tarea: "Llena 1/2 litro, pero con la jarra partida en décimos.",
               inicio: v(0, 10), fijos: [.partes], porque: "1/2 es 0.5, y eso son 5 décimos. 1/2 y 5/10 son iguales.",
               meta: 0.5, pista: "¿Cuánto es 1 ÷ 2 en decimal? Cada décimo vale 0.1.", repaso: 1),
        Mision(tipo: .practica, titulo: "Dos nombres", tarea: "Llega a 0.5 con dos fracciones distintas.",
               inicio: v(0, 2), fijos: [], porque: "Una misma cantidad tiene muchos nombres: 1/2, 2/4, 3/6, 4/8, 5/10.",
               meta: 0.5, pista: "Llena justo la mitad de las partes. ¿Se puede con 4 partes?",
               mitad: "¡Una lista! Ahora cambia el número de partes y vuelve a llegar a 0.5.", repaso: 0,
               listo: { _, intentos in Set(intentos.filter { igual(nivel($0), 0.5) }.map { $0[.partes]! }).count > 1 }),
        Mision(tipo: .reto, titulo: "La receta",
               tarea: "Una receta pide 3/4 de litro de leche y tu vaso mide 0.25 litros. Parte la jarra en vasos y llena los que necesitas.",
               inicio: v(0, 1), fijos: [], porque: "En 1 litro caben 4 vasos de 0.25. Con 3 vasos tienes 3/4.",
               meta: 0.75, pista: "¿Cuántos vasos de 0.25 caben en 1 litro? Esas son las partes.",
               mitad: "Hay 0.75 litros, pero cada parte debe medir un vaso de 0.25.", repaso: 1,
               listo: { v, _ in v == Self.v(3, 4) }),
    ]

    let examen = Examen(
        titulo: "La cocina descompuesta", roto: "La cocina se quedó sin medidas.", reparado: "Cocina reparada",
        acciones: ["Llena la jarra", "Encuentra el error", "Ayuda a Vale"],
        logro: "los comparas, pasas de una forma a la otra y sabes explicar por qué son lo mismo.",
        arma: armar,
        detecta: { otroDistinto([pegarNumeros, compararAlReves, dividirAlReves], de: $0) },
        explica: { otroDistinto([masCifras, masPartes, exacto], de: $0) })

    private static let nombres = [4: "cuartos", 5: "quintos", 6: "sextos", 8: "octavos", 9: "novenos", 10: "décimos"]

    private static func armar(_ aciertos: Int) -> Armado {
        let titulo: String, llenas: Int, partes: Int, porque: String
        if aciertos == 0 {
            partes = [4, 5, 10].randomElement()!
            llenas = partes == 4 ? [1, 3].randomElement()! : .random(in: 2..<partes)
            titulo = "Llena la jarra hasta \(decimal(Double(llenas) / Double(partes)))"
            porque = "Cada parte vale \(decimal(1 / Double(partes))), así que van \(plural(llenas, "parte"))."
        } else {
            let (a, b, p) = [(1, 2, 6), (1, 2, 8), (1, 2, 10), (3, 4, 8), (2, 3, 6), (2, 3, 9), (2, 5, 10), (4, 5, 10), (3, 5, 10)].randomElement()!
            partes = p
            llenas = a * p / b
            titulo = "Llena \(a)/\(b) de litro"
            porque = "\(a)/\(b) y \(llenas)/\(partes) marcan el mismo nivel."
        }
        return Armado(titulo: titulo, tarea: "La jarra está partida en \(nombres[partes]!).", meta: Double(llenas) / Double(partes),
                      inicio: v(0, partes), fijos: [.partes], solucion: v(llenas, partes), porque: porque, repaso: aciertos == 0 ? 1 : 0)
    }

    // MARK: Detecta

    private static func pegarNumeros() -> Pregunta {
        let b = [2, 4, 5].randomElement()!
        return .detecta("pegar", problema: "1/\(b) en decimal", salio: "1.\(b)",
                        pasos: ["Parto la jarra en \(b) partes iguales", "Lleno 1 parte", "Junto el 1 y el \(b): es 1.\(b)"],
                        error: 2, muestra: v(1, b),
                        porque: "La raya es una división: 1 ÷ \(b) = \(decimal(1 / Double(b))). Además, 1.\(b) no cabe en una jarra de 1 litro.", repaso: 1)
    }

    private static func compararAlReves() -> Pregunta {
        let a = Int.random(in: 2...4), b = a + Int.random(in: 2...5)
        return .detecta("comparar", problema: "¿1/\(a) o 1/\(b)?", salio: "que 1/\(b) es mayor",
                        pasos: ["1/\(b) tiene más partes que 1/\(a)", "Con más partes, cada una es más grande", "Entonces 1/\(b) es mayor"],
                        error: 1, muestra: v(1, a), porque: "Con más partes, cada una es más chica. Por eso 1/\(a) es mayor.", repaso: 0)
    }

    private static func dividirAlReves() -> Pregunta {
        let (a, b) = [(3, 5), (3, 4), (2, 5), (4, 5)].randomElement()!
        let mal = decimal(Double(b) / Double(a))
        return .detecta("reves", problema: "\(a)/\(b) en decimal", salio: mal,
                        pasos: ["\(a)/\(b) es dividir \(b) entre \(a)", "\(b) ÷ \(a) = \(mal)", "Entonces \(a)/\(b) es \(mal)"],
                        error: 0, muestra: v(a, b),
                        porque: "Es al revés: \(a) ÷ \(b) = \(decimal(Double(a) / Double(b))). El número de arriba se reparte entre el de abajo.", repaso: 1)
    }

    // MARK: Explica

    private static func masCifras() -> Pregunta {
        let casos: [(chico: String, grande: String, muestra: Valores)] = [("25", "5", v(1, 2)), ("25", "4", v(2, 5)), ("75", "8", v(4, 5)), ("125", "3", v(3, 10))]
        let (chico, grande, muestra) = casos.randomElement()!
        return .explica("cifras", dice: "0.\(chico) es mayor que 0.\(grande), porque \(chico) es mayor que \(grande).",
                        correcta: "No: primero comparas los décimos, y \(grande) es más que \(chico.first!).",
                        otras: ["Sí: el que tiene más cifras siempre es mayor.", "No: son iguales, porque los dos empiezan con cero."],
                        muestra: muestra, porque: "En la regla, 0.\(grande) queda más arriba que 0.\(chico). Tener más cifras no lo hace mayor.", repaso: 1)
    }

    private static func masPartes() -> Pregunta {
        let a = Int.random(in: 2...4), b = a + Int.random(in: 2...6)
        return .explica("partes", dice: "1/\(b) es mayor que 1/\(a), porque \(b) es mayor que \(a).",
                        correcta: "No: con más partes, cada pedazo sale más chico.",
                        otras: ["Sí: gana la fracción con el número de abajo más grande.", "No: son iguales, porque las dos tienen un 1 arriba."],
                        muestra: v(1, a), porque: "1/\(a) es \(decimal(1 / Double(a))) y 1/\(b) es \(decimal(1 / Double(b))): gana la que tiene menos partes.", repaso: 0)
    }

    private static func exacto() -> Pregunta {
        let casos: [(fraccion: String, decimal: String, muestra: Valores)] = [("1/3", "0.3", v(1, 3)), ("2/3", "0.6", v(2, 3)), ("1/9", "0.1", v(1, 9))]
        let caso = casos.randomElement()!
        return .explica("exacto", dice: "\(caso.fraccion) es exactamente \(caso.decimal).",
                        correcta: "No: al dividir siempre sobra algo, y el decimal nunca termina.",
                        otras: ["Sí: todas las fracciones dan un decimal con una sola cifra.", "No: \(caso.fraccion) no se puede escribir de ninguna forma con decimales."],
                        muestra: caso.muestra, porque: "\(caso.fraccion) = \(decimal(nivel(caso.muestra))) y sigue sin terminar. \(caso.decimal) se queda un poco corto.", repaso: 2)
    }
}
