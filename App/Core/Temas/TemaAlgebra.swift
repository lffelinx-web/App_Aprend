import Foundation

extension Clave {
    static let equis = Clave("equis")
    static let veces = Clave("veces")
    static let mas = Clave("mas")
}

/// 1.º, tema 5. Experimento: cajas iguales que guardan un número y fichas sueltas.
struct TemaAlgebra: Tema {
    let id = "algebra"
    let nombre = "Del español al álgebra"
    let lema = "Guarda un número en la caja y escríbelo con una letra."
    let controles = [
        Control(clave: .equis, nombre: "Número de la caja", rango: 1...9),
        Control(clave: .veces, nombre: "Veces", rango: 1...3),
        Control(clave: .mas, nombre: "Fichas", rango: 0...5),
        Control(clave: .forma, nombre: "Fichas", rango: 0...1, opciones: ["Fichas aparte", "En cada grupo"]),
    ]
    let libre = v(5, 2, 3)

    static func v(_ equis: Int, _ veces: Int, _ mas: Int, grupos: Bool = false) -> Valores { [.equis: equis, .veces: veces, .mas: mas, .forma: grupos ? 1 : 0] }

    /// «2𝒙 + 3» o «2(𝒙 + 3)»
    static func expresion(_ v: Valores) -> String {
        let k = v[.veces]!, b = v[.mas]!, coeficiente = k == 1 ? "" : "\(k)"
        if b == 0 { return "\(coeficiente)𝒙" }
        return v[.forma] == 1 && k > 1 ? "\(k)(𝒙 + \(b))" : "\(coeficiente)𝒙 + \(b)"
    }

    func resultado(_ v: Valores) -> Double {
        let (x, k, b) = (v[.equis]!, v[.veces]!, v[.mas]!)
        return Double(v[.forma] == 1 ? k * (x + b) : k * x + b)
    }

    func operacion(_ v: Valores, oculto: Bool) -> String { "\(Self.expresion(v)) = \(oculto ? "?" : num(Int(resultado(v))))" }

    let clases: [Leccion] = [Leccion.elNumeroEscondido, Leccion.dePalabrasASimbolos, Leccion.elOrdenImporta, Leccion.juntarLasEquis]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []

    let examen = Examen(
        titulo: "El traductor perdido", roto: "El traductor confunde las palabras.", reparado: "Traductor reparado",
        acciones: ["Traduce y calcula", "El error de Vale", "La duda de Vale"],
        logro: "usas letras, traduces frases y explicas por qué importa el orden.",
        arma: armar,
        corrige: { otroDistinto($0 == 0 ? [soloLaEquis, tambienLasFichas] : [pegar, juntarTodo, restaAlReves], de: $1) { $0.clase } },
        explica: { otroDistinto([valeSiempreIgual, sinParentesis, seJuntan], de: $0) { $0.clase } })

    private static func armar(_ aciertos: Int) -> Reactivo {
        let k = Int.random(in: 2...3), veces = k == 2 ? "El doble de" : "El triple de", b = Int.random(in: 4...9), x = Int.random(in: 4...6)
        if aciertos == 0 {
            let traduccion: Traduccion, escrita: String, repaso: Int
            switch Int.random(in: 0..<3) {
            case 0:
                traduccion = Traduccion([veces, "un número,", "más \(b)"], [("\(k)", 0), (equis, 1), ("+ \(b)", 2)], otras: ["\(b)", "+ \(k)", "− \(b)"], prueba: "\(k) × \(x) + \(b) = \(k * x + b)")
                (escrita, repaso) = ("\(k)𝒙 + \(b)", 1)
            case 1:
                traduccion = Traduccion([veces, "la suma de un número y \(b)"], [("\(k)", 0), ("(𝒙 + \(b))", 1)], otras: ["𝒙 + \(b)", "\(b)", "(𝒙 − \(b))"], prueba: "\(k) × (\(x) + \(b)) = \(k * (x + b))")
                (escrita, repaso) = ("\(k)(𝒙 + \(b))", 2)
            default:
                let menos = Int.random(in: 4...7)
                traduccion = Traduccion(["\(menos) menos que", veces.lowercased(), "un número"], [("\(k)", 1), (equis, 2), ("− \(menos)", 0)], otras: ["\(menos)", "+ \(k)", "÷ \(k)"], prueba: "\(k) × \(x) − \(menos) = \(k * x - menos)")
                (escrita, repaso) = ("\(k)𝒙 − \(menos)", 1)
            }
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(traduccion), guia: "Toca el símbolo de la parte marcada.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "Se escribe \(escrita). Con el \(x): \(traduccion.prueba).", repaso: repaso)
        }
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Si 𝒙 = \(x), ¿cuánto es?", tipo: .escribir([Cuenta("\(k)𝒙 + \(b) =", k * x + b), Cuenta("\(k)(𝒙 + \(b)) =", k * (x + b))]),
                                 guia: "Fíjate dónde está el paréntesis.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "\(k) × \(x) + \(b) = \(k * x + b), y \(k) × (\(x) + \(b)) = \(k * (x + b)).", repaso: 2)
    }

    // MARK: Corrige

    private static func vale(_ clase: String, dice: String, dibujo: Valores? = nil, error: String, otras: [String], arregla: String, _ arreglo: Ejercicio.Tipo, porque: String, repaso: Int) -> Reactivo {
        Reactivo(
            clase: clase,
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Vale?", tipo: .corregir(Correccion(
                dice: dice, dibujo: dibujo.map { ("algebra", $0) }, error: error, otras: otras, arregla: "Arréglalo: \(arregla)", arreglo,
                guia: dibujo == nil ? "¡Eso fue! Escribe el resultado correcto." : "¡Eso fue! Toca los signos en el orden correcto.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: porque, repaso: repaso)
    }

    private static func soloLaEquis() -> Reactivo {
        let x = Int.random(in: 2...8), k = Int.random(in: 2...3), b = Int.random(in: 1...5)
        return vale("equis", dice: "Con 𝒙 = \(x), hice \(k)(𝒙 + \(b)) y me salió \(k * x + b).", dibujo: v(x, k, b), error: "Solo multiplicó la 𝒙", otras: ["Se le olvidó el \(b)", "Puso otro número en la 𝒙"],
                    arregla: "\(k) × (\(x) + \(b))", .reducir(Reduccion("\(k) × (\(x) + \(b))")), porque: "El \(k) multiplica a todo el paréntesis: \(k) × \(x + b) = \(k * (x + b)).", repaso: 2)
    }

    private static func tambienLasFichas() -> Reactivo {
        let x = Int.random(in: 2...8), k = Int.random(in: 2...3), b = Int.random(in: 1...5)
        return vale("fichas", dice: "Con 𝒙 = \(x), hice \(k)𝒙 + \(b) y me salió \(k * (x + b)).", dibujo: v(x, k, b, grupos: true), error: "También multiplicó el \(b)", otras: ["Se le olvidó el \(b)", "Puso otro número en la 𝒙"],
                    arregla: "\(k) × \(x) + \(b)", .reducir(Reduccion("\(k) × \(x) + \(b)")), porque: "Sin paréntesis, el \(k) solo multiplica a la 𝒙: \(k * x) + \(b) = \(k * x + b).", repaso: 2)
    }

    private static func pegar() -> Reactivo {
        let x = Int.random(in: 3...9), k = Int.random(in: 2...5)
        return vale("pegar", dice: "Con 𝒙 = \(x), calculé \(k)𝒙 y me salió \(k)\(x).", error: "Pegó los números", otras: ["Sumó en vez de multiplicar", "Puso otro número en la 𝒙"],
                    arregla: "si 𝒙 = \(x)", .escribir([Cuenta("\(k)𝒙 =", k * x)]), porque: "\(k)𝒙 quiere decir \(k) veces 𝒙: \(k) × \(x) = \(k * x).", repaso: 0)
    }

    private static func juntarTodo() -> Reactivo {
        let a = Int.random(in: 2...5), b = Int.random(in: 2...5), x = Int.random(in: 2...4)
        return vale("juntar", dice: "Hice más corta \(a)𝒙 + \(b) y me quedó \(a + b)𝒙.", error: "Juntó cajas con fichas", otras: ["Pegó los números", "Se le olvidó la 𝒙"],
                    arregla: "si 𝒙 = \(x)", .escribir([Cuenta("\(a)𝒙 + \(b) =", a * x + b)]), porque: "\(a)𝒙 + \(b) = \(a * x + b), pero \(a + b)𝒙 daría \((a + b) * x). El \(b) va aparte.", repaso: 3)
    }

    private static func restaAlReves() -> Reactivo {
        let b = Int.random(in: 3...6), x = b + Int.random(in: 2...6)
        return vale("resta", dice: "Traduje «\(b) menos que un número» como \(b) − 𝒙.", error: "Puso la resta al revés", otras: ["Restó en vez de sumar", "Se le olvidó la 𝒙"],
                    arregla: "el número es \(x)", .escribir([Cuenta("\(b) menos que \(x):", x - b)]), porque: "Los \(b) se le quitan al número: 𝒙 − \(b). Con el \(x) da \(x - b).", repaso: 1)
    }

    // MARK: Explica

    private static func valeSiempreIgual() -> Pregunta {
        let a = Int.random(in: 2...4), b = Int.random(in: 5...8)
        return .explica("siempre", dice: "En la cuenta de ayer 𝒙 valía \(a). Entonces 𝒙 siempre vale \(a).",
                        correcta: "No: en cada problema 𝒙 puede guardar un número distinto.",
                        otras: ["Sí: cada letra tiene un número fijo.", "No: 𝒙 siempre vale 1, porque está sola."],
                        muestra: v(b, 1, 3), porque: "𝒙 es una caja. Ayer guardaba un \(a), y hoy puede guardar un \(b).", repaso: 0)
    }

    private static func sinParentesis() -> Pregunta {
        let b = Int.random(in: 2...5)
        return .explica("parentesis", dice: "El doble de la suma de un número y \(b) se escribe 2𝒙 + \(b).",
                        correcta: "No: «la suma» va junta, así que lleva paréntesis.",
                        otras: ["Sí: el doble es 2𝒙, y luego se suma \(b).", "No: se escribe \(b)𝒙 + 2."],
                        muestra: v(4, 2, b, grupos: true), porque: "Es 2(𝒙 + \(b)). Con el 4 da \(2 * (4 + b)); en cambio, 2𝒙 + \(b) da \(8 + b).", repaso: 2)
    }

    private static func seJuntan() -> Pregunta {
        let a = Int.random(in: 2...3), b = Int.random(in: 2...5)
        return .explica("juntan", dice: "\(a)𝒙 + \(b) se puede acortar a \(a + b)𝒙.",
                        correcta: "No: el \(b) son fichas sueltas y no se junta con las cajas.",
                        otras: ["Sí: siempre se suman todos los números que ves.", "No: se acorta a \(a * b)𝒙, porque se multiplican."],
                        muestra: v(5, a, b), porque: "Con un 5 en la caja, \(a)𝒙 + \(b) da \(a * 5 + b), y \(a + b)𝒙 da \((a + b) * 5).", repaso: 3)
    }
}
