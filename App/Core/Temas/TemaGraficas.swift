import Foundation

extension Clave {
    static let sube = Clave("sube")
    static let empieza = Clave("empieza")
    static let minutos = Clave("minutos")
    static let puntoX = Clave("puntoX")
    static let puntoY = Clave("puntoY")
}

/// 1.º, tema 8. Experimento: una cubeta que se llena y la recta que va dibujando.
struct TemaGraficas: Tema {
    let id = "graficas"
    let nombre = "Gráficas y rectas"
    let lema = "Llena una cubeta y mira la recta que dibuja."
    let controles = [
        Control(clave: .minutos, nombre: "Minutos", rango: 0...4),
        Control(clave: .sube, nombre: "Litros por minuto", rango: 0...3),
        Control(clave: .empieza, nombre: "Agua al empezar", rango: 0...4),
    ]
    let libre = [Clave.minutos: 2, .sube: 2, .empieza: 1]

    /// La recta completa, con la cubeta en el minuto 3.
    static func recta(_ sube: Int, _ empieza: Int, minutos: Int = 3) -> Valores { [.minutos: minutos, .sube: sube, .empieza: empieza] }
    /// Un solo punto en la cuadrícula, sin cubeta.
    static func punto(_ x: Int, _ y: Int) -> Valores { recta(0, 0, minutos: 0).merging([.puntoX: x, .puntoY: y]) { $1 } }

    func resultado(_ v: Valores) -> Double { Double(v[.sube]! * v[.minutos]! + v[.empieza]!) }

    func operacion(_ v: Valores, oculto: Bool) -> String {
        if let x = v[.puntoX], let y = v[.puntoY] { return Punto(x, y).texto }
        return "\(Recta(sube: v[.sube]!, empieza: v[.empieza]!).texto)"
    }

    let clases: [Leccion] = [Leccion.dondeEsta, Leccion.elMapaCompleto, Leccion.deLaTablaALaRecta, Leccion.dosLetras, Leccion.leerUnaGrafica,
                             Leccion.queTanRapidoSube, Leccion.dondeEmpieza, Leccion.esProporcionalONo, Leccion.rectasQueBajan]
    let crecimientos = [9: [0, 2, 5, 6]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []

    let examen = Examen(
        titulo: "El mapa borrado", roto: "Las rectas del mapa se borraron.", reparado: "Mapa completo",
        acciones: ["Dibuja y calcula", "El error de Estela", "La duda de Estela"],
        logro: "ubicas puntos, dibujas rectas y sabes qué dice cada número.",
        arma: armar,
        corrige: { otroDistinto($0 == 0 ? [cambioElOrden, cambioLosNumeros] : [olvidoElSolo, confundioEmpezar, leyoAlReves, sumoAlBajar], de: $1) { $0.clase } },
        explica: { otroDistinto([mismoPunto, ganaSiempre, esProporcional, bajaPositiva], de: $0) { $0.clase } })

    /// Una recta que cabe en la cuadrícula y en la que no se confunden sus dos números.
    private static func otraRecta() -> Recta {
        let sube = Int.random(in: 1...3)
        return Recta(sube: sube, empieza: (1...4).filter { $0 != sube }.randomElement()!)
    }

    /// Dos números distintos, para que cambiar el orden sí importe.
    private static func otroPunto() -> Punto {
        let x = Int.random(in: 1...7)
        return Punto(x, (1...7).filter { $0 != x }.randomElement()!)
    }

    private static func armar(_ aciertos: Int) -> Reactivo {
        if aciertos == 0 {
            switch Int.random(in: 0..<4) {
            case 0:
                // Una recta que baja.
                let baja = Int.random(in: 1...2), r = Recta(sube: -baja, empieza: Int.random(in: 6...9))
                return Reactivo(
                    ejercicio: Ejercicio(instruccion: "Haz la recta que pasa por los puntos", tipo: .recta(r), guia: "Mueve los dos números y comprueba.", casi: "Todavía no.", bien: "¡Correcto!"),
                    porque: "Empieza en \(r.empieza) y en cada paso baja \(baja): \(r.texto).", repaso: 8)
            case 1:
                let p = Punto(-Int.random(in: 1...4), Bool.random() ? Int.random(in: 1...4) : -Int.random(in: 1...4))
                return Reactivo(
                    ejercicio: Ejercicio(instruccion: "Toca el punto \(p.texto)", tipo: .plano(Plano(rango: Plano.completo, puntos: [p])), guia: "Primero de lado; luego, arriba o abajo.", casi: "Todavía no.", bien: "¡Correcto!"),
                    porque: "\(-p.x) a la izquierda y \(abs(p.y)) hacia \(p.y > 0 ? "arriba" : "abajo").", repaso: 1)
            case 2:
                let r = otraRecta()
                return Reactivo(
                    ejercicio: Ejercicio(instruccion: "Haz la recta que pasa por los puntos", tipo: .recta(r), guia: "Mueve los dos números y comprueba.", casi: "Todavía no.", bien: "¡Correcto!"),
                    porque: "Empieza en \(r.empieza) y en cada paso sube \(r.sube): \(r.texto).", repaso: 6)
            default: break
            }
            let r = Recta(sube: .random(in: 1...2), empieza: .random(in: 1...2)), xs = [0, 1, 3]
            return Reactivo(
                ejercicio: Ejercicio(instruccion: "Toca los puntos de \(r.texto)", tipo: .plano(Plano(puntos: xs.map { Punto($0, r.y($0)) }, tabla: true)), guia: "Primero 𝒙, luego y.", casi: "Todavía no.", bien: "¡Correcto!"),
                porque: "Los puntos son \(xs.map { Punto($0, r.y($0)).texto }.joined(separator: ", ")).", repaso: 3)
        }
        let r = Recta(sube: .random(in: 2...6), empieza: .random(in: 7...10)), x = Int.random(in: 3...6)
        return Reactivo(
            ejercicio: Ejercicio(instruccion: "Lee la regla: \(r.texto)", tipo: .escribir([Cuenta("Empieza en:", r.empieza), Cuenta("Si 𝒙 = \(x), y =", r.y(x))]), guia: "Un número va con la 𝒙 y el otro va solo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: "El \(r.empieza) va solo: ahí empieza. Y \(r.sube) × \(x) + \(r.empieza) = \(r.y(x)).", repaso: 6)
    }

    // MARK: Corrige

    private static func vale(_ clase: String, dice: String, dibujo: Valores? = nil, error: String, otras: [String], arregla: String, _ arreglo: Ejercicio.Tipo, porque: String, repaso: Int) -> Reactivo {
        Reactivo(
            clase: clase,
            ejercicio: Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: dice, dibujo: dibujo.map { ("graficas", $0) }, error: error, otras: otras, arregla: "Arréglalo: \(arregla)", arreglo,
                guia: dibujo == nil ? "¡Eso fue! Escribe el resultado correcto." : "¡Eso fue! Ahora hazlo bien.")),
                guia: "Solo hay un error. Tócalo.", casi: "Todavía no.", bien: "¡Correcto!"),
            porque: porque, repaso: repaso)
    }

    private static func cambioElOrden() -> Reactivo {
        let p = otroPunto()
        return vale("orden", dice: "Me pidieron el punto \(p.texto) y toqué este.", dibujo: punto(p.y, p.x), error: "Cambió el orden de los números", otras: ["Contó un lugar de más", "Se fue hacia la izquierda"],
                    arregla: "toca el \(p.texto)", .plano(Plano(puntos: [p])), porque: "Primero \(p.x) a la derecha y luego \(p.y) hacia arriba.", repaso: 0)
    }

    private static func cambioLosNumeros() -> Reactivo {
        let par = [(1, 2), (1, 3), (2, 1), (2, 3), (3, 1), (3, 2)].randomElement()!, r = Recta(sube: par.0, empieza: par.1)
        return vale("numeros", dice: "Dibujé \(r.texto) y me quedó así.", dibujo: recta(r.empieza, r.sube), error: "Cambió los dos números", otras: ["Se le olvidó el \(r.empieza)", "La dibujó acostada"],
                    arregla: r.texto, .recta(r), porque: "El \(r.empieza) dice dónde empieza, y sube \(r.sube) en cada paso.", repaso: 6)
    }

    private static func olvidoElSolo() -> Reactivo {
        let r = otraRecta(), x = Int.random(in: 4...8)
        return vale("solo", dice: "En \(r.texto), con 𝒙 = \(x), me salió y = \(r.sube * x).", error: "Se le olvidó sumar el \(r.empieza)", otras: ["Cambió los dos números", "Sumó dos veces el \(r.empieza)"],
                    arregla: r.texto, .escribir([Cuenta("Si 𝒙 = \(x), y =", r.y(x))]), porque: "\(r.sube) × \(x) = \(r.sube * x), y falta sumar \(r.empieza): \(r.y(x)).", repaso: 6)
    }

    private static func confundioEmpezar() -> Reactivo {
        let sube = Int.random(in: 2...6), r = Recta(sube: sube, empieza: (1...9).filter { $0 != sube }.randomElement()!)
        return vale("empezar", dice: "Dije que la recta \(r.texto) empieza en \(r.sube).", error: "Dijo lo que sube, no dónde empieza", otras: ["Sumó los dos números", "Leyó la recta al revés"],
                    arregla: r.texto, .escribir([Cuenta("Empieza en:", r.empieza)]), porque: "El \(r.sube) va con la 𝒙: es lo que sube. Empieza en el que va solo: \(r.empieza).", repaso: 6)
    }

    private static func leyoAlReves() -> Reactivo {
        let x = Int.random(in: 1...7), p = Punto(x, (1...7).filter { $0 != x && $0 != x + 1 }.randomElement()!)
        return vale("alreves", dice: "En el punto \(p.texto) dije que 𝒙 vale \(p.y).", error: "Leyó el segundo número", otras: ["Sumó los dos números", "Contó un lugar de más"],
                    arregla: "el punto \(p.texto)", .escribir([Cuenta("𝒙 =", p.x), Cuenta("y =", p.y)]), porque: "Primero va la 𝒙, que es \(p.x), y luego la y, que es \(p.y).", repaso: 0)
    }

    private static func sumoAlBajar() -> Reactivo {
        let k = Int.random(in: 2...4), x = Int.random(in: 2...4), b = k * x + Int.random(in: 1...8)
        return vale("bajar", dice: "En y = \(b) − \(k)𝒙, con 𝒙 = \(x), me salió y = \(b + k * x).", error: "Sumó en vez de restar", otras: ["Cambió los dos números", "Se le olvidó el \(b)"],
                    arregla: "y = \(b) − \(k)𝒙", .escribir([Cuenta("Si 𝒙 = \(x), y =", b - k * x)]), porque: "\(k) × \(x) = \(k * x), y se quita: \(b) − \(k * x) = \(b - k * x).", repaso: 8)
    }

    // MARK: Explica

    private static func mismoPunto() -> Pregunta {
        let p = otroPunto()
        return .explica("mismo", dice: "\(p.texto) y \(Punto(p.y, p.x).texto) son el mismo punto, porque tienen los mismos números.",
                        correcta: "No: el primer número es a la derecha y el segundo, hacia arriba.",
                        otras: ["Sí: el orden de los números no importa.", "No: uno de los dos no existe."],
                        muestra: punto(p.x, p.y), porque: "\(p.texto) está \(p.x) a la derecha y \(p.y) arriba. El otro va al revés.", repaso: 0)
    }

    private static func ganaSiempre() -> Pregunta {
        .explica("gana", dice: "La recta que empieza más arriba es la que sube más rápido.",
                 correcta: "No: empezar arriba y subir rápido son cosas distintas.",
                 otras: ["Sí: si ya va ganando, siempre va a ganar.", "No: la que empieza más abajo siempre sube más rápido."],
                 muestra: recta(1, 4), porque: "y = 𝒙 + 4 empieza en 4, pero solo sube 1 en cada paso. y = 3𝒙 la alcanza.", repaso: 6)
    }

    private static func esProporcional() -> Pregunta {
        let r = Recta(sube: .random(in: 1...3), empieza: .random(in: 1...4))
        return .explica("proporcional", dice: "\(r.texto) es proporcional, porque su gráfica es una recta.",
                        correcta: "No: también tendría que pasar por el cero.",
                        otras: ["Sí: todas las rectas son proporcionales.", "No: las rectas nunca son proporcionales."],
                        muestra: recta(r.sube, r.empieza), porque: "Empieza en \(r.empieza), no en cero. Por eso el doble de 𝒙 no da el doble de y.", repaso: 7)
    }

    private static func bajaPositiva() -> Pregunta {
        let k = Int.random(in: 2...4), b = Int.random(in: 6...9)
        return .explica("pendiente", dice: "La recta y = \(b) − \(k)𝒙 tiene pendiente \(k), porque lleva un \(k) junto a la 𝒙.",
                        correcta: "No: en cada paso baja \(k), así que su pendiente es −\(k).",
                        otras: ["Sí: el signo no cuenta en la pendiente.", "No: su pendiente es \(b), porque ahí empieza."],
                        muestra: nil, porque: "Empieza en \(b), y con 𝒙 = 1 ya va en \(b - k). Si baja, la pendiente es negativa.", repaso: 8)
    }
}
