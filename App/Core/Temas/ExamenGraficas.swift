import Foundation

/// El examen de Gráficas y rectas. Aquí el plano no es una ayuda: leerlo y usarlo es el tema.
extension TemaGraficas {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "ubicas puntos, lees gráficas y sabes qué dice cada número de una recta.",
        lugares: [
            .init(.resuelve, [ubicar]),
            .init(.resuelve, [sacarLaY]),
            .init(.resuelve, [armarLaRecta]),
            .init(.resuelve, [rectaQueBaja]),
            .init(.usalo, [llave, sueldo, bicicleta]),
            .init(.usalo, [leerTanque, leerPlanta, leerPaseo]),
            .init(.usalo, [carrera, ahorros, llaves]),
            .init(.usalo, [copias, fruta, telefonos]),
            .init(.ayuda, [olvidoElSolo, confundioEmpezar, leyoAlReves, sumoAlBajar]),
            .init(.ayuda, [mismoPuntoFalso, ganaSiempreFalso, todaRectaFalso, cualquierEquisCierto, bajaCierto, izquierdaCierto]),
        ])

    private static func tocar(_ tipo: String, de contexto: String = "", _ situacion: String, _ pregunta: String, _ plano: Plano, porque: String, clase: Int, muestra: Valores? = nil) -> Planteo {
        Planteo(tipo: tipo, contexto: contexto, situacion: situacion, ejercicio: Planteo.ejercicio(pregunta, .plano(plano)), porque: porque, clase: clase, muestra: muestra)
    }

    // MARK: Resuelve

    private static func ubicar() -> Planteo {
        let x = Int.random(in: 1...4), y = (1...4).filter { $0 != x }.randomElement()!, signos = [(-1, 1), (1, -1), (-1, -1)].randomElement()!, p = Punto(x * signos.0, y * signos.1)
        return tocar("ubicar", "", "Toca el punto \(p.texto)", Plano(rango: Plano.completo, puntos: [p]),
                     porque: "Primero de lado: \(x) a la \(p.x < 0 ? "izquierda" : "derecha"). Luego \(y) hacia \(p.y < 0 ? "abajo" : "arriba").", clase: 1)
    }

    private static func sacarLaY() -> Planteo {
        let k = Int.random(in: 2...9), b = Int.random(in: 1...12), x = (3...10).filter { $0 != k }.randomElement()!
        return .escribe("sacar", "\(Recta(sube: k, empieza: b).texto)", "Si 𝒙 = \(x), ¿cuánto vale y?", Cuenta("y =", k * x + b), porque: "Pon \(x) en lugar de la 𝒙: \(k)(\(x)) + \(b) = \(k * x + b).", clase: 3)
    }

    private static func armarLaRecta() -> Planteo {
        let sube = Int.random(in: 1...3), r = Recta(sube: sube, empieza: (1...4).filter { $0 != sube }.randomElement()!)
        return Planteo(tipo: "armar", ejercicio: Planteo.ejercicio("Haz la recta que pasa por los puntos", .recta(r)),
                       porque: "Empieza en \(r.empieza), y en cada paso sube \(r.sube): \(r.texto).", clase: 6, muestra: recta(r.sube, r.empieza))
    }

    private static func rectaQueBaja() -> Planteo {
        let k = Int.random(in: 2...6), x = (3...8).filter { $0 != k }.randomElement()!, b = k * x + Int.random(in: -6...12)
        return .escribe("baja", "y = \(b) − \(k)𝒙", "Si 𝒙 = \(x), ¿cuánto vale y?", Cuenta("y =", b - k * x), porque: "Primero \(k)(\(x)) = \(k * x), y eso se quita: \(b) − \(k * x) = \(num(b - k * x)).", clase: 8)
    }

    // MARK: Úsalo

    /// Qué punto de la gráfica corresponde a lo que se cuenta.
    private static func pareja(_ tipo: String, de contexto: String, _ x: Int, _ k: Int, _ situacion: String, _ pregunta: String, porque: String) -> Planteo {
        .elige(tipo, de: contexto, situacion, pregunta, [Punto(x, k * x).texto, Punto(k * x, x).texto, Punto(x, k + x).texto], porque: "\(porque) \(k)(\(x)) = \(k * x). Primero va la 𝒙: \(Punto(x, k * x).texto).", clase: 2)
    }

    private static func llave() -> Planteo {
        let k = Int.random(in: 4...9), x = (3...6).filter { $0 != k }.randomElement()!
        return pareja("llave", de: "agua", x, k, "Una llave echa \(k) litros por minuto. En 𝒙 van los minutos y en y, los litros.", "¿Qué punto va para \(x) minutos?", porque: "En \(x) minutos salen")
    }

    private static func sueldo() -> Planteo {
        let k = Int.random(in: 4...8) * 10, x = Int.random(in: 3...6)
        return pareja("sueldo", de: "dinero", x, k, "Te pagan \(k) pesos por hora. En 𝒙 van las horas y en y, los pesos.", "¿Qué punto va para \(x) horas?", porque: "Por \(x) horas te pagan")
    }

    private static func bicicleta() -> Planteo {
        let k = Int.random(in: 10...18), x = Int.random(in: 2...5)
        return pareja("bicicleta", de: "carrera", x, k, "En bici avanzas \(k) kilómetros por hora. En 𝒙 van las horas y en y, los kilómetros.", "¿Qué punto va para \(x) horas?", porque: "En \(x) horas avanzas")
    }

    /// Una gráfica ya dibujada: se toca el punto que contesta.
    private static func leer(_ tipo: String, de contexto: String, sube: Bool, _ situacion: String, _ pregunta: (Int) -> String, porque: (Int, Int) -> String) -> Planteo {
        let salto = Int.random(in: 1...2), camino: [Punto]
        if sube {
            let b = Int.random(in: 0...2)
            camino = [Punto(0, b), Punto(2, b + 2 * salto), Punto(4, b + 2 * salto), Punto(6, b + 2 * salto + 2)]
        } else {
            camino = [Punto(0, 8), Punto(2, 8 - 2 * salto), Punto(4, 8 - 2 * salto), Punto(6, 8 - 2 * salto - 2)]
        }
        let p = camino[[1, 3].randomElement()!]
        return tocar(tipo, de: contexto, situacion, pregunta(p.x), Plano(puntos: [p], camino: camino), porque: porque(p.x, p.y), clase: 4)
    }

    private static func leerTanque() -> Planteo {
        leer("tanque", de: "agua", sube: false, "La gráfica dice cuántos litros quedan en un tanque: abajo van las horas.", { "Toca cuánta agua queda después de \($0) horas" }, porque: { "Busca el \($0) abajo, sube hasta la línea y lee a un lado: quedan \($1) litros." })
    }

    private static func leerPlanta() -> Planteo {
        leer("planta", de: "plantas", sube: true, "La gráfica dice cuántos centímetros mide una planta: abajo van las semanas.", { "Toca cuánto mide después de \($0) semanas" }, porque: { "Busca el \($0) abajo, sube hasta la línea y lee a un lado: mide \($1) centímetros." })
    }

    private static func leerPaseo() -> Planteo {
        leer("paseo", de: "carrera", sube: true, "La gráfica dice a cuántos kilómetros de su casa va Ana: abajo van las horas.", { "Toca qué tan lejos va después de \($0) horas" }, porque: { "Busca el \($0) abajo, sube hasta la línea y lee a un lado: va a \($1) kilómetros." })
    }

    /// Tres reglas: la que sube más rápido no es la que empieza más arriba.
    private static func masRapido(_ tipo: String, de contexto: String, _ situacion: ([String], [String]) -> String, _ pregunta: String) -> Planteo {
        let k = Array((2...8).shuffled().prefix(3)).sorted(by: >), b = [Int.random(in: 1...4), Int.random(in: 12...18), Int.random(in: 6...10)], orden = [0, 1, 2].shuffled()
        let n = ["Ana", "Beto", "Lupe", "Memo", "Tere"].shuffled(), gana = orden.firstIndex(of: 0)!
        return .elige(tipo, de: contexto, situacion(n, orden.map { Recta(sube: k[$0], empieza: b[$0]).texto }), pregunta, [n[gana]] + (0..<3).filter { $0 != gana }.map { n[$0] },
                      porque: "El número junto a la 𝒙 dice cuánto sube en cada paso. El más grande es \(k[0]). El otro solo dice dónde empieza.", clase: 5)
    }

    private static func carrera() -> Planteo { masRapido("carrera", de: "carrera", { "Metros en 𝒙 segundos. \($0[0]):\u{A0}\($1[0]). \($0[1]):\u{A0}\($1[1]). \($0[2]):\u{A0}\($1[2])." }, "¿Quién va más rápido?") }
    private static func ahorros() -> Planteo { masRapido("ahorros", de: "dinero", { "Pesos ahorrados en 𝒙 días. \($0[0]):\u{A0}\($1[0]). \($0[1]):\u{A0}\($1[1]). \($0[2]):\u{A0}\($1[2])." }, "¿Quién ahorra más cada día?") }
    private static func llaves() -> Planteo { masRapido("llaves", de: "agua", { "Litros en 𝒙 minutos. Cubeta de \($0[0]):\u{A0}\($1[0]). De \($0[1]):\u{A0}\($1[1]). De \($0[2]):\u{A0}\($1[2])." }, "¿Qué cubeta se llena más rápido?") }

    /// Tres reglas y solo una pasa por el cero.
    private static func proporcional(_ tipo: String, de contexto: String, _ que: String, _ pregunta: String) -> Planteo {
        let k = Array((2...6).shuffled().prefix(3)), b = [0, Int.random(in: 2...9), Int.random(in: 10...20)], orden = [0, 1, 2].shuffled(), letras = ["A", "B", "C"], r = orden.map { Recta(sube: k[$0], empieza: b[$0]).texto }, gana = orden.firstIndex(of: 0)!
        return .elige(tipo, de: contexto, "\(que) A:\u{A0}\(r[0]). B:\u{A0}\(r[1]). C:\u{A0}\(r[2]).", pregunta, ["En la \(letras[gana])"] + (0..<3).filter { $0 != gana }.map { "En la \(letras[$0])" },
                      porque: "\(r[gana]) empieza en 0: es proporcional. Las otras cobran algo aparte, y eso no se duplica.", clase: 7)
    }

    private static func copias() -> Planteo { proporcional("copias", de: "escuela", "Lo que pagas por 𝒙 copias en tres papelerías.", "¿En cuál el doble de copias cuesta el doble?") }
    private static func fruta() -> Planteo { proporcional("fruta", de: "comida", "Lo que pagas por 𝒙 kilos de fruta, con envío, en tres tiendas.", "¿En cuál el doble de kilos cuesta el doble?") }
    private static func telefonos() -> Planteo { proporcional("telefonos", de: "telefono", "Lo que pagas por 𝒙 minutos en tres compañías.", "¿En cuál el doble de minutos cuesta el doble?") }

    // MARK: Ayuda a Estela

    private static func olvidoElSolo() -> Planteo {
        let k = Int.random(in: 2...6), x = (2...8).filter { $0 != k }.randomElement()!, b = (1...9).filter { $0 != k && $0 * x + k != k * x }.randomElement()!, r = Recta(sube: k, empieza: b)
        return .corrige("solo", "En \(r.texto), con 𝒙 = \(x), me salió y = \(k * x).", error: "Se le olvidó sumar el \(b)", otras: ["Cambió los dos números", "Sumó dos veces el \(b)"],
                        arregla: r.texto, Cuenta("Si 𝒙 = \(x), y =", r.y(x)), porque: "Falta el número que va solo: \(k)(\(x)) + \(b) = \(r.y(x)).", clase: 3)
    }

    private static func confundioEmpezar() -> Planteo {
        let k = Int.random(in: 1...3) + 1, b = (0...4).filter { $0 != k && $0 > 0 }.randomElement()!, r = Recta(sube: k, empieza: b)
        return .corrige("empezar", "Dije que la recta \(r.texto) empieza en \(k).", error: "Dijo lo que sube, no dónde empieza", otras: ["Sumó los dos números", "Leyó la recta al revés"],
                        arregla: r.texto, Cuenta("Empieza en:", b), porque: "Con 𝒙 = 0, \(k)(0) + \(b) = \(b): ahí empieza. El \(k) es lo que sube en cada paso.", clase: 6, muestra: k <= 3 ? recta(k, b) : nil)
    }

    private static func leyoAlReves() -> Planteo {
        let x = Int.random(in: 1...7), p = Punto(x, (1...7).filter { abs($0 - x) > 1 }.randomElement()!)
        return .corrige("al reves", "En el punto \(p.texto) dije que 𝒙 vale \(p.y).", error: "Leyó el segundo número", otras: ["Sumó los dos números", "Contó un lugar de más"],
                        arregla: "el punto \(p.texto)", Cuenta("𝒙 =", p.x), porque: "El primer número es la 𝒙: \(p.x) a la derecha. El segundo es la y: \(p.y) hacia arriba.", clase: 0, muestra: punto(p.x, p.y))
    }

    private static func sumoAlBajar() -> Planteo {
        let k = Int.random(in: 2...5), x = (2...6).filter { $0 != k }.randomElement()!, b = k * x + Int.random(in: 1...9)
        return .corrige("bajar", "En y = \(b) − \(k)𝒙, con 𝒙 = \(x), me salió y = \(b + k * x).", error: "Sumó en vez de restar", otras: ["Cambió los dos números", "Se le olvidó el \(b)"],
                        arregla: "y = \(b) − \(k)𝒙", Cuenta("Si 𝒙 = \(x), y =", b - k * x), porque: "Primero \(k)(\(x)) = \(k * x), y eso se quita: \(b) − \(k * x) = \(b - k * x).", clase: 8)
    }

    private static func mismoPuntoFalso() -> Planteo {
        let x = Int.random(in: 1...6), p = Punto(x, (1...6).filter { $0 != x }.randomElement()!)
        return .razon("mismo", "\(p.texto) y \(Punto(p.y, p.x).texto) son el mismo punto.", cierto: false, motivo: "El primer número va de lado.", otros: ["Tienen los mismos números.", "Los dos están lejos del cero."],
                      porque: "\(p.texto) está \(p.x) a la derecha y \(p.y) arriba. El otro está \(p.y) a la derecha y \(p.x) arriba.", clase: 0, muestra: punto(p.x, p.y))
    }

    private static func ganaSiempreFalso() -> Planteo {
        .razon("gana", "La recta que empieza más arriba es la que sube más rápido.", cierto: false, motivo: "Empezar y subir son cosas distintas.", otros: ["Siempre va ganando la de arriba.", "Todas las rectas suben igual."],
               porque: "y = 𝒙 + 4 empieza en 4, pero sube de 1 en 1. En cambio, y = 3𝒙 empieza en 0 y sube de 3 en 3.", clase: 5, muestra: recta(1, 4))
    }

    private static func todaRectaFalso() -> Planteo {
        let r = Recta(sube: .random(in: 1...3), empieza: .random(in: 1...4))
        return .razon("recta", "\(r.texto) es proporcional, porque su gráfica es recta.", cierto: false, motivo: "No pasa por el cero.", otros: ["Toda recta es proporcional.", "Ninguna recta es proporcional."],
                      porque: "Empieza en \(r.empieza). Para ser proporcional, además de recta tiene que pasar por el cero.", clase: 7, muestra: recta(r.sube, r.empieza))
    }

    private static func cualquierEquisCierto() -> Planteo {
        let r = Recta(sube: .random(in: 2...5), empieza: .random(in: 1...9))
        return .razon("cualquiera", "En \(r.texto), la 𝒙 puede valer 100.", cierto: true, motivo: "Tú escoges cuánto vale la 𝒙.", otros: ["La 𝒙 siempre vale 100.", "La y siempre vale lo mismo."],
                      porque: "Con dos letras, tú escoges la 𝒙 y la regla te da la y: \(r.sube)(100) + \(r.empieza) = \(r.y(100)).", clase: 3)
    }

    private static func bajaCierto() -> Planteo {
        let k = Int.random(in: 2...5), b = Int.random(in: 11...20)
        return .razon("baja bien", "La recta y = \(b) − \(k)𝒙 va hacia abajo.", cierto: true, motivo: "En cada paso se quitan \(k).", otros: ["Porque el \(b) es muy grande.", "Todas las rectas bajan."],
                      porque: "Con 𝒙 = 1, \(b) − \(k) = \(b - k). Con 𝒙 = 2, ya va en \(b - 2 * k). Su pendiente es −\(k).", clase: 8)
    }

    private static func izquierdaCierto() -> Planteo {
        let p = Punto(-Int.random(in: 2...8), Int.random(in: 1...8))
        return .razon("izquierda", "El punto \(p.texto) está a la izquierda del cero.", cierto: true, motivo: "Su primer número es negativo.", otros: ["Su segundo número es positivo.", "Todos los puntos están ahí."],
                      porque: "El primer número va de lado: \(num(p.x)) son \(-p.x) a la izquierda. El segundo dice \(p.y) hacia arriba.", clase: 1)
    }
}
