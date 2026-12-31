import Foundation

/// El examen de Triángulos y cuadriláteros. Leer una figura es parte del tema, así que aquí sí hay dibujos; los trazos se preguntan sin hacerlos.
extension TemaTriangulos {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "clasificas triángulos y cuadriláteros, y sacas los ángulos que faltan.",
        lugares: [
            .init(.resuelve, [tercero, puntaDelIsosceles, baseDelIsosceles, otroAgudo]),
            .init(.resuelve, [acutangulo, rectangulo, obtusangulo]),
            .init(.resuelve, [cuarto, cuartoSinDibujo, vecino]),
            .init(.resuelve, [rombo, soloRectangulo, cuadrado, romboide]),
            .init(.usalo, [tablas, popotes, corral, pueblos]),
            .init(.usalo, [senal, techo, terreno]),
            .init(.usalo, [campana, rampa, movil, pozo, fuente]),
            .init(.usalo, [puerta, cancha, ventana, papalote]),
            .init(.ayuda, [mismoTrianguloCierto, noSeCruzanFalso, soloAngulosFalso, anguloEntreCierto]),
            .init(.ayuda, [unPar, giradoCierto, todosSonFalso, paresCierto]),
        ],
        // Los nombres con letras y los 180° se usan en varias preguntas.
        sinPregunta: [0, 4],
        // Trazar con tres lados o con otros datos; alturas, medianas o los dos círculos.
        seTurnan: [6, 7, 8, 9, 10])

    private static func sobre(_ tipo: String, _ lamina: Lamina, _ pregunta: String, _ cuenta: Cuenta, porque: String, clase: Int) -> Planteo {
        Planteo(tipo: tipo, ejercicio: Planteo.ejercicio(pregunta, .mira(lamina, .escribir([cuenta]))), porque: porque, clase: clase)
    }

    /// Una medida que no se saca de inmediato: no termina en 0 ni en 5.
    private static func medida(_ rango: ClosedRange<Int>) -> Int { rango.filter { !$0.isMultiple(of: 5) }.randomElement()! }

    // MARK: Resuelve

    private static func tercero() -> Planteo {
        let a = medida(48...74), b = medida(48...68), c = 180 - a - b
        return sobre("tercero", .triangulo(a, b, "\(a)°", "\(b)°", "¿?"), "¿Cuánto mide el que falta?", Cuenta("Mide", c, "°"),
                     porque: "Los tres juntan 180°. Suma los que sabes: \(a) + \(b) = \(a + b). Y resta: 180 − \(a + b) = \(c).", clase: 5)
    }

    private static func puntaDelIsosceles() -> Planteo {
        let a = medida(46...72)
        return .escribe("punta", "En un isósceles, cada ángulo de la base mide \(a)°.", "¿Cuánto mide el otro ángulo?", Cuenta("Mide", 180 - 2 * a, "°"),
                        porque: "Los dos de la base juntan \(a) + \(a) = \(2 * a). A 180 le faltan 180 − \(2 * a) = \(180 - 2 * a).", clase: 5).con(.triangulo(a, a, "\(a)°", "\(a)°", "\(180 - 2 * a)°", iguales: true))
    }

    private static func baseDelIsosceles() -> Planteo {
        let a = medida(46...72), c = 180 - 2 * a
        return .escribe("base", "En un isósceles, los dos lados iguales forman un ángulo de \(c)°.", "¿Cuánto mide cada ángulo de la base?", Cuenta("Mide", a, "°"),
                        porque: "Quedan 180 − \(c) = \(2 * a) para los dos de la base, que son iguales: \(2 * a) ÷ 2 = \(a).", clase: 5).con(.triangulo(a, a, "\(a)°", "\(a)°", "\(c)°", iguales: true))
    }

    private static func otroAgudo() -> Planteo {
        let a = medida(21...69)
        return .escribe("otro agudo", "En un triángulo rectángulo, un ángulo mide \(a)°.", "¿Cuánto mide el otro que no es recto?", Cuenta("Mide", 90 - a, "°"),
                        porque: "El recto ya se lleva 90° de los 180°. Los otros dos juntan los 90 que quedan: 90 − \(a) = \(90 - a).", clase: 5)
    }

    private static func porAngulos(_ tipo: String, _ a: Int, _ b: Int, _ nombres: [String], _ porque: String) -> Planteo {
        let t = [a, b, 180 - a - b].shuffled()
        return .elige(tipo, "Los ángulos de un triángulo miden \(t[0])°, \(t[1])° y \(t[2])°.", "¿Qué tipo de triángulo es?", nombres, porque: porque, clase: 3)
    }

    private static func acutangulo() -> Planteo {
        let a = medida(72...88), b = medida(38...62)
        return porAngulos("acutangulo", a, b, ["Acutángulo", "Rectángulo", "Obtusángulo"], "El más grande mide \(a)°: menos de 90°. Los tres son agudos, así que es acutángulo.")
    }

    private static func rectangulo() -> Planteo {
        porAngulos("rectangulo", 90, medida(21...69), ["Rectángulo", "Acutángulo", "Obtusángulo"], "Uno mide justo 90°. Con un ángulo recto ya es triángulo rectángulo.")
    }

    private static func obtusangulo() -> Planteo {
        let a = medida(96...126)
        return porAngulos("obtusangulo", a, medida(21...39), ["Obtusángulo", "Rectángulo", "Acutángulo"], "Uno mide \(a)°: más de 90°. Con un ángulo obtuso ya es obtusángulo.")
    }

    private static func cuarto() -> Planteo {
        let a = medida(66...84), b = medida(76...94), d = medida(98...112), c = 360 - a - b - d
        return sobre("cuarto", .cuatro(a, b, d), "¿Cuánto mide el que falta?", Cuenta("Mide", c, "°"),
                     porque: "Los cuatro juntan 360°. Suma los tres: \(a) + \(b) + \(d) = \(a + b + d). Y resta: 360 − \(a + b + d) = \(c).", clase: 14)
    }

    private static func cuartoSinDibujo() -> Planteo {
        let a = medida(61...89), b = medida(91...119), c = medida(71...99), d = 360 - a - b - c
        return .escribe("cuarto escrito", "En una figura de cuatro lados, tres ángulos miden \(a)°, \(b)° y \(c)°.", "¿Cuánto mide el otro?", Cuenta("Mide", d, "°"),
                        porque: "Los cuatro juntan 360°. Suma los tres: \(a) + \(b) + \(c) = \(a + b + c). Y resta: 360 − \(a + b + c) = \(d).", clase: 14)
    }

    private static func vecino() -> Planteo {
        let a = medida(52...78)
        return .escribe("vecino", "En el paralelogramo ABCD, el ángulo A mide \(a)°.", "¿Cuánto mide B, su vecino?", Cuenta("Mide", 180 - a, "°"),
                        porque: "En un paralelogramo, dos ángulos vecinos juntan 180°: 180 − \(a) = \(180 - a).", clase: 14).con(.vecinos(a))
    }

    private static func porMarcas(_ tipo: String, _ situacion: String, _ nombres: [String], _ porque: String) -> Planteo {
        .elige(tipo, situacion, "¿Qué nombre le queda mejor?", nombres, porque: porque, clase: 12)
    }

    private static func rombo() -> Planteo {
        let n = Int.random(in: 4...12), g = medida(52...78)
        return porMarcas("rombo", "Un paralelogramo tiene sus 4 lados de \(n) cm y un ángulo de \(g)°.", ["Rombo", "Cuadrado", "Rectángulo"], "¿Lados iguales? Sí. ¿Ángulos rectos? No: uno mide \(g)°. Es un rombo.")
    }

    private static func soloRectangulo() -> Planteo {
        let n = Int.random(in: 4...8), m = n + Int.random(in: 2...6)
        return porMarcas("rectangulo", "Un paralelogramo tiene lados de \(m) y \(n) cm, y sus 4 ángulos miden 90°.", ["Rectángulo", "Cuadrado", "Romboide"], "¿Ángulos rectos? Sí, los cuatro. ¿Lados iguales? No: \(m) y \(n). Es un rectángulo.")
    }

    private static func cuadrado() -> Planteo {
        let n = Int.random(in: 4...12)
        return porMarcas("cuadrado", "Una figura está parada de punta. Tiene 4 lados de \(n) cm y 4 ángulos rectos.", ["Cuadrado", "Romboide", "Trapecio"], "4 lados iguales y 4 ángulos rectos: es un cuadrado. Girarlo no cambia sus lados ni sus ángulos.")
    }

    private static func romboide() -> Planteo {
        let n = Int.random(in: 4...8), m = n + Int.random(in: 2...6), g = medida(52...78)
        return porMarcas("romboide", "Un paralelogramo tiene lados de \(m) y \(n) cm, y un ángulo de \(g)°.", ["Romboide", "Rectángulo", "Rombo"], "¿Lados iguales? No: \(m) y \(n). ¿Ángulos rectos? No: uno mide \(g)°. Es un romboide.")
    }

    // MARK: Úsalo

    /// Tres medidas que cierran, que no alcanzan o que quedan justo en una raya.
    private static func cierra(_ tipo: String, de contexto: String, _ unidad: String, _ situacion: (String) -> String, _ pregunta: String) -> Planteo {
        let a = Int.random(in: 4...9), b = a + Int.random(in: 1...5), caso = Int.random(in: 0...2), c = [Int.random(in: (b + 1)...(a + b - 1)), a + b, a + b + Int.random(in: 1...5)][caso]
        let t = [a, b, c].shuffled(), junta = "Los dos más cortos juntan \(a) + \(b) = \(a + b)."
        return .elige(tipo, de: contexto, situacion("\(t[0]), \(t[1]) y \(t[2]) \(unidad)"), pregunta, caso == 0 ? ["Sí", "No, no alcanzan", "No, queda una raya"] : caso == 1 ? ["No, queda una raya", "Sí", "No, no alcanzan"] : ["No, no alcanzan", "Sí", "No, queda una raya"],
                      porque: "\(junta) " + ["Es más que \(c): sí cierra.", "Es igual que el largo: se acuestan y queda una raya.", "Es menos que \(c): no se alcanzan a tocar."][caso], clase: 1)
    }

    private static func tablas() -> Planteo { cierra("tablas", de: "casa", "decímetros", { "Para una repisa tienes tres tablas, de \($0)." }, "¿Puedes armar un triángulo con ellas?") }
    private static func popotes() -> Planteo { cierra("popotes", de: "escuela", "cm", { "Para una maqueta cortaste tres popotes, de \($0)." }, "¿Se puede hacer un triángulo?") }
    private static func corral() -> Planteo { cierra("corral", de: "campo", "metros", { "Don Beto tiene tres tramos de cerca, de \($0), y no los quiere cortar." }, "¿Puede cerrar un corral triangular?") }

    private static func pueblos() -> Planteo {
        let a = Int.random(in: 5...9), b = Int.random(in: 10...15), bueno = a + b - Int.random(in: 1...3)
        return .elige("pueblos", de: "viaje", "De tu casa a la escuela hay \(a) cuadras, y de la escuela al parque, \(b). Los tres lugares forman un triángulo.", "¿Cuánto puede medir el tercer lado?",
                      ["\(bueno) cuadras", "\(a + b) cuadras", "\(a + b + 4) cuadras"], porque: "Ir derecho siempre es más corto que dar la vuelta: tiene que ser menos que \(a) + \(b) = \(a + b).", clase: 1)
    }

    private static func porLados(_ tipo: String, de contexto: String, _ situacion: String, _ nombres: [String], _ porque: String) -> Planteo {
        .elige(tipo, de: contexto, situacion, "Por sus lados, ¿qué triángulo es?", nombres, porque: porque, clase: 2)
    }

    private static func senal() -> Planteo {
        let n = [60, 70, 80, 90].randomElement()!
        return porLados("señal", de: "calle", "La señal de «Ceda el paso» es un triángulo de \(n), \(n) y \(n) centímetros.", ["Equilátero", "Isósceles", "Escaleno"], "Sus tres lados miden lo mismo, \(n) cm: es equilátero. Aunque la punta mire hacia abajo.")
    }

    private static func techo() -> Planteo {
        let n = Int.random(in: 4...6), b = n + Int.random(in: 1...3)
        return porLados("techo", de: "casa", "De frente, un techo es un triángulo: dos lados de \(n) metros y uno de \(b).", ["Isósceles", "Equilátero", "Escaleno"], "Dos lados miden igual, \(n) y \(n), y el otro no: es isósceles. El de \(b) es su base.")
    }

    private static func terreno() -> Planteo {
        let a = Int.random(in: 11...15), b = a + Int.random(in: 2...4), c = b + Int.random(in: 2...4)
        return porLados("terreno", de: "campo", "Un terreno tiene tres lados, de \(b), \(a) y \(c) metros.", ["Escaleno", "Isósceles", "Equilátero"], "Los tres miden distinto: \(a), \(b) y \(c). Es escaleno.")
    }

    private static func campana() -> Planteo {
        let h = Int.random(in: 14...19), lado = h + Int.random(in: 2...6)
        return .elige("campaña", de: "viaje", "De la punta de una casa de campaña al suelo, a 90°, hay \(h) decímetros. La lona inclinada mide \(lado).", "¿Qué altura tiene?",
                      ["\(h) decímetros", "\(lado) decímetros", "\(lado + h) decímetros"], porque: "La altura cae a 90° sobre la base: \(h) decímetros. La lona va inclinada; es un lado, no la altura.", clase: 8)
    }

    private static func rampa() -> Planteo {
        .elige("letrero", de: "calle", "Un letrero triangular tiene un ángulo muy abierto, y la punta de arriba queda más allá de su base.", "¿Por dónde cae la altura desde esa punta?",
               ["Afuera, si alargas la base", "Por la mitad de la base", "Sobre un lado inclinado"], porque: "La altura debe llegar a 90°. Si la punta queda más allá de la base, la base se alarga y la altura cae afuera.", clase: 8)
    }

    private static func movil() -> Planteo {
        .elige("movil", de: "arte", "Vas a colgar un triángulo de madera de un hilo, y quieres que quede parejo.", "¿Dónde amarras el hilo?",
               ["Donde se cruzan sus medianas", "En la mitad de un lado", "Donde se cruzan sus alturas"], porque: "Las tres medianas se cruzan en el baricentro: ahí se equilibra el triángulo.", clase: 9)
    }

    private static func pozo() -> Planteo {
        .elige("pozo", de: "campo", "Quieren hacer un pozo que quede igual de lejos de tres casas.", "¿Qué trazas en el mapa?", ["Dos mediatrices", "Dos bisectrices", "Dos alturas"],
               porque: "La mediatriz está igual de lejos de dos casas. Donde se cruzan dos mediatrices estás igual de lejos de las tres.", clase: 10).con(.pozo)
    }

    private static func fuente() -> Planteo {
        .elige("fuente", de: "calle", "En un jardín triangular va una fuente redonda, la más grande que quepa: que toque los tres lados.", "¿Dónde va su centro?",
               ["En el cruce de las bisectrices", "En el cruce de las mediatrices", "En una esquina del jardín"], porque: "En la bisectriz estás igual de lejos de dos lados. Donde se cruzan, igual de lejos de los tres: es el incentro.", clase: 10)
    }

    private static func puerta() -> Planteo {
        let n = Int.random(in: 220...240), m = n + Int.random(in: 3...8)
        return .elige("puerta", de: "casa", "Los lados opuestos de una puerta miden igual, pero sus diagonales dan \(n) y \(m) centímetros.", "¿Está bien puesta?",
                      ["No, se ladeó", "Sí, está derecha", "Sí, porque es un rombo"], porque: "En un rectángulo las diagonales miden lo mismo. Aquí dan \(n) y \(m): la puerta se ladeó.", clase: 13)
    }

    private static func cancha() -> Planteo {
        let n = Int.random(in: 12...24)
        return .escribe("cancha", de: "deporte", "Una cancha es un rectángulo. De una esquina a la contraria hay \(2 * n) metros.", "¿Cuánto hay de una esquina al centro?", Cuenta("", n, " metros"),
                        porque: "Las diagonales se cruzan a la mitad, y ese es el centro: \(2 * n) ÷ 2 = \(n).", clase: 13)
    }

    private static func ventana() -> Planteo {
        let n = medida(112...168)
        return .escribe("ventana", de: "casa", "Pegas cinta en una ventana rectangular, de esquina a esquina. La primera tira mide \(n) centímetros.", "¿Cuánto mide la otra?", Cuenta("", n, " centímetros"),
                        porque: "Las dos tiras son las diagonales. En un rectángulo miden lo mismo: \(n) centímetros.", clase: 13)
    }

    private static func papalote() -> Planteo {
        .elige("papalote", de: "arte", "Dos varitas se cruzan a 90°, justo a la mitad de cada una. Una es más larga. Unes sus cuatro puntas.", "¿Qué figura sale?",
               ["Un rombo", "Un rectángulo", "Un trapecio"], porque: "Diagonales que se parten a la mitad y se cruzan a 90° son las del rombo. Si midieran igual, sería cuadrado.", clase: 13)
    }

    // MARK: Ayuda a Estela

    private static func mismoTrianguloCierto() -> Planteo {
        .razon("mismo", "Si a todos nos dan 7, 6 y 4 cm, nos sale el mismo triángulo.", cierto: true, motivo: "Tres lados dan un solo triángulo.", otros: ["Todos los triángulos son iguales.", "Todos empiezan por el lado de 7."],
               porque: "Con los tres lados fijos ya no se mueve ni se abre: puede salir volteado, pero es el mismo.", clase: 6)
    }

    private static func noSeCruzanFalso() -> Planteo {
        let a = Int.random(in: 3...5), b = a + 1, c = a + b + Int.random(in: 1...3)
        return .razon("no cruzan", "Con \(a), \(b) y \(c) mis arcos no se cruzan: tracé mal.", cierto: false, motivo: "Con esas medidas no cierra.", otros: ["El compás siempre falla un poco.", "Hay que empezar por el lado corto."],
                      porque: "Trazó bien. \(a) + \(b) = \(a + b), y es menos que \(c): los dos cortos no alcanzan, por eso los arcos no se tocan.", clase: 6)
    }

    private static func soloAngulosFalso() -> Planteo {
        .razon("solo angulos", "Si me dices sus tres ángulos, ya sé de qué tamaño es.", cierto: false, motivo: "Los hay chicos y grandes iguales.", otros: ["Falta saber cuál es su base.", "Los ángulos crecen con los lados."],
               porque: "Con puros ángulos salen muchos: uno chico y uno gigante se abren igual. Hace falta por lo menos un lado.", clase: 7)
    }

    private static func anguloEntreCierto() -> Planteo {
        let g = medida(32...78)
        return .razon("entre", "Lados de 5 y 7 cm con \(g)° entre ellos: con eso basta.", cierto: true, motivo: "El tercer lado ya queda fijo.", otros: ["El otro lado también mide 7.", "Todos los triángulos tienen \(g)°."],
                      porque: "Trazas el ángulo, marcas 5 y 7 sobre sus lados y unes. Solo hay una forma de cerrarlo.", clase: 7)
    }

    private static func unPar() -> Planteo {
        .corrige("un par", "Un paralelogramo tiene 1 par de lados paralelos.", error: "Contó solo un par", otras: ["Contó sus vértices", "Contó sus ángulos"],
                 arregla: "pares de paralelos", Cuenta("Tiene", 2), porque: "Sus dos pares de lados opuestos son paralelos: tiene 2. Con un solo par sería un trapecio.", clase: 11)
    }

    private static func giradoCierto() -> Planteo {
        .razon("girado", "Giré un trapecio y sigue siendo trapecio.", cierto: true, motivo: "Sigue con un solo par de paralelos.", otros: ["Todos los de 4 lados son trapecios.", "Solo cambia si giras media vuelta."],
               porque: "Al girar no cambian sus lados. Uno de sus pares sigue paralelo y el otro no: es un trapecio.", clase: 11)
    }

    private static func todosSonFalso() -> Planteo {
        .razon("todos", "Tiene cuatro lados, entonces es un paralelogramo.", cierto: false, motivo: "También necesita 2 pares paralelos.", otros: ["Tiene que tener ángulos rectos.", "Sus lados deben medir igual."],
               porque: "Tener cuatro lados solo la hace cuadrilátero. Para ser paralelogramo, sus dos pares de opuestos deben ser paralelos.", clase: 11)
    }

    private static func paresCierto() -> Planteo {
        let n = Int.random(in: 4...9)
        return .razon("separacion", "Dos lados están a \(n) cm aquí y a \(n) cm allá: son paralelos.", cierto: true, motivo: "Su separación no cambia.", otros: ["Los dos lados miden \(n) cm.", "Los lados opuestos siempre lo son."],
                      porque: "Paralelos quiere decir igual de separados. Si midieran distinto, más adelante se juntarían.", clase: 11)
    }
}

// MARK: Dibujos del examen

private extension Lamina {
    /// Un triángulo con sus dos ángulos de abajo, del tamaño justo para el dibujo.
    static func triangulo(_ a: Int, _ b: Int, _ izquierdo: String, _ derecho: String, _ arriba: String, iguales: Bool = false) -> Lamina {
        let uno = Trazo.conAngulos(Lugar(0, 0), base: 100, Double(a), Double(b)), base = min(250, 100 * 116 / -uno[2].y), t = Trazo.conAngulos(Lugar(167 - base / 2, 134), base: base, Double(a), Double(b))
        let falta = arriba == "¿?"
        return Lamina(juntar(Trazo.figura(t), iguales ? Trazo.rayitas(t[0], t[2], 1, .gis) + Trazo.rayitas(t[1], t[2], 1, .gis) : [],
                             [.mideEntre(izquierdo, t[0], t[1], t[2], 34, .amarillo, 20), .mideEntre(derecho, t[1], t[0], t[2], 34, .amarillo, 20), .mideEntre(arriba, t[2], t[0], t[1], 40, .rosa, falta ? 25 : 20)]),
                      ve: falta ? "Un triángulo con ángulos de \(a) y \(b) grados. Falta el de arriba." : "Un isósceles con ángulos de \(a), \(b) y \(180 - a - b) grados.")
    }

    /// Una figura de cuatro lados con tres ángulos conocidos.
    static func cuatro(_ a: Int, _ b: Int, _ d: Int) -> Lamina {
        let p = Lugar(80, 134), q = Lugar(262, 134), s = p.a(88, Double(a)), r = Lugar.cruce(q, q.a(50, 180 - Double(b)), s, s.a(50, Double(a + d) - 180)), t = [p, q, r, s]
        return Lamina(juntar(Trazo.figura(t), [.mideEsquina("\(a)°", t, 0, 34, .amarillo, 20), .mideEsquina("\(b)°", t, 1, 34, .amarillo, 20), .mideEsquina("\(d)°", t, 3, 32, .amarillo, 20), .mideEsquina("¿?", t, 2, 32, .rosa, 25)]),
                      ve: "Una figura de cuatro lados con ángulos de \(a), \(b) y \(d) grados. Falta uno.")
    }

    static func vecinos(_ a: Int) -> Lamina {
        let t = Lugar.paralelogramo(Lugar(76, 122), 150, 96, Double(a))
        return Lamina(juntar(Trazo.figura(t), Trazo.nombres(t, .gis, 24, lejos: 18), [.mideEsquina("\(a)°", t, 0, 34, .amarillo, 20), .mideEsquina("\(180 - a)°", t, 1, 30, .rosa, 20), .mideEsquina("\(a)°", t, 2, 34, .amarillo, 20), .mideEsquina("\(180 - a)°", t, 3, 30, .rosa, 20)]),
                      ve: "Un paralelogramo con ángulos de \(a), \(180 - a), \(a) y \(180 - a) grados.")
    }

    static var pozo: Lamina {
        let t = [Lugar(76, 122), Lugar(236, 122), Lugar(136, 24)], ab = t[0].hacia(t[1], 0.5), ac = t[0].hacia(t[2], 0.5)
        let o = Lugar.cruce(ab, Lugar(ab.x, 0), ac, ac.a(50, t[0].rumbo(a: t[2]) - 90))
        return Lamina(juntar(Trazo.figura(t, .tenue), [.seg(ab, Lugar(ab.x, 40), .amarillo), .seg(ac, ac.hacia(o, 1.5), .amarillo)], t.map { .seg($0, o, .rosa, grosor: 3) }, t.map { .bola($0, .gis, r: 9) }, [.bola(o, .rosa, r: 9), .texto("igual", 288, 60, 20, .rosa), .texto("de lejos", 288, 84, 20, .rosa)]),
                      ve: "Tres casas y un pozo donde se cruzan dos mediatrices. Tres rayas iguales van del pozo a las casas.")
    }
}
