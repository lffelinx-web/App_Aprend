import Foundation

extension Clave {
    static let piso = Clave("piso")
    static let operacion = Clave("operacion")
    static let numero = Clave("numero")
}

/// 1.º, tema 1. Experimento: un elevador que sube con globos y baja con pesas.
struct TemaSignos: Tema {
    static let sumar = 0, restar = 1

    let id = "signos"
    let nombre = "Números con signo"
    let lema = "Bajo cero también se cuenta: sube con globos, baja con pesas."
    let controles = [
        Control(clave: .piso, nombre: "Piso de salida", rango: -6...6),
        Control(clave: .operacion, nombre: "Operación", rango: 0...1, opciones: ["Sumar", "Restar"]),
        Control(clave: .numero, nombre: "Número", rango: -6...6),
    ]
    let libre = v(-2, restar, -3)

    static func v(_ piso: Int, _ operacion: Int, _ numero: Int) -> Valores {
        [.piso: piso, .operacion: operacion, .numero: numero]
    }

    static func suma(_ v: Valores) -> Bool { v[.operacion] == sumar }
    static func llegada(_ v: Valores) -> Int { v[.piso]! + (suma(v) ? 1 : -1) * v[.numero]! }

    /// «2 + (−5)»
    static func expresion(_ v: Valores) -> String {
        let n = v[.numero]!
        return "\(num(v[.piso]!)) \(suma(v) ? "+" : "−") \(n < 0 ? "(\(num(n)))" : num(n))"
    }

    /// El edificio va del −6 al 6: el número nunca saca al elevador.
    func ajustar(_ v: Valores) -> Valores {
        let menor = Self.suma(v) ? -6 - v[.piso]! : v[.piso]! - 6
        var nuevo = v
        nuevo[.numero] = max(-6, menor, min(6, menor + 12, v[.numero]!))
        return nuevo
    }

    func resultado(_ v: Valores) -> Double { Double(Self.llegada(v)) }
    func salida(_ v: Valores) -> Double { Double(v[.piso]!) }
    func operacion(_ v: Valores, oculto: Bool) -> String { "\(Self.expresion(v)) = \(oculto ? "?" : num(Self.llegada(v)))" }

    let clases: [Leccion] = [Leccion.bajoCero, Leccion.cualEsMayor, Leccion.subirDesdeAbajo, Leccion.sumarNegativos, Leccion.restarYCruzar, Leccion.restarNegativos,
                             Leccion.variasDeudas, Leccion.negativoPorNegativo, Leccion.repartirDeudas, Leccion.negativosEnLaVida]
    let crecimientos = [3: [0, 3, 5, 9]]
    let misionesDeCadaClase: [Set<Int>] = [[0], [1, 3], [2, 4], [5, 6]]
    let claseDeCadaRepaso = [0, 1, 2]

    let examen = Examen(
        titulo: "La gran avería", roto: "El elevador se descompuso.", reparado: "Elevador reparado",
        acciones: ["Resuelve las cuentas", "El error de Estela", "La duda de Estela"],
        logro: "los ordenas, haces las cuatro operaciones y sabes explicar por qué funcionan.",
        arma: armar,
        corrige: { otroDistinto($0 == 0 ? [globosPorPesas, ponerEnVezDeQuitar] : [restarAlReves, menosYMenosDaMas, bajarEnVezDeSubir, olvidarElSigno], de: $1) { $0.clase } },
        explica: { otroDistinto([orden, restarSiempreBaja, menosYMenos, quitarDeudas], de: $0) { $0.clase } })

    private static func armar(_ aciertos: Int) -> Reactivo {
        if aciertos == 0 {
            // Con el elevador: poner pesas o quitarlas, cruzando el cero siempre que se pueda.
            let quita = Bool.random(), n = Int.random(in: 2...5)
            let inicio = quita ? Int.random(in: (1 - n)...(-1)) : Int.random(in: 0...(n - 1))
            let meta = quita ? inicio + n : inicio - n
            let e = Elevador(inicio: inicio, meta: meta, rango: -5...5, pieza: .pesa, accion: quita ? .quitar : .poner, marca: false, escribe: false)
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Calcula \(num(inicio)) \(quita ? "−" : "+") (−\(n)) con el elevador", tipo: .elevador(e),
                                     guia: "Mueve el elevador y comprueba cuando estés seguro.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "\(quita ? "Quitar" : "Poner") \(plural(n, "pesa")) hace \(quita ? "subir" : "bajar"): \(num(inicio)) \(quita ? "−" : "+") (−\(n)) = \(num(meta)).",
                repaso: quita ? 5 : 3)
        }
        // Sin dibujo: una resta, una multiplicación y una división.
        let a = -Int.random(in: 1...9), b = Int.random(in: 2...9), c = Int.random(in: 2...9), d = Int.random(in: 2...9), e = Int.random(in: 2...6), f = Int.random(in: 2...9)
        let iguales = Bool.random()
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Resuelve sin dibujo", tipo: .escribir([
                Cuenta("\(num(a)) − (−\(b)) =", a + b), Cuenta(iguales ? "−\(c) × (−\(d)) =" : "\(c) × (−\(d)) =", iguales ? c * d : -c * d), Cuenta("−\(e * f) ÷ \(e) =", -f),
            ]), guia: "Escribe los tres resultados.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "Restar un negativo sube. Al multiplicar o dividir, signos iguales dan positivo y distintos, negativo.", repaso: 7)
    }

    // MARK: Corrige

    /// Estela resolvió `a + (−b)` o `a − (−b)` y le salió otra cosa.
    private static func vale(_ clase: String, _ a: Int, suma: Bool, _ b: Int, salio: Int, dibujo: Valores? = nil, error: String, otras: [String], porque: String, repaso: Int) -> Reactivo {
        let bien = suma ? a - b : a + b, cuenta = "\(num(a)) \(suma ? "+" : "−") (−\(b))"
        let arreglo: Ejercicio.Tipo = dibujo == nil ? .escribir([Cuenta("\(cuenta) =", bien)])
            : .elevador(Elevador(inicio: a, meta: bien, rango: -6...6, pieza: .pesa, accion: suma ? .poner : .quitar, marca: false, escribe: false))
        return Reactivo(
            clase: clase,
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Hice \(cuenta) y me salió \(num(salio)).", dibujo: dibujo.map { ("signos", $0) }, error: error, otras: otras,
                arregla: "Ahora arréglalo: \(cuenta)", arreglo, guia: dibujo == nil ? "¡Eso fue! Escribe el resultado correcto." : "¡Eso fue! Hazlo bien y comprueba.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "\(porque) \(cuenta) = \(num(bien)).", repaso: repaso)
    }

    private static func globosPorPesas() -> Reactivo {
        let b = Int.random(in: 2...4), a = Int.random(in: 1...(6 - b))
        return vale("globos", a, suma: true, b, salio: a + b, dibujo: v(a, sumar, b), error: "Puso globos en vez de pesas", otras: ["Contó mal los pisos", "Salió de otro piso"],
                    porque: "Sumar −\(b) es poner \(plural(b, "pesa")), no globos.", repaso: 3)
    }

    private static func ponerEnVezDeQuitar() -> Reactivo {
        let b = Int.random(in: 2...4), a = Int.random(in: 1...(6 - b))
        return vale("quitar", -a, suma: false, b, salio: -a - b, dibujo: v(-a, sumar, -b), error: "Puso pesas en vez de quitarlas", otras: ["Contó mal los pisos", "Salió de otro piso"],
                    porque: "Restar −\(b) es quitar \(plural(b, "pesa")), y por eso sube.", repaso: 5)
    }

    private static func restarAlReves() -> Reactivo {
        let a = Int.random(in: 1...6), b = a + Int.random(in: 2...5)
        return vale("reves", a, suma: true, b, salio: b - a, error: "Restó al revés: \(b) − \(a)", otras: ["Sumó \(a) y \(b)", "Contó un lugar de más"],
                    porque: "Sales del \(a) y bajas \(b) lugares.", repaso: 3)
    }

    private static func menosYMenosDaMas() -> Reactivo {
        let a = Int.random(in: 1...8), b = Int.random(in: 2...8)
        return vale("menos", -a, suma: true, b, salio: a + b, error: "Creyó que menos y menos da más", otras: ["Restó en vez de sumar", "Contó un lugar de menos"],
                    porque: "Ya estás bajo cero y bajas \(b) más.", repaso: 3)
    }

    private static func bajarEnVezDeSubir() -> Reactivo {
        let a = Int.random(in: 1...8), b = Int.random(in: 2...8)
        return vale("bajar", -a, suma: false, b, salio: -a - b, error: "Bajó en vez de subir", otras: ["Se le olvidaron los signos", "Contó un lugar de más"],
                    porque: "Restar un negativo sube.", repaso: 5)
    }

    private static func olvidarElSigno() -> Reactivo {
        let a = Int.random(in: 2...9), b = Int.random(in: (a == 2 ? 3 : 2)...9), iguales = Bool.random()
        let cuenta = iguales ? "−\(a) × (−\(b))" : "−\(a) × \(b)", bien = iguales ? a * b : -a * b
        return Reactivo(
            clase: "signo",
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Hice \(cuenta) y me salió \(num(-bien)).", error: "Le puso el signo equivocado", otras: ["Sumó en vez de multiplicar", "Se equivocó en \(a) × \(b)"],
                arregla: "Ahora arréglalo: \(cuenta)", .escribir([Cuenta("\(cuenta) =", bien)]), guia: "¡Eso fue! Escribe el resultado correcto.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "Los signos son \(iguales ? "iguales: da positivo" : "distintos: da negativo"). \(cuenta) = \(num(bien)).", repaso: iguales ? 7 : 6)
    }

    // MARK: Explica

    private static func orden() -> Pregunta {
        let a = Int.random(in: 1...2), b = Int.random(in: (a + 2)...6)
        return .explica("orden", dice: "−\(b) es mayor que −\(a), porque \(b) es mayor que \(a).",
                        correcta: "No: −\(a) está más arriba en el elevador, y lo que está más arriba es mayor.",
                        otras: ["Sí: el signo no cambia cuál número es mayor.", "No: son iguales, porque los dos están bajo cero."],
                        muestra: v(-b, sumar, b - a), porque: "Para ir del −\(b) al −\(a) hay que subir \(plural(b - a, "piso")). Por eso −\(a) es mayor.", repaso: 1)
    }

    private static func restarSiempreBaja() -> Pregunta {
        let a = Int.random(in: 1...3), b = Int.random(in: 2...5)
        return .explica("restar", dice: "Cuando restas, el resultado siempre es más chico.",
                        correcta: "No siempre: si restas un negativo quitas pesas, y el elevador sube.",
                        otras: ["Sí: restar es quitar, y quitar siempre hace bajar.", "No: restar siempre hace subir si sales de un número negativo."],
                        muestra: v(-a, restar, -b), porque: "Por ejemplo, −\(a) − (−\(b)) = \(num(b - a)), que es mayor que −\(a).", repaso: 5)
    }

    private static func menosYMenos() -> Pregunta {
        let a = Int.random(in: 1...3), b = Int.random(in: 1...3)
        return .explica("menos", dice: "−\(a) + (−\(b)) = \(a + b), porque menos y menos da más.",
                        correcta: "No: sales bajo cero y pones más pesas, así que bajas todavía más.",
                        otras: ["Sí: dos signos menos siempre se vuelven más.", "No: como los dos son negativos, se cancelan y da 0."],
                        muestra: v(-a, sumar, -b), porque: "Sales del −\(a) y bajas \(plural(b, "piso")): llegas al \(num(-a - b)). Esa regla no sirve para sumar.", repaso: 3)
    }

    private static func quitarDeudas() -> Pregunta {
        let a = Int.random(in: 2...5), b = Int.random(in: 2...9)
        return .explica("quitar deudas", dice: "−\(a) × (−\(b)) tiene que dar negativo, porque los dos son negativos.",
                        correcta: "No: es como quitar \(a) deudas de \(b) pesos, y eso te deja ganando.",
                        otras: ["Sí: con dos negativos el resultado es más negativo.", "No: como los dos son negativos, se cancelan y da 0."],
                        muestra: nil, porque: "Al multiplicar, signos iguales dan positivo: −\(a) × (−\(b)) = \(a * b).", repaso: 7)
    }
}
