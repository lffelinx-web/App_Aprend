import Foundation

extension Clave {
    static let sueltas = Clave("sueltas")
    static let charolas = Clave("charolas")
    static let porCharola = Clave("porCharola")
    static let forma = Clave("forma")
}

/// 1.º, tema 3. Experimento: una panadería con conchas sueltas y charolas completas.
struct TemaJerarquia: Tema {
    /// Las sueltas aparte, «2 + 3 × 4», o acomodadas también en charolas, «(2 + 3) × 4».
    static let aparte = 0, juntas = 1

    let id = "jerarquia"
    let nombre = "Operaciones y jerarquía"
    let lema = "Primero las charolas, después las sueltas."
    let controles = [
        Control(clave: .sueltas, nombre: "Primer número", rango: 1...4),
        Control(clave: .charolas, nombre: "Segundo número", rango: 1...4),
        Control(clave: .porCharola, nombre: "Conchas por charola", rango: 1...6),
        Control(clave: .forma, nombre: "Paréntesis", rango: 0...1, opciones: ["Sin paréntesis", "Con paréntesis"]),
    ]
    let libre = v(2, 3, 4, aparte)

    static func v(_ sueltas: Int, _ charolas: Int, _ porCharola: Int, _ forma: Int) -> Valores {
        [.sueltas: sueltas, .charolas: charolas, .porCharola: porCharola, .forma: forma]
    }

    static func expresion(_ v: Valores) -> Expresion {
        let (a, b, c) = (v[.sueltas]!, v[.charolas]!, v[.porCharola]!)
        return Expresion(v[.forma] == juntas ? "(\(a) + \(b)) × \(c)" : "\(a) + \(b) × \(c)")
    }

    func resultado(_ v: Valores) -> Double { Double(Self.expresion(v).valor) }
    func operacion(_ v: Valores, oculto: Bool) -> String {
        let e = Self.expresion(v)
        return "\(e.texto) = \(oculto ? "?" : num(e.valor))"
    }

    let clases: [Leccion] = [Leccion.charolasYSueltas, Leccion.repartirVaAntes, Leccion.queVaPrimero, Leccion.dosPaquetes, Leccion.losParentesisMandan,
                             Leccion.empateSumaYResta, Leccion.empatePorYEntre, Leccion.cuentasLargas, Leccion.importaElOrden, Leccion.repartirElPor]
    let crecimientos = [4: [0, 2, 4, 7]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []

    let examen = Examen(
        titulo: "Pedidos revueltos", roto: "Las cuentas de la panadería se revolvieron.", reparado: "Panadería en orden",
        acciones: ["Resuelve las cuentas", "El error de Estela", "La duda de Estela"],
        logro: "sabes qué va primero, qué pasa si empatan y cuándo puedes cambiar el orden.",
        arma: armar,
        corrige: { otroDistinto($0 == 0 ? [sumarAntes, sinParentesis] : [restarAntes, empate, empateConPor, multiplicarAntes], de: $1) { $0.clase } },
        explica: { otroDistinto([siempreEnOrden, parentesisDeAdorno, sumaAntesQueResta, voltearLaResta, repartirAMedias], de: $0) { $0.clase } })

    private static func armar(_ aciertos: Int) -> Reactivo {
        let a = Int.random(in: 2...9), b = Int.random(in: 2...5), c = Int.random(in: 2...5)
        if aciertos == 0 {
            let (texto, repaso) = [("\(a) + \(b) × \(c)", 2), ("\(a + b * c) − \(b) × \(c)", 2), ("\(a) + \(b * c) ÷ \(c)", 1), ("(\(a) + \(b)) × \(c)", 4), ("\(b) × (\(a + c) − \(c))", 4), ("\(a + b) − \(b) + \(c)", 5), ("\(b * c) ÷ \(b) × \(a)", 6)].randomElement()!
            let e = Expresion(texto)
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion(texto)),
                                     guia: "Toca los signos en el orden correcto.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "\(texto) = \(e.aplicar(e.siguiente!).texto) = \(num(e.valor)).", repaso: repaso)
        }
        let (x, y, z) = ("\(a) + \(b) × \(c)", "\(c) × (\(a) + \(b))", "\(b * c) ÷ \(b) × \(a)")
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Resuelve sin dibujo", tipo: .escribir([Cuenta("\(x) =", Expresion(x).valor), Cuenta("\(y) =", Expresion(y).valor), Cuenta("\(z) =", Expresion(z).valor)]),
                                 guia: "Fíjate en los paréntesis y en los empates.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "\(x) = \(Expresion(x).valor) y \(y) = \(Expresion(y).valor). En \(z) empatan: de izquierda a derecha, \(Expresion(z).valor).", repaso: 7)
    }

    // MARK: Corrige

    private static func vale(_ clase: String, _ cuenta: String, sale: Int, dibujo: Valores? = nil, error: String, otras: [String], porque: String, repaso: Int) -> Reactivo {
        Reactivo(
            clase: clase,
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Hice \(cuenta) y me salió \(num(sale)).", dibujo: dibujo.map { ("jerarquia", $0) }, error: error, otras: otras, arregla: "Ahora arréglalo: \(cuenta)",
                dibujo == nil ? .escribir([Cuenta("\(cuenta) =", Expresion(cuenta).valor)]) : .reducir(Reduccion(cuenta)),
                guia: dibujo == nil ? "¡Eso fue! Escribe el resultado correcto." : "¡Eso fue! Toca los signos en el orden correcto.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: porque, repaso: repaso)
    }

    private static func sumarAntes() -> Reactivo {
        let a = Int.random(in: 1...3), b = Int.random(in: 2...3), c = Int.random(in: 2...5)
        return vale("sumar", "\(a) + \(b) × \(c)", sale: (a + b) * c, dibujo: v(a, b, c, juntas), error: "Sumó antes de multiplicar", otras: ["Se le olvidó sumar", "Multiplicó mal"],
                    porque: "Primero \(b) × \(c) = \(b * c), y luego \(a) + \(b * c) = \(a + b * c).", repaso: 0)
    }

    private static func sinParentesis() -> Reactivo {
        let a = Int.random(in: 1...3), b = Int.random(in: 2...4), c = Int.random(in: 2...5)
        return vale("parentesis", "(\(a) + \(b)) × \(c)", sale: a + b * c, dibujo: v(a, b, c, aparte), error: "No hizo caso al paréntesis", otras: ["Se le olvidó sumar", "Multiplicó mal"],
                    porque: "Primero el paréntesis: \(a) + \(b) = \(a + b), y luego \(a + b) × \(c) = \((a + b) * c).", repaso: 4)
    }

    private static func restarAntes() -> Reactivo {
        let b = Int.random(in: 2...4), c = Int.random(in: 2...5)
        // Que «sumó en vez de restar» no dé el mismo resultado.
        let a = (b * c + 1...b * c + 9).filter { ($0 - b) * c != $0 + b * c }.randomElement()!
        return vale("restar", "\(a) − \(b) × \(c)", sale: (a - b) * c, error: "Restó antes de multiplicar", otras: ["Sumó en vez de restar", "Se le olvidó restar"],
                    porque: "Primero \(b) × \(c) = \(b * c), y luego \(a) − \(b * c) = \(a - b * c).", repaso: 2)
    }

    private static func empate() -> Reactivo {
        let b = Int.random(in: 2...5), c = Int.random(in: (b == 2 ? 3 : 2)...5), a = b + c + Int.random(in: 1...9)
        return vale("empate", "\(a) − \(b) + \(c)", sale: a - b - c, error: "Sumó antes de restar", otras: ["Se le olvidó restar", "Multiplicó en vez de sumar"],
                    porque: "Empatan, así que va de izquierda a derecha: \(a - b) + \(c) = \(a - b + c).", repaso: 5)
    }

    private static func empateConPor() -> Reactivo {
        let b = Int.random(in: 2...3), c = Int.random(in: 2...4), k = Int.random(in: 1...4), a = b * c * k
        return vale("empate por", "\(a) ÷ \(b) × \(c)", sale: k, error: "Multiplicó antes de dividir", otras: ["Se le olvidó dividir", "Sumó en vez de multiplicar"],
                    porque: "Empatan, así que va de izquierda a derecha: \(a / b) × \(c) = \(a / b * c).", repaso: 6)
    }

    private static func multiplicarAntes() -> Reactivo {
        let a = Int.random(in: 2...5), c = Int.random(in: 1...4), b = c + Int.random(in: 1...6)
        return vale("adentro", "\(a) × (\(b) − \(c))", sale: a * b - c, error: "Multiplicó antes del paréntesis", otras: ["Sumó en vez de restar", "Se le olvidó restar"],
                    porque: "Primero el paréntesis: \(b) − \(c) = \(b - c), y luego \(a) × \(b - c) = \(a * (b - c)).", repaso: 4)
    }

    // MARK: Explica

    private static func siempreEnOrden() -> Pregunta {
        let a = Int.random(in: 1...4), b = Int.random(in: 2...4), c = Int.random(in: 2...6)
        return .explica("orden", dice: "\(a) + \(b) × \(c) se resuelve como se lee: primero \(a) + \(b).",
                        correcta: "No: \(b) × \(c) es un paquete y se cuenta antes de sumar.",
                        otras: ["Sí: siempre se va de izquierda a derecha.", "No: siempre se empieza por el número más grande."],
                        muestra: v(a, b, c, aparte), porque: "Son \(b) charolas de \(c) y \(a) aparte: \(a) + \(b * c) = \(a + b * c).", repaso: 2)
    }

    private static func parentesisDeAdorno() -> Pregunta {
        let a = Int.random(in: 1...4), b = Int.random(in: 2...4), c = Int.random(in: 2...6)
        return .explica("adorno", dice: "(\(a) + \(b)) × \(c) da lo mismo si quito los paréntesis.",
                        correcta: "No: sin ellos primero se multiplica, y el resultado cambia.",
                        otras: ["Sí: los paréntesis son solo para que se vea ordenado.", "No: sin ellos la cuenta ya no se puede resolver."],
                        muestra: v(a, b, c, juntas), porque: "Con paréntesis da \((a + b) * c); sin ellos, \(a + b * c).", repaso: 4)
    }

    private static func sumaAntesQueResta() -> Pregunta {
        let b = Int.random(in: 2...4), c = Int.random(in: 2...4), a = b + c + Int.random(in: 2...6)
        return .explica("empate", dice: "En \(a) − \(b) + \(c) la suma va antes que la resta.",
                        correcta: "No: + y − empatan, así que va de izquierda a derecha.",
                        otras: ["Sí: sumar siempre va antes que restar.", "No: restar siempre va antes que sumar."],
                        muestra: nil, porque: "Primero \(a) − \(b) = \(a - b), y luego \(a - b) + \(c) = \(a - b + c).", repaso: 5)
    }

    private static func voltearLaResta() -> Pregunta {
        let a = Int.random(in: 5...9), b = Int.random(in: 1...4)
        return .explica("voltear", dice: "\(a) − \(b) y \(b) − \(a) dan lo mismo, porque son los mismos números.",
                        correcta: "No: solo al sumar o al multiplicar puedes cambiar el orden.",
                        otras: ["Sí: el orden de los números nunca importa.", "No: \(b) − \(a) no se puede hacer."],
                        muestra: nil, porque: "\(a) − \(b) = \(a - b), pero \(b) − \(a) = \(num(b - a)).", repaso: 8)
    }

    private static func repartirAMedias() -> Pregunta {
        let a = Int.random(in: 2...5), b = Int.random(in: 2...5), c = Int.random(in: 2...6)
        return .explica("repartir", dice: "\(c) × (\(a) + \(b)) es lo mismo que \(c) × \(a) + \(b).",
                        correcta: "No: el \(c) multiplica a los dos números de adentro.",
                        otras: ["Sí: el \(c) solo multiplica al que tiene junto.", "No: el \(c) solo multiplica al último número."],
                        muestra: nil, porque: "Es \(c) × \(a) + \(c) × \(b) = \(c * a) + \(c * b) = \(c * (a + b)).", repaso: 9)
    }
}
