import Foundation

/// El examen de Ángulos y trazos. Leer un dibujo es parte del tema, así que aquí sí hay figuras; los trazos se preguntan sin hacerlos.
extension TemaAngulos {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "mides ángulos, sacas unos de otros y sabes qué hace cada trazo.",
        lugares: [
            .init(.resuelve, [medir]),
            .init(.resuelve, [complemento, suplemento, enLinea]),
            .init(.resuelve, [cruce]),
            .init(.resuelve, [mitad, completo]),
            .init(.usalo, [reloj, puerta, asiento, patineta]),
            .init(.usalo, [poste, pozo, puente]),
            .init(.usalo, [carretera, rio, barda]),
            .init(.usalo, [vias, renglones, estante]),
            .init(.ayuda, [copiaMovida, dosCopias, dobleAbertura]),
            .init(.ayuda, [copiaGiradaCierto, copiaMideIgualCierto, ladosLargosFalso, hayQueMedirFalso]),
        ],
        // Los nombres con letras, como ∠ABC, se leen en varias preguntas.
        sinPregunta: [0, 3])

    private static func sobre(_ tipo: String, _ lamina: Lamina, _ pregunta: String, _ cuenta: Cuenta, porque: String, clase: Int) -> Planteo {
        Planteo(tipo: tipo, ejercicio: Planteo.ejercicio(pregunta, .mira(lamina, .escribir([cuenta]))), porque: porque, clase: clase)
    }

    /// Una medida que no se saca de inmediato: no termina en 0 ni en 5.
    private static func medida(_ rango: ClosedRange<Int>) -> Int { rango.filter { !$0.isMultiple(of: 5) }.randomElement()! }

    // MARK: Resuelve

    private static func medir() -> Planteo {
        let g = Array(stride(from: 20, through: 160, by: 10)).filter { $0 != 90 }.randomElement()!, izquierda = Bool.random()
        return sobre("medir", .medir(Double(g), desdeIzquierda: izquierda), "¿Cuánto mide este ángulo?", Cuenta("Mide", g, "°"),
                     porque: "Un lado está en el 0 de la \(izquierda ? "izquierda" : "derecha"): sigue la fila \(izquierda ? "rosa" : "amarilla"). Mide \(g)°, y es \(g < 90 ? "agudo" : "obtuso").", clase: 2)
    }

    private static func complemento() -> Planteo {
        let g = medida(11...79)
        return .escribe("complemento", "Un ángulo mide \(g)°.", "¿Cuánto mide su complemento?", Cuenta("Mide", 90 - g, "°"), porque: "Los complementarios juntan 90°, como una esquina: 90 − \(g) = \(90 - g).", clase: 4).con(.resuelta(g, de: 90))
    }

    private static func suplemento() -> Planteo {
        let g = medida(21...159)
        return .escribe("suplemento", "Un ángulo mide \(g)°.", "¿Cuánto mide su suplemento?", Cuenta("Mide", 180 - g, "°"), porque: "Los suplementarios juntan 180°, como una línea: 180 − \(g) = \(180 - g).", clase: 4).con(.resuelta(g, de: 180))
    }

    private static func enLinea() -> Planteo {
        let g = medida(31...149)
        return sobre("en linea", .partida(g, de: 180), "¿Cuánto mide el otro ángulo?", Cuenta("Mide", 180 - g, "°"), porque: "Los dos hacen una línea, y una línea mide 180°: 180 − \(g) = \(180 - g).", clase: 4)
    }

    private static func cruce() -> Planteo {
        let g = medida(31...149), cual = Int.random(in: 0...2), r = cual == 1 ? g : 180 - g
        return sobre("cruce", .cruce(g, (0..<3).map { $0 == cual ? "¿?" : "" }), "¿Cuánto mide el que falta?", Cuenta("Mide", r, "°"),
                     porque: cual == 1 ? "Está enfrente del de \(g)°: son opuestos por el vértice y miden igual, \(g)°." : "Está junto al de \(g)° y entre los dos hacen una línea: 180 − \(g) = \(180 - g).", clase: 5)
    }

    private static func mitad() -> Planteo {
        let m = medida(12...84)
        return .escribe("mitad", "∠ABC mide \(2 * m)° y le trazas su bisectriz.", "¿Cuánto mide cada parte?", Cuenta("Mide", m, "°"), porque: "La bisectriz lo parte en dos iguales: \(2 * m) ÷ 2 = \(m).", clase: 8).con(.bisectriz(m))
    }

    private static func completo() -> Planteo {
        let m = medida(12...84)
        return .escribe("completo", "La bisectriz de ∠PQR deja dos partes de \(m)°.", "¿Cuánto mide ∠PQR?", Cuenta("Mide", 2 * m, "°"), porque: "Son dos partes iguales: \(m) + \(m) = \(2 * m).", clase: 8).con(.bisectriz(m))
    }

    // MARK: Úsalo

    private static func reloj() -> Planteo {
        let (minutos, g, parte) = [(15, 90, "un cuarto de vuelta: 360 ÷ 4 = 90"), (30, 180, "media vuelta: 360 ÷ 2 = 180")].randomElement()!
        return .escribe("reloj", de: "tiempo", "La manecilla larga del reloj avanza \(minutos) minutos.", "¿Cuántos grados gira?", Cuenta("Gira", g, "°"), porque: "En una hora da la vuelta completa. En \(minutos) minutos da \(parte).", clase: 1)
    }

    private static func patineta() -> Planteo {
        let (dice, g, cuenta) = [("media vuelta", 180, "360 ÷ 2 = 180"), ("una vuelta completa", 360, "360°")].randomElement()!
        return .escribe("patineta", de: "deporte", "Ana salta en su patineta y da \(dice) en el aire.", "¿Cuántos grados giró?", Cuenta("Giró", g, "°"), porque: "La vuelta completa son 360°. Ana dio \(dice): \(cuenta).", clase: 1)
    }

    private static func clasifica(_ tipo: String, de contexto: String, _ g: Int, _ situacion: String, _ pregunta: String) -> Planteo {
        let nombres = g < 90 ? ["Agudo", "Obtuso", "Recto"] : ["Obtuso", "Agudo", "Recto"]
        return .elige(tipo, de: contexto, situacion, pregunta, nombres, porque: "Un ángulo recto mide 90°. \(g)° es \(g < 90 ? "menos: es agudo" : "más: es obtuso").", clase: 1)
    }

    private static func puerta() -> Planteo {
        let g = [35, 50, 65, 110, 125, 140].randomElement()!
        return clasifica("puerta", de: "casa", g, "Abres una puerta \(g)°.", "¿Qué tipo de ángulo es?")
    }

    private static func asiento() -> Planteo {
        let g = [105, 115, 120, 130].randomElement()!
        return clasifica("asiento", de: "viaje", g, "En el camión, el respaldo y el asiento forman \(g)°.", "¿Qué tipo de ángulo es?")
    }

    private static func poste() -> Planteo {
        let m = Int.random(in: 12...48)
        return .escribe("poste", de: "calle", "Dos casas están a \(2 * m) metros. Ponen un poste justo a la mitad.", "¿A cuánto queda de cada casa?", Cuenta("", m, " metros"), porque: "El punto medio parte la distancia en dos iguales: \(2 * m) ÷ 2 = \(m).", clase: 7)
    }

    private static func pozo() -> Planteo {
        .elige("pozo", de: "pueblo", "Un pozo debe quedar igual de lejos de los pueblos A y B.", "¿Dónde lo pueden hacer?", ["En la mediatriz de AB", "En el pueblo A", "En cualquier lugar"],
               porque: "Todos los puntos de la mediatriz están igual de lejos de A que de B.", clase: 7).con(.mediatriz)
    }

    private static func puente() -> Planteo {
        .elige("puente", de: "rio", "En un mapa quieres hallar la mitad exacta entre dos islas, sin medir.", "¿Qué trazas con el compás?", ["La mediatriz", "La bisectriz", "Una paralela"],
               porque: "La mediatriz corta el segmento justo en su punto medio. La bisectriz es para ángulos.", clase: 7).con(.mediatriz)
    }

    /// Tres caminos a una recta: el que llega a 90° es la distancia.
    private static func distancia(_ tipo: String, de contexto: String, _ corto: Int, _ situacion: (Int, Int, Int) -> String, _ pregunta: String) -> Planteo {
        let b = corto + Int.random(in: 6...14), c = b + Int.random(in: 6...14)
        return .elige(tipo, de: contexto, situacion(corto, b, c), pregunta, ["\(corto) metros", "\(b) metros", "\(c) metros"], porque: "La distancia a una recta se mide por la perpendicular, a 90°. Es el camino más corto: \(corto) metros.", clase: 10)
    }

    private static func carretera() -> Planteo {
        distancia("carretera", de: "viaje", .random(in: 40...90), { a, b, c in "A la carretera llegan tres caminos: \(b), \(a) y \(c) metros. El de \(a) llega a 90°." }, "¿A qué distancia está la carretera?")
    }

    private static func rio() -> Planteo {
        let a = Int.random(in: 20...60), b = a + Int.random(in: 6...15)
        return .elige("rio", de: "rio", "Una manguera va derecho al río, a 90°, y mide \(a) metros. Otra va chueca y mide \(b).", "¿A qué distancia está el río?", ["\(a) metros", "\(b) metros", "\(b - a) metros"],
                      porque: "La distancia es lo que mide la perpendicular, la que llega a 90°: \(a) metros.", clase: 10)
    }

    private static func barda() -> Planteo {
        .elige("barda", de: "deporte", "Quieres llegar a la barda de la cancha caminando lo menos posible.", "¿Cómo caminas?", ["Derecho, a 90° de la barda", "Hacia la esquina", "Junto a la barda"],
               porque: "El camino más corto a una recta es la perpendicular: la que llega a 90°.", clase: 10)
    }

    /// En las paralelas la separación no cambia.
    private static func separacion(_ tipo: String, de contexto: String, _ n: Int, _ unidad: String, _ situacion: String, _ pregunta: String) -> Planteo {
        .escribe(tipo, de: contexto, situacion, pregunta, Cuenta("", n, " \(unidad)"), porque: "Las paralelas siempre están a la misma distancia: \(n) \(unidad) en cualquier lugar.", clase: 11)
    }

    private static func vias() -> Planteo {
        let n = [144, 100, 107].randomElement()!
        return separacion("vias", de: "viaje", n, "centímetros", "Los dos rieles del tren son paralelos. Aquí están a \(n) centímetros.", "¿A cuánto están un kilómetro después?")
    }

    private static func renglones() -> Planteo {
        let n = Int.random(in: 6...9)
        return separacion("renglones", de: "escuela", n, "milímetros", "Dos renglones de tu libreta son paralelos. A la izquierda están a \(n) milímetros.", "¿A cuánto están a la derecha?")
    }

    private static func estante() -> Planteo {
        let n = Int.random(in: 25...40)
        return .elige("estante", de: "casa", "Dos tablas están a \(n) centímetros de un lado y a \(n - 2) del otro.", "¿Son paralelas?", ["No, se van acercando", "Sí, porque no se tocan", "Sí, porque son derechas"],
                      porque: "En las paralelas la distancia no cambia. Aquí baja de \(n) a \(n - 2): si siguieran, se tocarían.", clase: 11)
    }

    // MARK: Ayuda a Estela

    private static func copiaMovida() -> Planteo {
        let n = Int.random(in: 6...12), m = n + [1, 2].randomElement()!
        return .corrige("copia", "Copié un segmento de \(n) cm con el compás y me salió de \(m).", error: "Movió la abertura del compás", otras: ["Lo copió dos veces", "Multiplicó la medida"],
                        arregla: "la copia", Cuenta("Debe medir", n, " cm"), porque: "Si el compás no se mueve, guarda la medida: la copia mide lo mismo, \(n) cm.", clase: 6)
    }

    private static func dosCopias() -> Planteo {
        let n = Int.random(in: 4...12)
        return .corrige("dos copias", "Copié AB dos veces seguidas. AB mide \(n) cm y dije: \(n) cm.", error: "Contó una sola copia", otras: ["Midió la mitad", "Contó tres copias"],
                        arregla: "las dos copias", Cuenta("Miden", 2 * n, " cm"), porque: "Son dos copias, una detrás de otra: \(n) + \(n) = \(2 * n).", clase: 6)
    }

    private static func dobleAbertura() -> Planteo {
        let n = Int.random(in: 3...9)
        return .corrige("doble", "Abrí el compás \(n) cm y dije: hay \(2 * n) del centro al círculo.", error: "Contó la abertura dos veces", otras: ["Contó la mitad", "Contó un centímetro de más"],
                        arregla: "del centro al círculo", Cuenta("Hay", n, " cm"), porque: "Todo el círculo está a la misma distancia del centro: lo que abriste el compás, \(n) cm.", clase: 6)
    }

    private static func copiaGiradaCierto() -> Planteo {
        .razon("girada", "Dos ángulos congruentes pueden mirar hacia lados distintos.", cierto: true, motivo: "Solo importa cuánto se abren.", otros: ["Congruente es que miran igual.", "Los ángulos no se pueden girar."],
               porque: "Congruentes quiere decir que miden lo mismo. Aunque uno esté volteado, se abre igual.", clase: 9)
    }

    private static func copiaMideIgualCierto() -> Planteo {
        let g = medida(21...159)
        return .razon("mide igual", "∠ABC mide \(g)°. Si lo copio con compás, la copia mide \(g)°.", cierto: true, motivo: "Una copia se abre lo mismo.", otros: ["La copia siempre mide más.", "Depende de cuánto midan sus lados."],
                      porque: "Con el mismo arco y la misma distancia entre los cortes sale un ángulo congruente: \(g)°.", clase: 9)
    }

    private static func ladosLargosFalso() -> Planteo {
        .razon("lados", "Si a la copia le hago los lados más largos, su ángulo crece.", cierto: false, motivo: "El ángulo es cuánto se abre.", otros: ["Lados largos, ángulo grande.", "La copia siempre es más chica."],
               porque: "Los lados pueden seguir y seguir, y el ángulo se queda igual: lo que cuenta es la abertura.", clase: 9)
    }

    private static func hayQueMedirFalso() -> Planteo {
        .razon("medir antes", "Para copiar un ángulo, primero hay que saber cuánto mide.", cierto: false, motivo: "El compás lo copia sin medirlo.", otros: ["Sin números no se puede copiar.", "Solo se copian los de 90°."],
               porque: "Basta el mismo arco en los dos vértices y la misma distancia entre los cortes. No hace falta ningún número.", clase: 9)
    }
}

// MARK: Dibujos del porqué

private extension Lamina {
    /// Los dos ángulos que completan una esquina o una línea, con sus medidas.
    static func resuelta(_ sabe: Int, de total: Int) -> Lamina {
        let l = partida(sabe, de: total)
        return Lamina(l.trazos.map { t in
            guard case let .texto("¿?", x, y, tam, ancla) = t.forma else { return t }
            return Trazo(forma: .texto("\(total - sabe)°", x: x, y: y, tam: tam, ancla: ancla), tinta: t.tinta)
        }, ve: "\(sabe) y \(total - sabe) grados completan \(total).")
    }

    static func bisectriz(_ m: Int) -> Lamina {
        let v = Lugar(150, 134), g = Double(m), giro = g > 60 ? 90 - g : 0, r = g < 22 ? 130.0 : 88
        return Lamina(juntar(Trazo.angulo(v, 128, 2 * g, giro: giro), [.seg(v, v.a(130, giro + g), .amarillo), .grados("\(m)°", v, r, giro + g / 2, .rosa, 22), .grados("\(m)°", v, r, giro + g * 1.5, .rosa, 22)]),
                      ve: "Un ángulo partido en dos partes de \(m) grados.")
    }

    static var mediatriz: Lamina {
        let a = Lugar(70, 80), b = Lugar(210, 80)
        return Lamina([.seg(a, b), .bola(a), .bola(b), .letra("A", a, -22, 10, .gis, 26), .letra("B", b, 22, 10, .gis, 26), .seg(Lugar(140, 12), Lugar(140, 142), .amarillo), .cuadrito(Lugar(140, 80), 14),
                       .seg(a, Lugar(140, 30), .rosa, grosor: 3), .seg(b, Lugar(140, 30), .rosa, grosor: 3), .texto("mediatriz", 276, 44, 22, .amarillo), .texto("igual de lejos", 272, 128, 17, .rosa)], ve: "La mediatriz de A B. Desde uno de sus puntos salen dos rayas iguales hacia A y hacia B.")
    }
}
