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
    func lectura(_ v: Valores) -> (nombre: String, valor: String) { ("Vas en el piso", num(Self.llegada(v))) }

    let misiones: [Mision] = [
        Mision(tipo: .descubre, titulo: "¿Qué hay abajo del cero?", tarea: "Estás en el −5. Suma globos hasta llegar al −2.",
               inicio: v(-5, sumar, 0), fijos: [.piso, .operacion],
               porque: "Del −5 al −2 subiste 3 pisos. El que está más arriba es el mayor, aunque 5 parezca más grande que 2.",
               prediccion: .init(pregunta: "Cada globo sube un piso. ¿Cuál número es mayor, −5 o −2?", opciones: ["−5", "−2", "Son iguales"], correcta: 1,
                                 idea: "El que está más arriba es el mayor.", ejemplo: "−2 > −5"),
               listo: { v, _ in llegada(v) == -2 }),
        Mision(tipo: .descubre, titulo: "Poner pesas", tarea: "Suma −5: pon 5 pesas. Cada pesa baja un piso.",
               inicio: v(2, sumar, 0), fijos: [.piso, .operacion],
               porque: "Del 2 bajas 5 pisos: pasas por el 0 y llegas al −3.",
               prediccion: .init(pregunta: "Estás en el piso 2 y sumas −5. ¿A dónde llegas?", opciones: ["Al 7", "Al −3", "Al 3"], correcta: 1,
                                 idea: "Sumar un negativo es poner pesas: bajas.", ejemplo: "2 + (−5) = −3"),
               listo: { v, _ in v[.numero] == -5 }),
        Mision(tipo: .descubre, titulo: "Quitar pesas", tarea: "Resta −3: quita 3 pesas y mira hacia dónde va.",
               inicio: v(-2, restar, 0), fijos: [.piso, .operacion],
               porque: "Sin ese peso, el elevador sube 3 pisos. Restar −3 hace lo mismo que sumar 3.",
               prediccion: .init(pregunta: "Estás en el −2 y restas −3. ¿A dónde llegas?", opciones: ["Al −5", "Al −1", "Al 1"], correcta: 2,
                                 idea: "Restar un negativo es quitar pesas: subes.", ejemplo: "−2 − (−3) = 1"),
               listo: { v, _ in v[.numero] == -3 }),
        Mision(tipo: .practica, titulo: "Del sótano al 2", tarea: "Estás en el −4. ¿Qué número sumas para llegar al 2?",
               inicio: v(-4, sumar, 0), fijos: [.piso, .operacion], porque: "Son 4 pisos hasta el 0 y 2 más hasta el 2.",
               meta: 2, pista: "Cuenta los pisos del −4 al 0 y luego del 0 al 2.", repaso: 0),
        Mision(tipo: .practica, titulo: "Subir restando", tarea: "Estás en el 1 y quieres llegar al 4, pero solo puedes restar. ¿Qué número restas?",
               inicio: v(1, restar, 0), fijos: [.piso, .operacion], porque: "Quitas 3 pesas, y por eso subes 3 pisos.",
               meta: 4, pista: "Necesitas subir. ¿Qué quitas para lograrlo: globos o pesas?", repaso: 2),
        Mision(tipo: .practica, titulo: "Dos caminos", tarea: "Lleva el elevador del 3 al −2 de dos maneras: una sumando y otra restando.",
               inicio: v(3, sumar, 0), fijos: [.piso], porque: "Sumar −5 y restar 5 hacen exactamente lo mismo.",
               meta: -2, pista: "Son 5 pisos hacia abajo. Puedes poner pesas o quitar globos.",
               mitad: "¡Una manera lista! Ahora cambia la operación y logra lo mismo.", repaso: 1,
               listo: { _, intentos in Set(intentos.filter { llegada($0) == -2 }.map { $0[.operacion]! }).count == 2 }),
        Mision(tipo: .reto, titulo: "Un día en la sierra",
               tarea: "Amanece a −2 °C. Al mediodía ya subió 5 °C y en la noche baja 6 °C. ¿Qué único número sumas a −2 para tener la temperatura de la noche?",
               inicio: v(-2, sumar, 0), fijos: [.piso, .operacion], porque: "5 + (−6) = −1. Todo el día se resume en bajar un grado.",
               meta: -3, pista: "Junta los dos cambios: +5 y después −6. ¿Cuánto queda?", repaso: 1),
    ]

    let lecciones = [0: Leccion.bajoCero]

    let examen = Examen(
        titulo: "La gran avería", roto: "El elevador se descompuso.", reparado: "Elevador reparado",
        acciones: ["Mueve el elevador", "Encuentra el error", "Ayuda a Vale"],
        logro: "los ordenas, los sumas, los restas y sabes explicar por qué funciona.",
        arma: armar,
        detecta: { otroDistinto([quitarPesas, malaCuenta, globosPorPesas], de: $0) },
        explica: { otroDistinto([orden, restarSiempreBaja, menosYMenos], de: $0) })

    private static func armar(_ aciertos: Int) -> Armado {
        let resta = aciertos > 0
        var a = 0, b = 0
        // Primero sumar cruzando el cero; después subir restando.
        repeat {
            a = .random(in: -6...6)
            b = .random(in: -6...6)
        } while !(2...6).contains(abs(a - b)) || (resta ? b < a : a * b >= 0)
        let operacion = resta ? restar : sumar
        return Armado(titulo: "Lleva el elevador del \(num(a)) al \(num(b))", tarea: "Solo puedes \(resta ? "restar" : "sumar") un número.",
                      meta: Double(b), inicio: v(a, operacion, 0), fijos: [.piso, .operacion],
                      solucion: v(a, operacion, resta ? a - b : b - a),
                      porque: "Había que \(b > a ? "subir" : "bajar") \(plural(abs(a - b), "piso")).", repaso: resta ? 2 : 1)
    }

    // MARK: Detecta

    private static func quitarPesas() -> Pregunta {
        let a = Int.random(in: 1...4), b = Int.random(in: 2...6)
        return .detecta("quitar", problema: "−\(a) − (−\(b))", salio: num(-a - b),
                        pasos: ["Restar −\(b) es quitar \(plural(b, "pesa"))", "Al quitar \(b) pesas, el elevador baja \(b) pisos", "Del −\(a) bajo \(b) y llego al \(num(-a - b))"],
                        error: 1, muestra: v(-a, restar, -b), porque: "Al quitar pesas el elevador sube: −\(a) − (−\(b)) = \(num(b - a)).", repaso: 2)
    }

    private static func malaCuenta() -> Pregunta {
        let a = Int.random(in: 1...4), b = Int.random(in: 2...6)
        return .detecta("cuenta", problema: "\(a) + (−\(b))", salio: num(-a - b),
                        pasos: ["Sumar −\(b) es poner \(plural(b, "pesa"))", "Las pesas bajan el elevador \(plural(b, "piso"))", "Del \(a) bajo \(b) y llego al \(num(-a - b))"],
                        error: 2, muestra: v(a, sumar, -b),
                        porque: "Los dos primeros pasos están bien, pero si sales del \(a) y bajas \(b) llegas al \(num(a - b)).", repaso: 1)
    }

    private static func globosPorPesas() -> Pregunta {
        let a = Int.random(in: 1...4), b = Int.random(in: 2...6)
        return .detecta("globos", problema: "\(a) + (−\(b))", salio: num(a + b),
                        pasos: ["Sumar −\(b) es poner \(plural(b, "globo"))", "Los globos suben el elevador \(plural(b, "piso"))", "Del \(a) subo \(b) y llego al \(num(a + b))"],
                        error: 0, muestra: v(a, sumar, -b),
                        porque: "Sumar −\(b) es poner \(plural(b, "pesa")), no globos. El resultado es \(num(a - b)).", repaso: 1)
    }

    // MARK: Explica

    private static func orden() -> Pregunta {
        let a = Int.random(in: 1...2), b = Int.random(in: (a + 2)...6)
        return .explica("orden", dice: "−\(b) es mayor que −\(a), porque \(b) es mayor que \(a).",
                        correcta: "No: −\(a) está más arriba en el elevador, y lo que está más arriba es mayor.",
                        otras: ["Sí: el signo no cambia cuál número es mayor.", "No: son iguales, porque los dos están bajo cero."],
                        muestra: v(-b, sumar, b - a), porque: "Para ir del −\(b) al −\(a) hay que subir \(plural(b - a, "piso")). Por eso −\(a) es mayor.", repaso: 0)
    }

    private static func restarSiempreBaja() -> Pregunta {
        let a = Int.random(in: 1...3), b = Int.random(in: 2...5)
        return .explica("restar", dice: "Cuando restas, el resultado siempre es más chico.",
                        correcta: "No siempre: si restas un negativo quitas pesas, y el elevador sube.",
                        otras: ["Sí: restar es quitar, y quitar siempre hace bajar.", "No: restar siempre hace subir si sales de un número negativo."],
                        muestra: v(-a, restar, -b), porque: "Por ejemplo, −\(a) − (−\(b)) = \(num(b - a)), que es mayor que −\(a).", repaso: 2)
    }

    private static func menosYMenos() -> Pregunta {
        let a = Int.random(in: 1...3), b = Int.random(in: 1...3)
        return .explica("menos", dice: "−\(a) + (−\(b)) = \(a + b), porque menos y menos da más.",
                        correcta: "No: sales bajo cero y pones más pesas, así que bajas todavía más.",
                        otras: ["Sí: dos signos menos siempre se vuelven más.", "No: como los dos son negativos, se cancelan y da 0."],
                        muestra: v(-a, sumar, -b), porque: "Sales del −\(a) y bajas \(plural(b, "piso")): llegas al \(num(-a - b)). Esa regla no sirve para sumar.", repaso: 1)
    }
}
