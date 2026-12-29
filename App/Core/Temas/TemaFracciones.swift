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

    let clases: [Leccion] = [Leccion.queEsUnaFraccion, Leccion.cualEsMasGrande, Leccion.comparaCualquiera, Leccion.masDeUnEntero, Leccion.hazlaMasSimple, Leccion.loQueDiceElPunto,
                             Leccion.diezOCien, Leccion.aDecimalDividiendo, Leccion.lasQueNoTerminan, Leccion.deDecimalAFraccion, Leccion.siempreHayOtro]
    let crecimientos = [2: [0, 1, 6, 8], 10: [0, 1, 3, 4, 5, 6, 7, 8, 9]]
    let misionesDeCadaClase: [Set<Int>] = [[0], [4, 5], [1, 2, 3], [6]]
    let claseDeCadaRepaso = [1, 2, 2]

    let examen = Examen(
        titulo: "La cocina descompuesta", roto: "La cocina se quedó sin medidas.", reparado: "Cocina reparada",
        acciones: ["Resuelve dos ejercicios", "El error de Estela", "La duda de Estela"],
        logro: "los comparas, pasas de una forma a la otra y sabes explicar por qué son lo mismo.",
        arma: armar,
        corrige: { otroDistinto($0 == 0 ? [otrasPartes, faltaronPartes] : [pegarNumeros, dividirAlReves, decimalComoPartes, soloArriba, mixtaMal], de: $1) { $0.clase } },
        explica: { otroDistinto([masCifras, masPartes, exacto, lesFaltaUno, nadieEnMedio], de: $0) { $0.clase } })

    private static let nombres = [4: "cuartos", 5: "quintos", 6: "sextos", 8: "octavos", 9: "novenos", 10: "décimos"]

    private static func armar(_ aciertos: Int) -> Reactivo {
        if aciertos == 0 {
            if Int.random(in: 0..<3) == 0 {
                let p = Int.random(in: 3...5), resto = Int.random(in: 1..<p), mixto = Bool.random()
                return Reactivo(
                    ejercicio: Ejercicio(instruccion: mixto ? "Llena 1 entero y \(resto)/\(p)" : "Llena \(p + resto)/\(p)", tipo: .barras(Barras(partes: p, meta: p + resto)),
                                         guia: "Cada barra es un entero.", casi: "Todavía no.", bien: "¡Correcto!"),
                    porque: "1 entero son \(p) de \(p). Con \(plural(resto, "parte")) más, son \(p + resto)/\(p).", repaso: 3)
            }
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
                porque: porque, repaso: decimales ? 6 : 1)
        }
        let (f, valor) = [("1/2", 0.5), ("1/4", 0.25), ("3/4", 0.75), ("2/5", 0.4), ("3/5", 0.6), ("1/5", 0.2), ("5/4", 1.25), ("3/2", 1.5), ("7/20", 0.35)].randomElement()!
        let (d, b, a) = [("0.5", 2, 1), ("0.25", 4, 1), ("0.75", 4, 3), ("0.6", 5, 3), ("0.8", 5, 4), ("0.05", 20, 1)].filter { $0.0 != decimal(valor) }.randomElement()!
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Resuelve sin dibujo", tipo: .escribir([
                Cuenta("\(f) =", decimal: valor), Cuenta("\(d) =", a, "/\(b)"),
            ]), guia: "Primero el decimal y después la fracción.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "\(f) = \(decimal(valor)) y \(d) = \(a)/\(b).", repaso: 9)
    }

    // MARK: Corrige

    private static func vale(_ clase: String, dice: String, dibujo: Valores? = nil, error: String, otras: [String], arregla: String, _ arreglo: Ejercicio.Tipo, porque: String, repaso: Int) -> Reactivo {
        Reactivo(
            clase: clase,
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: dice, dibujo: dibujo.map { ("fracciones", $0) }, error: error, otras: otras, arregla: arregla, arreglo,
                guia: dibujo == nil ? "¡Eso fue! Escribe el resultado correcto." : "¡Eso fue! Hazlo bien y comprueba.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: porque, repaso: repaso)
    }

    private static func otrasPartes() -> Reactivo {
        let b = Int.random(in: 3...5), a = Int.random(in: 2..<b), mal = b + Int.random(in: 2...3)
        return vale("partes", dice: "Quise llenar \(a)/\(b) de la jarra y me quedó así.", dibujo: v(a, mal), error: "Partió la jarra en \(mal) partes", otras: ["Llenó \(plural(a + 1, "parte"))", "Llenó \(plural(a - 1, "parte"))"],
                    arregla: "Ahora arréglalo: llena \(a)/\(b)", .jarra(Jarra(libreDesde: mal, meta: a, de: b)), porque: "El número de abajo dice en cuántas partes: \(b), no \(mal).", repaso: 0)
    }

    private static func faltaronPartes() -> Reactivo {
        let (a, b, p) = [(1, 2, 4), (1, 2, 6), (1, 2, 8), (2, 3, 6), (1, 3, 6), (3, 4, 8), (2, 5, 10)].randomElement()!, n = a * p / b
        return vale("faltaron", dice: "Quise llenar \(a)/\(b) de una jarra partida en \(p).", dibujo: v(a, p), error: "Le faltaron partes por llenar", otras: ["Llenó partes de más", "Cambió el número de partes"],
                    arregla: "Ahora arréglalo: llena \(a)/\(b)", .jarra(Jarra(partes: p, meta: n)), porque: "\(a)/\(b) es lo mismo que \(n)/\(p): había que llenar \(n), no \(a).", repaso: 1)
    }

    private static func pegarNumeros() -> Reactivo {
        let b = [2, 4, 5].randomElement()!, bien = 1 / Double(b)
        return vale("pegar", dice: "Pasé 1/\(b) a decimal y me salió 1.\(b).", error: "Pegó los números en vez de dividir", otras: ["Dividió al revés", "Movió el punto un lugar"],
                    arregla: "Ahora arréglalo: 1/\(b)", .escribir([Cuenta("1/\(b) =", decimal: bien)]), porque: "La raya divide: 1 ÷ \(b) = \(decimal(bien)).", repaso: 7)
    }

    private static func dividirAlReves() -> Reactivo {
        let (a, b) = [(4, 5), (1, 5), (1, 4), (1, 2)].randomElement()!, bien = Double(a) / Double(b)
        return vale("reves", dice: "Pasé \(a)/\(b) a decimal y me salió \(decimal(1 / bien)).", error: "Dividió \(b) entre \(a)", otras: ["Pegó los números", "Movió el punto un lugar"],
                    arregla: "Ahora arréglalo: \(a)/\(b)", .escribir([Cuenta("\(a)/\(b) =", decimal: bien)]), porque: "Es el de arriba entre el de abajo: \(a) ÷ \(b) = \(decimal(bien)).", repaso: 7)
    }

    private static func decimalComoPartes() -> Reactivo {
        let d = [3, 4, 6, 7, 9].randomElement()!
        return vale("decimos", dice: "Pasé 0.\(d) a fracción y me salió 1/\(d).", error: "Usó el \(d) como número de partes", otras: ["Dividió al revés", "Le faltó un cero al decimal"],
                    arregla: "Ahora arréglalo: 0.\(d)", .escribir([Cuenta("0.\(d) =", d, "/10")]), porque: "El \(d) está en los décimos: son \(d) de 10 partes, \(d)/10.", repaso: 5)
    }

    private static func soloArriba() -> Reactivo {
        let (a, b, k) = [(3, 4, 2), (2, 3, 3), (1, 2, 4), (2, 5, 2), (3, 5, 2)].randomElement()!
        return vale("simple", dice: "Hice más simple \(a * k)/\(b * k) y me quedó \(a)/\(b * k).", error: "Solo dividió el de arriba", otras: ["Solo dividió el de abajo", "Multiplicó en vez de dividir"],
                    arregla: "Ahora arréglalo: \(a * k)/\(b * k)", .escribir([Cuenta("\(a * k)/\(b * k) =", a, "/\(b)")]), porque: "Los dos se dividen entre \(k): queda \(a)/\(b).", repaso: 4)
    }

    private static func mixtaMal() -> Reactivo {
        let e = Int.random(in: 2...3), b = Int.random(in: 3...5), a = Int.random(in: 1..<b)
        return vale("mixta", dice: "Pasé \(e) \(a)/\(b) a una sola fracción y me salió \(e + a)/\(b).", error: "Contó cada entero como un pedazo", otras: ["Cambió el número de abajo", "Se le olvidaron los enteros"],
                    arregla: "Ahora arréglalo: \(e) \(a)/\(b)", .escribir([Cuenta("\(e) \(a)/\(b) =", e * b + a, "/\(b)")]), porque: "Cada entero tiene \(b) pedazos: \(e) × \(b) + \(a) = \(e * b + a).", repaso: 3)
    }

    // MARK: Explica

    private static func masCifras() -> Pregunta {
        let casos: [(chico: String, grande: String, muestra: Valores)] = [("25", "5", v(1, 2)), ("25", "4", v(2, 5)), ("75", "8", v(4, 5)), ("125", "3", v(3, 10))]
        let (chico, grande, muestra) = casos.randomElement()!
        return .explica("cifras", dice: "0.\(chico) es mayor que 0.\(grande), porque \(chico) es mayor que \(grande).",
                        correcta: "No: primero comparas los décimos, y \(grande) es más que \(chico.first!).",
                        otras: ["Sí: el que tiene más cifras siempre es mayor.", "No: son iguales, porque los dos empiezan con cero."],
                        muestra: muestra, porque: "En la regla, 0.\(grande) queda más arriba que 0.\(chico). Tener más cifras no lo hace mayor.", repaso: 5)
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
                        muestra: caso.muestra, porque: "\(caso.fraccion) = \(decimal(nivel(caso.muestra))) y sigue sin terminar. \(caso.decimal) se queda un poco corto.", repaso: 8)
    }

    private static func lesFaltaUno() -> Pregunta {
        let a = Int.random(in: 3...6), b = a + 1
        return .explica("falta uno", dice: "\(a - 1)/\(a) y \(b - 1)/\(b) empatan, porque a las dos les falta un pedazo.",
                        correcta: "No: a \(b - 1)/\(b) le falta un pedazo más chico, así que es mayor.",
                        otras: ["Sí: si les falta lo mismo, valen lo mismo.", "No: \(a - 1)/\(a) es mayor, porque sus pedazos son más grandes."],
                        muestra: nil, porque: "Con pedazos iguales son \((a - 1) * b)/\(a * b) y \((b - 1) * a)/\(a * b).", repaso: 2)
    }

    private static func nadieEnMedio() -> Pregunta {
        let d = Int.random(in: 1...8)
        return .explica("en medio", dice: "Entre 0.\(d) y 0.\(d + 1) no hay ningún número.",
                        correcta: "Sí hay: por ejemplo 0.\(d)5, y siempre cabe otro más.",
                        otras: ["Es cierto: después de 0.\(d) sigue 0.\(d + 1).", "Sí hay, pero solo uno: 0.\(d)5."],
                        muestra: nil, porque: "0.\(d) es 0.\(d)0 y 0.\(d + 1) es 0.\(d + 1)0: en medio caben 0.\(d)1, 0.\(d)2, 0.\(d)3…", repaso: 10)
    }
}
