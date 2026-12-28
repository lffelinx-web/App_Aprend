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

    let clases: [Leccion] = [.queEsUnaFraccion, .cualEsMasGrande, .deFraccionADecimal, .deDecimalAFraccion]
    let misionesDeCadaClase: [Set<Int>] = [[0], [4, 5], [1, 2, 3], [6]]
    let claseDeCadaRepaso = [1, 2, 2]

    let examen = Examen(
        titulo: "La cocina descompuesta", roto: "La cocina se quedó sin medidas.", reparado: "Cocina reparada",
        acciones: ["Llena la jarra", "Encuentra el error", "Ayuda a Vale"],
        logro: "los comparas, pasas de una forma a la otra y sabes explicar por qué son lo mismo.",
        arma: armar,
        detecta: { otroDistinto([pegarNumeros, compararAlReves, dividirAlReves], de: $0) },
        explica: { otroDistinto([masCifras, masPartes, exacto], de: $0) })

    private static let nombres = [4: "cuartos", 5: "quintos", 6: "sextos", 8: "octavos", 9: "novenos", 10: "décimos"]

    private static func armar(_ aciertos: Int) -> Reactivo {
        if aciertos == 0 {
            let decimales = Bool.random(), titulo: String, llenas: Int, partes: Int, porque: String
            if decimales {
                partes = [4, 5].randomElement()!
                llenas = partes == 4 ? [1, 3].randomElement()! : .random(in: 1...4)
                titulo = decimal(Double(llenas) / Double(partes))
                porque = "Cada parte vale \(decimal(1 / Double(partes))), así que van \(plural(llenas, "parte"))."
            } else {
                let (a, b, p) = [(1, 2, 6), (1, 2, 8), (3, 4, 8), (2, 3, 6), (1, 3, 9), (2, 5, 10), (4, 5, 10)].randomElement()!
                partes = p
                llenas = a * p / b
                titulo = "\(a)/\(b)"
                porque = "\(a)/\(b) y \(llenas)/\(partes) marcan el mismo nivel."
            }
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Llena \(titulo) de la jarra", tipo: .jarra(Jarra(partes: partes, meta: llenas)),
                                     guia: "Está partida en \(nombres[partes]!). Llénala y comprueba.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: porque, repaso: decimales ? 2 : 1)
        }
        let (f, valor) = [("1/2", 0.5), ("1/4", 0.25), ("3/4", 0.75), ("2/5", 0.4), ("3/5", 0.6), ("1/5", 0.2)].randomElement()!
        let (d, b, a) = [("0.5", 2, 1), ("0.25", 4, 1), ("0.75", 4, 3), ("0.3", 10, 3), ("0.8", 5, 4)].filter { $0.0 != decimal(valor) }.randomElement()!
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Resuelve sin dibujo", tipo: .escribir([
                Cuenta("\(f) =", decimal: valor), Cuenta("\(d) =", a, "/\(b)"),
            ]), guia: "Primero el decimal y después la fracción.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "\(f) = \(decimal(valor)) y \(d) = \(a)/\(b).", repaso: 3)
    }

    // MARK: Detecta

    private static func pegarNumeros() -> Pregunta {
        let b = [2, 4, 5].randomElement()!
        return .detecta("pegar", problema: "1/\(b) en decimal", salio: "1.\(b)",
                        pasos: ["Parto la jarra en \(b) partes iguales", "Lleno 1 parte", "Junto el 1 y el \(b): es 1.\(b)"],
                        error: 2, muestra: v(1, b),
                        porque: "La raya es una división: 1 ÷ \(b) = \(decimal(1 / Double(b))). Además, 1.\(b) no cabe en una jarra de 1 litro.", repaso: 2)
    }

    private static func compararAlReves() -> Pregunta {
        let a = Int.random(in: 2...4), b = a + Int.random(in: 2...5)
        return .detecta("comparar", problema: "¿1/\(a) o 1/\(b)?", salio: "que 1/\(b) es mayor",
                        pasos: ["1/\(b) tiene más partes que 1/\(a)", "Con más partes, cada una es más grande", "Entonces 1/\(b) es mayor"],
                        error: 1, muestra: v(1, a), porque: "Con más partes, cada una es más chica. Por eso 1/\(a) es mayor.", repaso: 1)
    }

    private static func dividirAlReves() -> Pregunta {
        let (a, b) = [(3, 5), (3, 4), (2, 5), (4, 5)].randomElement()!
        let mal = decimal(Double(b) / Double(a))
        return .detecta("reves", problema: "\(a)/\(b) en decimal", salio: mal,
                        pasos: ["\(a)/\(b) es dividir \(b) entre \(a)", "\(b) ÷ \(a) = \(mal)", "Entonces \(a)/\(b) es \(mal)"],
                        error: 0, muestra: v(a, b),
                        porque: "Es al revés: \(a) ÷ \(b) = \(decimal(Double(a) / Double(b))). El número de arriba se reparte entre el de abajo.", repaso: 2)
    }

    // MARK: Explica

    private static func masCifras() -> Pregunta {
        let casos: [(chico: String, grande: String, muestra: Valores)] = [("25", "5", v(1, 2)), ("25", "4", v(2, 5)), ("75", "8", v(4, 5)), ("125", "3", v(3, 10))]
        let (chico, grande, muestra) = casos.randomElement()!
        return .explica("cifras", dice: "0.\(chico) es mayor que 0.\(grande), porque \(chico) es mayor que \(grande).",
                        correcta: "No: primero comparas los décimos, y \(grande) es más que \(chico.first!).",
                        otras: ["Sí: el que tiene más cifras siempre es mayor.", "No: son iguales, porque los dos empiezan con cero."],
                        muestra: muestra, porque: "En la regla, 0.\(grande) queda más arriba que 0.\(chico). Tener más cifras no lo hace mayor.", repaso: 3)
    }

    private static func masPartes() -> Pregunta {
        let a = Int.random(in: 2...4), b = a + Int.random(in: 2...6)
        return .explica("partes", dice: "1/\(b) es mayor que 1/\(a), porque \(b) es mayor que \(a).",
                        correcta: "No: con más partes, cada pedazo sale más chico.",
                        otras: ["Sí: gana la fracción con el número de abajo más grande.", "No: son iguales, porque las dos tienen un 1 arriba."],
                        muestra: v(1, a), porque: "1/\(a) es \(decimal(1 / Double(a))) y 1/\(b) es \(decimal(1 / Double(b))): gana la que tiene menos partes.", repaso: 1)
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
