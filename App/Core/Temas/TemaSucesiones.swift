import Foundation

extension Clave {
    static let mesas = Clave("mesas")
    static let tamano = Clave("tamano")
    static let juntas = Clave("juntas")
}

/// 1.º, tema 4. Experimento: mesas de una fiesta que se juntan en fila.
struct TemaSucesiones: Tema {
    let id = "sucesiones"
    let nombre = "Sucesiones"
    let lema = "Junta mesas, cuenta sillas y descubre la regla."
    let controles = [
        Control(clave: .mesas, nombre: "Mesas", rango: 1...Mesas.maximo),
        Control(clave: .tamano, nombre: "Tamaño", rango: 0...1, opciones: ["Mesa chica", "Mesa larga"]),
        Control(clave: .juntas, nombre: "Cómo están", rango: 0...1, opciones: ["Juntas", "Separadas"]),
    ]
    let libre = v(3)

    static func v(_ mesas: Int, larga: Bool = false, separadas: Bool = false) -> Valores { [.mesas: mesas, .tamano: larga ? 1 : 0, .juntas: separadas ? 1 : 0] }
    static func sillas(_ v: Valores) -> Int { Mesas.sillas(v[.mesas]!, larga: v[.tamano] == 1, separadas: v[.juntas] == 1) }

    func resultado(_ v: Valores) -> Double { Double(Self.sillas(v)) }
    func operacion(_ v: Valores, oculto: Bool) -> String {
        let n = v[.mesas]!, porMesa = v[.tamano] == 1 ? 4 : 2
        return "\(v[.juntas] == 1 ? "\(n) × \(porMesa + 2)" : "\(n) × \(porMesa) + 2") = \(oculto ? "?" : num(Self.sillas(v)))"
    }

    let clases: [Leccion] = [Leccion.deCuantoEnCuanto, Leccion.laTabla, Leccion.delMasAlPor, Leccion.laRegla, Leccion.conPalitos, Leccion.reglasQueRestan, Leccion.listasQueBajan, Leccion.laReglaConN, Leccion.estaEnLaLista]
    let crecimientos = [5: [0, 1, 3, 7]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []

    let examen = Examen(
        titulo: "La fiesta sin lugares", roto: "Las mesas de la fiesta se revolvieron.", reparado: "Fiesta lista",
        acciones: ["Encuentra dos reglas", "El error de Estela", "La duda de Estela"],
        logro: "encuentras la regla, calculas cualquier lugar y explicas por qué funciona.",
        arma: armar,
        corrige: { otroDistinto($0 == 0 ? [separadas, faltoUna] : [porElPrimero, olvidoSumar, dioElLugar, sumoAlBajar], de: $1) { $0.clase } },
        explica: { otroDistinto([dobleLugar, empiezaEn, noAlcanzo, palitosDeMas, bajaSinRegla], de: $0) { $0.clase } })

    private static func lista(_ r: Regla, _ cuantos: Int = 3) -> String { r.lista.prefix(cuantos).map(String.init).joined(separator: ", ") }
    /// Una regla en la que no se confunden lo que multiplica y lo que se suma.
    private static func regla(puedeRestar: Bool = false) -> Regla {
        let por = Int.random(in: 3...6)
        return Regla(por: por, mas: ((puedeRestar ? -2 : 1)...5).filter { $0 != por && $0 != 0 }.randomElement()!)
    }

    private static func armar(_ aciertos: Int) -> Reactivo {
        if aciertos == 0 {
            if Bool.random() {
                let m = Mesas(mesas: .random(in: 3...6), larga: .random())
                return Reactivo(
                    ejercicio: Ejercicio(instruccion: "\(m.larga ? "Mesas largas: junta" : "Junta mesas") para \(m.personas) personas", tipo: .mesas(m),
                                         guia: "Júntalas y comprueba.", casi: "Todavía no.", bien: "¡Correcto!"),
                    porque: "\(m.mesas) × \(m.larga ? 4 : 2) + 2 = \(m.personas): \(m.larga ? 4 : 2) por mesa y 2 en las puntas.", repaso: 4)
            }
            let r = regla(puedeRestar: true)
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Arma la regla de \(lista(r, 4))", tipo: .regla(r), guia: "Mueve los dos números y comprueba.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "Va de \(r.por) en \(r.por), y antes del \(r.valor(1)) iría un \(num(r.mas)): \(r.texto).", repaso: r.mas < 0 ? 5 : 3)
        }
        if Int.random(in: 0..<3) == 0 {
            // Una lista que baja.
            let d = Int.random(in: 2...5), antes = d * 6 + Int.random(in: 1...20)
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Sigue la lista \(antes - d), \(antes - 2 * d), \(antes - 3 * d)…", tipo: .escribir([Cuenta("Lugar 4:", antes - 4 * d), Cuenta("Lugar 10:", antes - 10 * d)]),
                                     guia: "¿Cuánto baja? ¿Qué iría antes del primero?", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "Baja de \(d) en \(d), y antes iría un \(antes): \(antes) − \(d) × lugar. En el 10 da \(num(antes - 10 * d)).", repaso: 6)
        }
        let r = regla(puedeRestar: true), n = [10, 20].randomElement()!
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Sigue la lista \(lista(r))…", tipo: .escribir([Cuenta("Lugar 4:", r.valor(4)), Cuenta("Lugar \(n):", r.valor(n))]),
                                 guia: "¿De cuánto en cuánto va? ¿Qué iría antes del primero?", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "Va de \(r.por) en \(r.por), y antes del \(r.valor(1)) iría un \(num(r.mas)): \(r.texto). En el \(n) da \(r.valor(n)).", repaso: r.mas < 0 ? 5 : 3)
    }

    // MARK: Corrige

    private static func vale(_ clase: String, dice: String, dibujo: Valores? = nil, error: String, otras: [String], arregla: String, _ arreglo: Ejercicio.Tipo, porque: String, repaso: Int) -> Reactivo {
        Reactivo(
            clase: clase,
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: dice, dibujo: dibujo.map { ("sucesiones", $0) }, error: error, otras: otras, arregla: arregla, arreglo,
                guia: dibujo == nil ? "¡Eso fue! Escribe el resultado correcto." : "¡Eso fue! Hazlo bien y comprueba.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: porque, repaso: repaso)
    }

    private static func separadas() -> Reactivo {
        let n = Int.random(in: 2...4), bien = Mesas.sillas(n, larga: false)
        return vale("separadas", dice: "En una fila de \(n) mesas conté \(n * 4) sillas.", dibujo: v(n, separadas: true), error: "No juntó las mesas", otras: ["Usó mesas largas", "Le faltó una mesa"],
                    arregla: "Ahora arréglalo: junta \(n) mesas", .mesas(Mesas(mesas: n)), porque: "Juntas, solo quedan 2 sillas en las puntas: \(n) × 2 + 2 = \(bien).", repaso: 0)
    }

    private static func faltoUna() -> Reactivo {
        let n = Int.random(in: 3...5), bien = Mesas.sillas(n, larga: false)
        return vale("falto", dice: "Vienen \(bien) personas y junté estas mesas.", dibujo: v(n - 1), error: "Le faltó una mesa", otras: ["Le sobró una mesa", "No juntó las mesas"],
                    arregla: "Ahora arréglalo: \(bien) personas", .mesas(Mesas(mesas: n)), porque: "Con \(n - 1) mesas caben \(bien - 2). Otra mesa agrega 2: \(bien).", repaso: 0)
    }

    private static func porElPrimero() -> Reactivo {
        let r = regla(), mal = r.valor(1) * 10
        return vale("primero", dice: "En \(lista(r))… el lugar 10 me salió \(mal).", error: "Multiplicó por el primer número", otras: ["Se le olvidó sumar al final", "Se saltó un lugar"],
                    arregla: "Arréglalo: \(lista(r))…", .escribir([Cuenta("Lugar 10:", r.valor(10))]), porque: "Va de \(r.por) en \(r.por): 10 × \(r.por) + \(r.mas) = \(r.valor(10)).", repaso: 2)
    }

    private static func olvidoSumar() -> Reactivo {
        let r = regla()
        return vale("olvido", dice: "En \(lista(r))… el lugar 10 me salió \(r.por * 10).", error: "Se le olvidó sumar al final", otras: ["Multiplicó por el primer número", "Dio el lugar, no el número"],
                    arregla: "Arréglalo: \(lista(r))…", .escribir([Cuenta("Lugar 10:", r.valor(10))]), porque: "10 × \(r.por) = \(r.por * 10), y falta sumar \(r.mas): \(r.valor(10)).", repaso: 3)
    }

    private static func dioElLugar() -> Reactivo {
        let r = regla(), n = Int.random(in: 5...6)
        return vale("lugar", dice: "En \(lista(r))… en el lugar \(n) puse \(n).", error: "Dio el lugar, no el número", otras: ["Se le olvidó sumar al final", "Multiplicó por el primer número"],
                    arregla: "Arréglalo: \(lista(r))…", .escribir([Cuenta("Lugar \(n):", r.valor(n))]), porque: "El lugar es \(n), pero ahí va \(n) × \(r.por) + \(r.mas) = \(r.valor(n)).", repaso: 1)
    }

    private static func sumoAlBajar() -> Reactivo {
        let d = Int.random(in: 2...4), antes = d * 6 + Int.random(in: 1...9), bien = antes - 5 * d
        return vale("bajar", dice: "En \(antes - d), \(antes - 2 * d), \(antes - 3 * d)… el lugar 5 me salió \(antes + 5 * d).", error: "Sumó, pero la lista baja", otras: ["Dio el lugar, no el número", "Multiplicó por el primer número"],
                    arregla: "Arréglalo: \(antes - d), \(antes - 2 * d), \(antes - 3 * d)…", .escribir([Cuenta("Lugar 5:", bien)]), porque: "Baja de \(d) en \(d): \(antes) − \(d) × 5 = \(bien).", repaso: 6)
    }

    // MARK: Explica

    private static func dobleLugar() -> Pregunta {
        let n = Int.random(in: 2...3), s = Mesas.sillas(n, larga: false)
        return .explica("doble", dice: "Con \(n) mesas caben \(s), así que con \(n * 2) caben \(s * 2).",
                        correcta: "No: las 2 sillas de las puntas no se duplican.",
                        otras: ["Sí: con el doble de mesas siempre cabe el doble de gente.", "No: solo caben 2 más, aunque pongas muchas mesas."],
                        muestra: v(n * 2), porque: "Con \(n * 2) mesas: \(n * 2) × 2 + 2 = \(s * 2 - 2). Las puntas siguen siendo 2.", repaso: 3)
    }

    private static func empiezaEn() -> Pregunta {
        .explica("empieza", dice: "La regla de 4, 6, 8, 10 es lugar × 4, porque empieza en 4.",
                 correcta: "No: multiplica lo que aumenta, y aquí aumenta 2.",
                 otras: ["Sí: siempre se multiplica por el primer número.", "No: aquí no se multiplica, solo se suma 4."],
                 muestra: v(4), porque: "Con lugar × 4, en el lugar 2 habría 8, pero hay 6. La regla es lugar × 2 + 2.", repaso: 2)
    }

    private static func noAlcanzo() -> Pregunta {
        let n = [20, 30, 50].randomElement()!, s = Mesas.sillas(n, larga: false)
        return .explica("alcanza", dice: "No se puede saber si \(s) está en 4, 6, 8, 10… sin hacer toda la lista.",
                        correcta: "Sí se puede: le quitas 2 y ves si se reparte de 2 en 2.",
                        otras: ["Es cierto: hay que escribirlos todos.", "Sí se puede: \(s) no está, porque es muy grande."],
                        muestra: nil, porque: "\(s) − 2 = \(s - 2), y \(s - 2) ÷ 2 = \(n): está en el lugar \(n).", repaso: 8)
    }

    private static func palitosDeMas() -> Pregunta {
        let n = Int.random(in: 3...8)
        return .explica("palitos", dice: "Un cuadrado usa 4 palitos, así que \(n) cuadrados pegados usan \(n * 4).",
                        correcta: "No: al pegarse comparten un palito, y cada uno nuevo agrega 3.",
                        otras: ["Sí: cada cuadrado siempre usa 4.", "No: cada cuadrado nuevo agrega solo 1."],
                        muestra: nil, porque: "\(n) × 3 + 1 = \(n * 3 + 1): 3 por cuadrado y el de la orilla.", repaso: 4)
    }

    private static func bajaSinRegla() -> Pregunta {
        let d = Int.random(in: 2...5), antes = d * 5 + Int.random(in: 1...9)
        return .explica("baja", dice: "\(antes - d), \(antes - 2 * d), \(antes - 3 * d) va de \(d) en \(d), así que es lugar × \(d) más algo.",
                        correcta: "No: la lista baja, así que cada lugar quita \(d).",
                        otras: ["Sí: da igual si sube o baja.", "No: las listas que bajan no tienen regla."],
                        muestra: nil, porque: "Antes del \(antes - d) iría un \(antes): la regla es \(antes) − \(d) × lugar.", repaso: 6)
    }
}
