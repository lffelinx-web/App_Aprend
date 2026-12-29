import Foundation

extension Clave {
    static let pintadas = Clave("pintadas")
    static let porParte = Clave("porParte")
    static let unidad = Clave("unidad")
}

/// 1.º, tema 7. Experimento: una barra partida en 10 que vale dos cosas a la vez.
struct TemaProporciones: Tema {
    let id = "proporciones"
    let nombre = "Proporciones y porcentajes"
    let lema = "Pinta la barra y descubre precios, ofertas y porcentajes."
    let controles = [
        Control(clave: .pintadas, nombre: "Partes pintadas", rango: 0...10),
        Control(clave: .porParte, nombre: "Pesos por parte", rango: 1...50),
        Control(clave: .unidad, nombre: "Arriba", rango: 0...1, opciones: ["Kilos", "Porcentaje"]),
    ]
    let libre = v(3, 20, porciento: true)

    static func v(_ pintadas: Int, _ porParte: Int, porciento: Bool = false) -> Valores { [.pintadas: pintadas, .porParte: porParte, .unidad: porciento ? 1 : 0] }

    func resultado(_ v: Valores) -> Double { Double(v[.pintadas]! * v[.porParte]!) }

    /// «30 % de $200 = $60» o «3 kg = $60»
    func operacion(_ v: Valores, oculto: Bool) -> String {
        let n = v[.pintadas]!, p = v[.porParte]!
        return "\(v[.unidad] == 1 ? "\(n * 10) % de $\(p * 10)" : "\(n) kg") = \(oculto ? "?" : "$\(n * p)")"
    }

    let clases: [Leccion] = [Leccion.crecenJuntas, Leccion.multiplicarODividir, Leccion.elValorDeUno, Leccion.deCadaCien, Leccion.cincoYQuince,
                             Leccion.tresNombres, Leccion.quePorcentaje, Leccion.losDescuentos, Leccion.losAumentos]
    let crecimientos = [8: [0, 2, 3, 7]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []

    let examen = Examen(
        titulo: "Precios revueltos", roto: "Los precios de la tienda se revolvieron.", reparado: "Tienda en orden",
        acciones: ["Resuelve las compras", "El error de Estela", "La duda de Estela"],
        logro: "calculas precios y porcentajes, y sabes si una oferta conviene.",
        arma: armar,
        corrige: { otroDistinto($0 == 0 ? [pagoElDescuento, faltoUnKilo] : [sumoEnVez, porcentajeFijo, multiplicoMal, puntoMalPuesto, parteComoPorcentaje], de: $1) { $0.clase } },
        explica: { otroDistinto([subeYBaja, masPorcentaje, todoCrece], de: $0) { $0.clase } })

    private static func barra(_ meta: Int, _ porParte: Int) -> Ejercicio.Tipo { .barra(BarraDoble(arriba: .porciento, porArriba: 10, porAbajo: porParte, meta: meta)) }

    private static func armar(_ aciertos: Int) -> Reactivo {
        if aciertos == 0 {
            let p = [5, 10, 20, 30].randomElement()!, n = Int.random(in: 2...8), guia = "Pinta y comprueba."
            switch Int.random(in: 0..<3) {
            case 0:
                return Reactivo(ejercicio: Ejercicio(instruccion: "Pinta el \(n * 10) % de $\(p * 10)", tipo: barra(n, p), guia: guia, casi: "Todavía no.", bien: "¡Correcto!"),
                                porque: "Cada parte es el 10 %: $\(p). El \(n * 10) % son \(n) partes: $\(n * p).", repaso: 3)
            case 1:
                return Reactivo(ejercicio: Ejercicio(instruccion: "Quitan \(n * 10) % a $\(p * 10). Pinta lo que pagas", tipo: barra(10 - n, p), guia: guia, casi: "Todavía no.", bien: "¡Correcto!"),
                                porque: "Si quitan el \(n * 10) %, pagas el \(100 - n * 10) %: $\((10 - n) * p).", repaso: 7)
            default:
                let kilos = Int.random(in: 2...3), meta = Int.random(in: 2...5)
                return Reactivo(ejercicio: Ejercicio(instruccion: "Tienes $\(meta * p). Pinta lo que compras", tipo: .barra(BarraDoble(partes: 6, arriba: .kilos, porArriba: kilos, porAbajo: p, meta: meta)), guia: guia, casi: "Todavía no.", bien: "¡Correcto!"),
                                porque: "$\(meta * p) son \(meta) veces $\(p). Compras \(meta) veces \(kilos) kilos: \(meta * kilos).", repaso: 0)
            }
        }
        if Int.random(in: 0..<3) == 0 {
            // Qué porcentaje es una parte, y cómo se escribe con punto.
            let total = [20, 40, 50, 80].randomElement()!, q = [10, 20, 30, 60, 70].randomElement()!, r = Int.random(in: 2...9)
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Porcentajes y decimales", tipo: .escribir([Cuenta("\(total * q / 100) de \(total) =", q, "%"), Cuenta("\(r) % =", decimal: Double(r) / 100)]), guia: "La parte entre el total.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "\(total * q / 100) ÷ \(total) = 0.\(q / 10), el \(q) %. Y \(r) % son \(r) centésimos: 0.0\(r).", repaso: 6)
        }
        if Bool.random() {
            let uno = Int.random(in: 6...12), n = Int.random(in: 3...6), m = n + Int.random(in: 2...4)
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "\(n) cuadernos cuestan $\(n * uno)", tipo: .escribir([Cuenta("1 cuaderno: $", uno), Cuenta("\(m) cuadernos: $", m * uno)]), guia: "Primero, cuánto cuesta uno.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "\(n * uno) ÷ \(n) = \(uno) cada uno, y \(m) × \(uno) = \(m * uno).", repaso: 2)
        }
        let precio = [60, 80, 120, 200, 300].randomElement()!, q = [15, 20, 30, 40].randomElement()!, menos = precio * q / 100
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Cuesta $\(precio) y tiene \(q) % menos", tipo: .escribir([Cuenta("Te quitan: $", menos), Cuenta("Pagas: $", precio - menos)]), guia: "Primero, cuánto te quitan.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "El 10 % son \(precio / 10); el \(q) %, \(menos). Y \(precio) − \(menos) = \(precio - menos).", repaso: 7)
    }

    // MARK: Corrige

    private static func vale(_ clase: String, dice: String, dibujo: Valores? = nil, error: String, otras: [String], arregla: String, _ arreglo: Ejercicio.Tipo, porque: String, repaso: Int) -> Reactivo {
        Reactivo(
            clase: clase,
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: dice, dibujo: dibujo.map { ("proporciones", $0) }, error: error, otras: otras, arregla: "Arréglalo: \(arregla)", arreglo,
                guia: dibujo == nil ? "¡Eso fue! Escribe el resultado correcto." : "¡Eso fue! Pinta y comprueba.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: porque, repaso: repaso)
    }

    private static func pagoElDescuento() -> Reactivo {
        let n = [2, 3, 4].randomElement()!, p = [5, 10, 20].randomElement()!
        return vale("descuento", dice: "Con \(n * 10) % de descuento en $\(p * 10), pagué $\(n * p).", dibujo: v(n, p, porciento: true), error: "Pagó lo que le descontaban", otras: ["Sumó el descuento", "Calculó el \(n) %"],
                    arregla: "pinta lo que paga", barra(10 - n, p), porque: "$\(n * p) es lo que le quitan. Paga el \(100 - n * 10) %: $\((10 - n) * p).", repaso: 7)
    }

    private static func faltoUnKilo() -> Reactivo {
        let n = Int.random(in: 4...8), p = [10, 15, 20, 25].randomElement()!
        return vale("kilo", dice: "El kilo cuesta $\(p). Por \(n) kilos pagué $\((n - 1) * p).", dibujo: v(n - 1, p), error: "Pagó un kilo de menos", otras: ["Pagó un kilo de más", "Sumó \(n) y \(p)"],
                    arregla: "pinta \(n) kilos", .barra(BarraDoble(arriba: .kilos, porArriba: 1, porAbajo: p, meta: n)), porque: "\(n) kilos son \(n) veces $\(p): $\(n * p). Ella pagó \(n - 1).", repaso: 2)
    }

    private static func sumoEnVez() -> Reactivo {
        let a = Int.random(in: 2...3), veces = Int.random(in: 2...4), p = [20, 25, 30, 40].randomElement()!, b = a * veces
        return vale("sumo", dice: "Si \(a) tacos son $\(p), \(b) tacos son $\(p + b - a).", error: "Sumó en vez de multiplicar", otras: ["Restó en vez de sumar", "Cobró un taco de más"],
                    arregla: "\(a) tacos son $\(p)", .escribir([Cuenta("\(b) tacos: $", p * veces)]), porque: "\(b) tacos son \(veces) veces \(a): \(veces) × \(p) = \(p * veces).", repaso: 0)
    }

    private static func porcentajeFijo() -> Reactivo {
        let q = [10, 20, 30].randomElement()!, total = [60, 80, 150, 200].randomElement()!, bien = total * q / 100
        return vale("fijo", dice: "Dije que el \(q) % de $\(total) son $\(q).", error: "Creyó que \(q) % son $\(q)", otras: ["Calculó el \(q + 10) %", "Se le olvidó un cero"],
                    arregla: "el \(q) % de $\(total)", .escribir([Cuenta("\(q) % de \(total) =", bien)]), porque: "El 10 % de \(total) son \(total / 10)\(q == 10 ? ", no 10" : ". El \(q) % son \(bien)").", repaso: 3)
    }

    private static func multiplicoMal() -> Reactivo {
        let n = Int.random(in: 3...6), uno = Int.random(in: 4...9), t = n * uno
        return vale("uno", dice: "\(n) lápices son $\(t). Dije que uno cuesta $\(t * n).", error: "Multiplicó en vez de dividir", otras: ["Dividió en vez de restar", "Contó un lápiz de más"],
                    arregla: "\(n) lápices son $\(t)", .escribir([Cuenta("1 lápiz: $", uno)]), porque: "Uno cuesta menos que todos: \(t) ÷ \(n) = \(uno).", repaso: 2)
    }

    private static func puntoMalPuesto() -> Reactivo {
        let q = Int.random(in: 2...9)
        return vale("punto", dice: "Escribí el \(q) % con punto y me quedó 0.\(q).", error: "Le faltó un cero", otras: ["Le sobró un cero", "Era \(q).0"],
                    arregla: "el \(q) % con punto", .escribir([Cuenta("\(q) % =", decimal: Double(q) / 100)]), porque: "Son \(q) centésimos: 0.0\(q). El 0.\(q) es el \(q * 10) %.", repaso: 5)
    }

    private static func parteComoPorcentaje() -> Reactivo {
        let total = [20, 25, 50].randomElement()!, parte = (3...9).filter { $0 * $0 != total }.randomElement()!, q = parte * 100 / total
        return vale("parte", dice: "Acerté \(parte) de \(total). Dije que es el \(parte) %.", error: "Creyó que \(parte) aciertos son \(parte) %", otras: ["Dividió al revés", "Contó un acierto de más"],
                    arregla: "\(parte) de \(total)", .escribir([Cuenta("\(parte) de \(total) =", q, "%")]), porque: "\(parte) de \(total) es como \(q) de 100: el \(q) %.", repaso: 6)
    }

    // MARK: Explica

    private static func subeYBaja() -> Pregunta {
        let q = [10, 20, 50].randomElement()!, arriba = 100 + q, quita = arriba * q / 100
        return .explica("sube", dice: "Si algo sube \(q) % y luego baja \(q) %, cuesta lo mismo que al principio.",
                        correcta: "No: el segundo \(q) % se calcula sobre un precio más alto.",
                        otras: ["Sí: lo que sube y lo que baja es lo mismo.", "No: al final cuesta más, porque primero subió."],
                        muestra: nil, porque: "De $100 sube a $\(arriba). El \(q) % de \(arriba) son \(quita): queda en $\(arriba - quita).", repaso: 8)
    }

    private static func masPorcentaje() -> Pregunta {
        let a = [20, 40, 60].randomElement()!
        return .explica("mas", dice: "El 50 % de $\(a) es más que el 20 % de $200, porque 50 es más que 20.",
                        correcta: "No: también depende del total, y 200 es mucho más.",
                        otras: ["Sí: el porcentaje más grande siempre da más dinero.", "No: los dos dan lo mismo, porque son porcentajes."],
                        muestra: v(2, 20, porciento: true), porque: "La mitad de \(a) son $\(a / 2). El 20 % de 200 son $40.", repaso: 3)
    }

    private static func todoCrece() -> Pregunta {
        let edad = Int.random(in: 6...9), alto = 80 + edad * 6
        return .explica("todo", dice: "A los \(edad) años medía \(alto) cm. A los \(edad * 2) voy a medir \(alto * 2) cm.",
                        correcta: "No: la edad y la estatura no son proporcionales.",
                        otras: ["Sí: el doble de años da el doble de estatura.", "No: va a medir lo mismo toda la vida."],
                        muestra: nil, porque: "El doble de años no da el doble de estatura. ¡\(alto * 2) cm sería altísimo!", repaso: 0)
    }
}
