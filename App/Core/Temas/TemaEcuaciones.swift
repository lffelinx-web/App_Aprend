import Foundation

extension Clave {
    static let total = Clave("total")
}

/// 1.º, tema 6. Experimento: una balanza con cajas y fichas de un lado y un peso del otro.
struct TemaEcuaciones: Tema {
    let id = "ecuaciones"
    let nombre = "Ecuaciones lineales"
    let lema = "Equilibra la balanza y descubre cuánto vale 𝒙."
    let controles = [
        Control(clave: .equis, nombre: "Número de la caja", rango: 1...9),
        Control(clave: .veces, nombre: "Cajas", rango: 1...3),
        Control(clave: .mas, nombre: "Fichas", rango: 0...6),
        Control(clave: .total, nombre: "Del otro lado", rango: 1...33),
    ]
    let libre = v(3, 2, 3, 11)

    static func v(_ equis: Int, _ veces: Int, _ mas: Int, _ total: Int) -> Valores { [.equis: equis, .veces: veces, .mas: mas, .total: total] }

    /// «2𝒙 + 3 = 11»
    static func ecuacion(_ k: Int, _ b: Int, _ total: Int) -> String { Balanza(cajas: k, fichas: b, igualA: total).texto }

    /// Lo que pesa el lado de las cajas.
    func resultado(_ v: Valores) -> Double { Double(v[.veces]! * v[.equis]! + v[.mas]!) }

    func operacion(_ v: Valores, oculto: Bool) -> String {
        let (x, k, b) = (v[.equis]!, v[.veces]!, v[.mas]!)
        return "\(k == 1 ? "" : "\(k) × ")\(x)\(b == 0 ? "" : " + \(b)") = \(oculto ? "?" : num(Int(resultado(v))))"
    }

    let clases: [Leccion] = [Leccion.laBalanza, Leccion.masDeUnaCaja, Leccion.deRegreso, Leccion.deshacerUnaDivision, Leccion.dosPasosConResta,
                             Leccion.cajasEnLosDosLados, Leccion.historiasConEquis, Leccion.respuestasInesperadas]
    let crecimientos = [7: [0, 1, 2, 5]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []

    let examen = Examen(
        titulo: "La balanza chueca", roto: "La balanza perdió el equilibrio.", reparado: "Balanza en equilibrio",
        acciones: ["Resuelve las ecuaciones", "El error de Estela", "La duda de Estela"],
        logro: "resuelves ecuaciones, compruebas tu respuesta y explicas cada paso.",
        arma: armar,
        corrige: { otroDistinto($0 == 0 ? [olvidoRepartir, sumoLasFichas] : [unSoloLado, restaMal, restoParaRepartir, dividioOtraVez, volteoLaResta], de: $1) { $0.clase } },
        explica: { otroDistinto([soloIzquierda, nadieSabe, quitarElTres, negativaEstaMal], de: $0) { $0.clase } })

    private static func armar(_ aciertos: Int) -> Reactivo {
        if aciertos == 0 {
            if Bool.random() {
                let k = Int.random(in: 2...3), b = Int.random(in: 1...4), x = Int.random(in: 2...(k == 2 ? 5 : 3)), t = k * x + b
                return Reactivo(
                    ejercicio: Ejercicio(instruccion: "Deja sola una 𝒙", tipo: .balanza(Balanza(cajas: k, fichas: b, igualA: t)), guia: "Haz lo mismo de los dos lados.", casi: "Todavía no.", bien: "¡Correcto!"),
                    porque: "Primero quita \(b) de cada lado: \(k)𝒙 = \(t - b). Luego reparte entre \(k): 𝒙 = \(x).", repaso: 1)
            }
            let x = Int.random(in: 2...4), b = Int.random(in: 1...3), d = 2 * x + b
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Deja sola una 𝒙", tipo: .balanza(Balanza(cajas: 3, fichas: b, igualA: d, cajasDerecha: 1)), guia: "Haz lo mismo de los dos lados.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "Quita una 𝒙 y \(b) de cada lado: 2𝒙 = \(2 * x). Reparte entre 2: 𝒙 = \(x).", repaso: 5)
        }
        if Int.random(in: 0..<3) == 0 {
            // Una con respuesta negativa y una división.
            let t = Int.random(in: 1...5), b = t + Int.random(in: 2...6), n = Int.random(in: 2...5), m = Int.random(in: 3...9)
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("𝒙 + \(b) = \(t), 𝒙 =", t - b), Cuenta("𝒙 ÷ \(n) = \(m), 𝒙 =", n * m)]),
                                     guia: "Usa la operación contraria.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "\(t) − \(b) = \(num(t - b)), y una división se deshace multiplicando: \(m) × \(n) = \(n * m).", repaso: 7)
        }
        let k = Int.random(in: 2...5), x = Int.random(in: 3...9), b = Int.random(in: 2...9), resta = Bool.random() && k * x > b, t = resta ? k * x - b : k * x + b
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Resuelve \(k)𝒙 \(resta ? "−" : "+") \(b) = \(t)", tipo: .escribir([Cuenta("\(k)𝒙 =", k * x), Cuenta("𝒙 =", x)]),
                                 guia: "Un paso por renglón.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "\(t) \(resta ? "+" : "−") \(b) = \(k * x), y \(k * x) ÷ \(k) = \(x).", repaso: resta ? 4 : 1)
    }

    // MARK: Corrige

    private static func vale(_ clase: String, dice: String, dibujo: Valores? = nil, error: String, otras: [String], arregla: String, _ arreglo: Ejercicio.Tipo, porque: String, repaso: Int) -> Reactivo {
        Reactivo(
            clase: clase,
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: dice, dibujo: dibujo.map { ("ecuaciones", $0) }, error: error, otras: otras, arregla: "Arréglalo: \(arregla)", arreglo,
                guia: dibujo == nil ? "¡Eso fue! Escribe el resultado correcto." : "¡Eso fue! Haz lo mismo de los dos lados.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: porque, repaso: repaso)
    }

    private static func olvidoRepartir() -> Reactivo {
        // Con 𝒙 = b o b = 2𝒙, otro error daría el mismo número.
        let x = Int.random(in: 2...4), b = (1...4).filter { $0 != x && $0 != 2 * x }.randomElement()!, t = 2 * x + b
        return vale("repartir", dice: "En \(ecuacion(2, b, t)) me salió 𝒙 = \(2 * x).", dibujo: v(2 * x, 2, b, t), error: "Se le olvidó repartir entre 2", otras: ["Se le olvidó quitar el \(b)", "Sumó en vez de restar"],
                    arregla: "deja sola una 𝒙", .balanza(Balanza(cajas: 2, fichas: b, igualA: t)), porque: "\(2 * x) es lo que pesan las 2 cajas. Cada una vale \(x): 2 × \(x) + \(b) = \(t).", repaso: 1)
    }

    private static func sumoLasFichas() -> Reactivo {
        let x = Int.random(in: 2...4), b = (1...4).filter { $0 != x }.randomElement()!, t = 2 * x + b, mal = x + b
        return vale("sumo", dice: "En \(ecuacion(2, b, t)) me salió 𝒙 = \(mal).", dibujo: v(mal, 2, b, t), error: "Sumó el \(b) en vez de quitarlo", otras: ["Se le olvidó repartir entre 2", "Quitó una caja de más"],
                    arregla: "deja sola una 𝒙", .balanza(Balanza(cajas: 2, fichas: b, igualA: t)), porque: "Las \(b) sueltas se quitan: \(t) − \(b) = \(2 * x). Entre 2 cajas, \(x) para cada una.", repaso: 1)
    }

    private static func unSoloLado() -> Reactivo {
        let x = Int.random(in: 3...9), b = Int.random(in: 2...6), t = x + b
        return vale("lado", dice: "En \(ecuacion(1, b, t)) me salió 𝒙 = \(t).", error: "Quitó el \(b) de un solo lado", otras: ["Quitó el \(b) dos veces", "Dividió entre \(b)"],
                    arregla: ecuacion(1, b, t), .escribir([Cuenta("𝒙 =", x)]), porque: "Si quitas \(b) de un lado, quítalo también del otro: \(t) − \(b) = \(x).", repaso: 0)
    }

    private static func restaMal() -> Reactivo {
        let b = Int.random(in: 2...5), t = b + Int.random(in: 1...6)
        return vale("resta", dice: "En 𝒙 − \(b) = \(t) me salió 𝒙 = \(t - b).", error: "Restó en vez de sumar", otras: ["Sumó en vez de restar", "Se le olvidó el \(b)"],
                    arregla: "𝒙 − \(b) = \(t)", .escribir([Cuenta("𝒙 =", t + b)]), porque: "Una resta se deshace sumando: \(t) + \(b) = \(t + b).", repaso: 2)
    }

    private static func restoParaRepartir() -> Reactivo {
        let k = Int.random(in: 3...5), x = Int.random(in: 3...8)
        return vale("dividir", dice: "En \(k)𝒙 = \(k * x) me salió 𝒙 = \(k * x - k).", error: "Restó en vez de dividir", otras: ["Multiplicó en vez de restar", "Dividió dos veces"],
                    arregla: "\(k)𝒙 = \(k * x)", .escribir([Cuenta("𝒙 =", x)]), porque: "\(k)𝒙 son \(k) cajas iguales: \(k * x) ÷ \(k) = \(x).", repaso: 1)
    }

    private static func dividioOtraVez() -> Reactivo {
        let k = Int.random(in: 2...4), t = k * Int.random(in: (k == 2 ? 3 : 2)...4) // 4 ÷ 2 y 4 − 2 dan lo mismo
        return vale("division", dice: "En 𝒙 ÷ \(k) = \(t) me salió 𝒙 = \(t / k).", error: "Volvió a dividir", otras: ["Restó en vez de dividir", "Se le olvidó el \(k)"],
                    arregla: "𝒙 ÷ \(k) = \(t)", .escribir([Cuenta("𝒙 =", t * k)]), porque: "Una división se deshace multiplicando: \(t) × \(k) = \(t * k).", repaso: 3)
    }

    private static func volteoLaResta() -> Reactivo {
        let t = Int.random(in: 1...4), b = t + (2...6).filter { $0 != t }.randomElement()!
        return vale("negativa", dice: "En 𝒙 + \(b) = \(t) me salió 𝒙 = \(b - t).", error: "Restó al revés: \(b) − \(t)", otras: ["Sumó en vez de restar", "Se le olvidó el \(b)"],
                    arregla: "𝒙 + \(b) = \(t)", .escribir([Cuenta("𝒙 =", t - b)]), porque: "Se quitan \(b) de los dos lados: \(t) − \(b) = \(num(t - b)).", repaso: 7)
    }

    // MARK: Explica

    private static func soloIzquierda() -> Pregunta {
        let b = Int.random(in: 2...5), x = Int.random(in: 3...8), t = x + b
        return .explica("lado", dice: "En 𝒙 + \(b) = \(t) basta con quitar \(b) del lado de la 𝒙.",
                        correcta: "No: hay que quitar \(b) de los dos lados para que sigan iguales.",
                        otras: ["Sí: del otro lado no hay cajas, así que no se toca.", "No: hay que sumar \(b) del otro lado."],
                        muestra: v(x, 1, b, t), porque: "Quitando \(b) de los dos lados queda 𝒙 = \(x), y \(x) + \(b) sí da \(t).", repaso: 0)
    }

    private static func nadieSabe() -> Pregunta {
        let x = Int.random(in: 2...5), b = Int.random(in: 1...5), t = 2 * x + b
        return .explica("comprobar", dice: "Me salió 𝒙 = \(x) en \(ecuacion(2, b, t)), pero no hay forma de saber si está bien.",
                        correcta: "Sí hay: pongo un \(x) en la 𝒙 y veo si da \(t).",
                        otras: ["Es cierto: solo se sabe si alguien te lo dice.", "Sí hay: si salió un número entero, está bien."],
                        muestra: v(x, 2, b, t), porque: "2 × \(x) + \(b) = \(t). Los dos lados pesan lo mismo, así que está bien.", repaso: 0)
    }

    private static func quitarElTres() -> Pregunta {
        let x = Int.random(in: 2...8), t = 3 * x
        return .explica("tres", dice: "En 3𝒙 = \(t) hay que restar 3, para que la 𝒙 se quede sola.",
                        correcta: "No: 3𝒙 son 3 veces 𝒙, así que se divide entre 3.",
                        otras: ["Sí: siempre se resta el número que acompaña a la 𝒙.", "No: hay que sumar 3 de los dos lados."],
                        muestra: v(x, 3, 0, t), porque: "Son 3 cajas iguales que pesan \(t). Cada una vale \(t) ÷ 3 = \(x).", repaso: 1)
    }

    private static func negativaEstaMal() -> Pregunta {
        let t = Int.random(in: 1...4), b = t + Int.random(in: 2...6)
        return .explica("negativa", dice: "En 𝒙 + \(b) = \(t) me salió \(num(t - b)). Como es negativo, está mal.",
                        correcta: "No: compruébalo. \(num(t - b)) + \(b) sí da \(t), así que está bien.",
                        otras: ["Sí: la 𝒙 nunca puede ser negativa.", "Sí: hay que quitarle el signo menos."],
                        muestra: nil, porque: "La 𝒙 puede guardar cualquier número: positivo, negativo o con punto.", repaso: 7)
    }
}
