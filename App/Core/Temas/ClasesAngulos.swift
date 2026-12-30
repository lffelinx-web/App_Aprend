import Foundation

// Ángulos y trazos: qué es un ángulo.
extension Leccion {
    static let queEsUnAngulo = Leccion(
        titulo: "¿Qué es un ángulo?",
        saludo: "¡Traje mi acordeón! Vamos a ver cómo se abre.",
        promesa: "Vas a saber qué es un ángulo y cuál es más grande que otro.",
        idea: "Un ángulo es cuánto se abren sus dos lados.",
        pasos: [
            Paso(frases: [
                Frase("Si abro el acordeón parejo, sus lados solo *se separan*.", juntar(Trazo.acordeonParejo(x: 60, y: 140, lado: 170, separacion: 62), [.flecha(276, 104, 276, 78, en: 1.1), .flecha(276, 114, 276, 140, en: 1.1)]), ve: "Un acordeón abierto parejo. Dos flechas muestran que sus lados se separan."),
                Frase("Si dejo ~una punta fija~, un lado *gira*.", juntar(Trazo.acordeon(x: 72, y: 350, lado: 170, grados: 42), [Trazo.punto(72, 350, .rosa, r: 11, en: 1)], Trazo.giro(x: 72, y: 350, r: 200, de: 8, a: 38, en: 1.3)), ve: "El acordeón con una punta fija. Una flecha curva muestra cómo gira el lado de arriba."),
            ]),
            Paso(frases: [
                Frase("Quita el acordeón y quedan *dos lados*…", juntar(Trazo.acordeon(x: 70, y: 262, lado: 220, grados: 40, .tenue).fijos, Trazo.lados(x: 70, y: 262, lado: 220, grados: 40, .amarillo, grosor: 7, en: 1).fijos), ve: "El acordeón se borra y quedan dos líneas que se juntan en una punta."),
                Frase("…que salen de ~la misma punta~.", [Trazo.punto(70, 262, .rosa, r: 13).comoFijo], ve: "La punta donde se juntan los dos lados."),
                Frase("Eso es un *ángulo*.", [.texto("ángulo", 171, 374, 64, .amarillo)], ve: "La palabra ángulo."),
            ]),
            Paso(frases: [
                Frase("La punta se llama ~vértice~.", juntar(Trazo.lados(x: 66, y: 270, lado: 230, grados: 48).fijos, [Trazo.punto(66, 270, .rosa, r: 13, en: 0.8).comoFijo, Trazo.texto("vértice", 100, 334, 46, .rosa, en: 1).comoFijo]), ve: "Dos lados y, donde se juntan, la palabra vértice."),
                Frase("El ángulo es *cuánto se abre*: lo que gira un lado.", juntar([Trazo.sector(x: 66, y: 270, r: 74, grados: 48, .amarillo), Trazo.punto(66, 270, .rosa, r: 13)], Trazo.giro(x: 66, y: 270, r: 150, de: 5, a: 43, en: 0.4)), ve: "Una flecha curva va de un lado al otro."),
            ]),
            Paso(frases: [
                Frase("Este se abre *poquito*: es un ángulo chico.", juntar(Trazo.lados(x: 72, y: 130, lado: 200, grados: 20), [Trazo.sector(x: 72, y: 130, r: 84, grados: 20, .amarillo, en: 0.8)]), ve: "Un ángulo con los lados casi juntos."),
                Frase("Este se abre ~más~: es un ángulo más grande.", juntar(Trazo.lados(x: 108, y: 366, lado: 200, grados: 75), [Trazo.sector(x: 108, y: 366, r: 62, grados: 75, .rosa, en: 0.8)]), ve: "Otro ángulo con los lados igual de largos, pero mucho más abierto."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y si le hago los lados más largos? ¿Crece el ángulo?", juntar(Trazo.lados(x: 50, y: 148, lado: 110, grados: 40), Trazo.lados(x: 50, y: 366, lado: 260, grados: 40, .rosa, en: 0.8)), ve: "Un ángulo de lados cortos y otro de lados largos."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Pon uno encima del otro: *se abren igual*.", juntar(Trazo.lados(x: 50, y: 320, lado: 260, grados: 40, .rosa), Trazo.lados(x: 50, y: 320, lado: 110, grados: 40, .amarillo, grosor: 10, en: 0.9), [Trazo.sector(x: 50, y: 320, r: 58, grados: 40, .amarillo, en: 1.6)]).fijos, ve: "El ángulo chico queda justo encima del grande."),
                Frase("Crecieron los lados. ~El ángulo no creció~.", [.texto("mismo ángulo", 171, 92, 46, .rosa)], ve: "Mismo ángulo."),
            ]),
            Paso(frases: [
                Frase("Ahora míralo volteado: *se abre igual*.", juntar(Trazo.lados(x: 34, y: 140, lado: 116, grados: 45), Trazo.lados(x: 292, y: 46, lado: 116, grados: 45, giro: 190, en: 0.7), Trazo.lados(x: 170, y: 362, lado: 116, grados: 45, giro: 68, en: 1.4)).fijos, ve: "El mismo ángulo tres veces: acostado, de cabeza y parado."),
                Frase("De lado, de cabeza o parado: ~es el mismo ángulo~.", [Trazo.sector(x: 34, y: 140, r: 46, grados: 45, .rosa), Trazo.sector(x: 292, y: 46, r: 46, grados: 45, giro: 190, .rosa, en: 0.3), Trazo.sector(x: 170, y: 362, r: 46, grados: 45, giro: 68, .rosa, en: 0.6)], ve: "Los tres se abren lo mismo."),
            ]),
            Paso(frases: [
                Frase("¿Cuál se abre *más*? Tócalo.", juntar(Trazo.lados(x: 80, y: 98, lado: 236, grados: 18), Trazo.lados(x: 236, y: 226, lado: 84, grados: 110, giro: 20), Trazo.lados(x: 80, y: 372, lado: 146, grados: 48)), ve: "Tres ángulos: uno de lados muy largos y casi cerrado, uno de lados cortos y muy abierto, y uno mediano."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(44, 98), (236, 260), (44, 372)], correcto: 1, marca: "sí",
                              bien: "¡Eso! Sus lados son cortos, pero es el que más se abre.", casi: "Casi. No mires lo largo: mira cuánto se abre."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál formó un ángulo?",
                      tipo: .angulos(Angulos(figuras: [.init(grados: 18, lado: 0.5, aspecto: .parejo), .init(grados: 40, lado: 0.5, aspecto: .acordeon), .init(grados: 48, lado: 0.5, aspecto: .parejo)], toques: [1])),
                      guia: "Busca el que dejó una punta fija.", casi: "Casi. Ese se abrió parejo: sus lados no se juntan.", bien: "Sus dos lados salen de la misma punta."),
            Ejercicio(instruccion: "Abre el acordeón igual que este", tipo: .abrir(Abertura(inicio: 12, modelo: .init(grados: 60, lado: 0.5))),
                      guia: "Arrastra el círculo azul para abrirlo.", casi: "Casi. Compara cuánto se abren los lados.", bien: "¡Igualito! Uno es más grande, pero se abren lo mismo."),
            Ejercicio(instruccion: "¿Cuál se abre más?",
                      tipo: .angulos(Angulos(figuras: [.init(grados: 18), .init(grados: 110, lado: 0.34, giro: 20), .init(grados: 45, lado: 0.6)], toques: [1])),
                      guia: "Fíjate en cuánto se abren sus lados.", casi: "Casi. Mira cuánto se abre, no qué tan largo es.", bien: "Sus lados son cortos, pero es el que más se abre."),
            Ejercicio(instruccion: "Ábrelo igual que este, aunque esté volteado", tipo: .abrir(Abertura(inicio: 40, modelo: .init(grados: 105, lado: 0.42, giro: 200))),
                      guia: "Imagina que giras el de arriba hasta acostarlo.", casi: "Casi. Mira cuánto se abre, no hacia dónde apunta.", bien: "¡Muy bien! Volteado es el mismo ángulo."),
            Ejercicio(instruccion: "Toca del más cerrado al más abierto",
                      tipo: .angulos(Angulos(figuras: [.init(grados: 65, lado: 0.44, giro: 150), .init(grados: 20), .init(grados: 130, lado: 0.4, giro: 25)], toques: [1, 0, 2])),
                      guia: "Empieza por el que se abre menos.", casi: "Casi. No importa el largo ni hacia dónde apunta.", bien: "¡Listo! Ya sabes qué es un ángulo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.lados(x: 44, y: 94, lado: 128, grados: 40), [Trazo.sector(x: 44, y: 94, r: 52, grados: 40, .amarillo), Trazo.punto(44, 94, .rosa, r: 8), .texto("vértice", 62, 128, 25, .rosa), .texto("cuánto", 256, 58, 32, .amarillo), .texto("se abre", 256, 94, 32, .amarillo)]),
            descripcion: "Un ángulo con su vértice y lo que se abre.",
            ideas: [.init(titulo: "Ángulo: dos lados que salen de una punta.", detalle: "Esa punta se llama vértice"), .init(titulo: "Es más grande el que se abre más.", detalle: "Aunque sus lados sean más cortos")],
            errorComun: "Creer que el ángulo crece si sus lados crecen."),
        sigue: "Sigue: medir cuánto se abre, con grados.")
}

// MARK: Dibujos con gis

extension Trazo {
    /// Con una cifra decimal: así ningún número sale escrito con letras.
    private static func n(_ x: Double) -> String { String(format: "%.1f", x) }

    /// El lugar que está a `r` del vértice, abierto `grados` desde la derecha.
    static func polar(_ x: Double, _ y: Double, _ r: Double, _ grados: Double) -> (x: Double, y: Double) {
        (x + r * cos(grados * .pi / 180), y - r * sin(grados * .pi / 180))
    }

    /// Pedazo de círculo, sin mover antes el gis.
    private static func curva(_ x: Double, _ y: Double, _ r: Double, _ de: Double, _ a: Double) -> String {
        let partes = max(1, Int((abs(a - de) / 45).rounded(.up))), paso = (a - de) / Double(partes), k = 4 / 3 * tan(paso * .pi / 720) * r
        return (0..<partes).map { i in
            let g1 = de + Double(i) * paso, g2 = g1 + paso, p = polar(x, y, r, g1), q = polar(x, y, r, g2), c = polar(p.x, p.y, k, g1 + 90), d = polar(q.x, q.y, k, g2 - 90)
            return "C\(n(c.x)) \(n(c.y)) \(n(d.x)) \(n(d.y)) \(n(q.x)) \(n(q.y))"
        }.joined()
    }

    static func punto(_ x: Double, _ y: Double, _ tinta: Tinta, r: Double, en inicio: Double = 0) -> Trazo {
        Trazo(forma: .relleno(circulo(x, y, r) + "Z"), tinta: tinta, inicio: inicio, duracion: 0.3)
    }

    /// Los dos lados de un ángulo, desde su vértice.
    static func lados(x: Double, y: Double, lado: Double, grados: Double, giro: Double = 0, _ tinta: Tinta = .gis, grosor: Double = 5, en inicio: Double = 0) -> [Trazo] {
        [giro, giro + grados].enumerated().map { i, g in
            let p = polar(x, y, lado, g)
            return linea("M\(n(x)) \(n(y))L\(n(p.x)) \(n(p.y))", tinta, grosor: grosor, en: inicio + Double(i) * 0.35, dura: 0.35)
        }
    }

    /// Lo que se abre, pintado junto al vértice.
    static func sector(x: Double, y: Double, r: Double, grados: Double, giro: Double = 0, _ tinta: Tinta, en inicio: Double = 0) -> Trazo {
        let p = polar(x, y, r, giro)
        return Trazo(forma: .relleno("M\(n(x)) \(n(y))L\(n(p.x)) \(n(p.y))" + curva(x, y, r, giro, giro + grados) + "Z"), tinta: tinta, inicio: inicio, duracion: 0.4)
    }

    /// Una flecha curva que gira alrededor del vértice.
    static func giro(x: Double, y: Double, r: Double, de: Double, a: Double, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        let p = polar(x, y, r, de), q = polar(x, y, r, a), b = polar(q.x, q.y, 18, a - 90 - 38), c = polar(q.x, q.y, 18, a - 90 + 38)
        return [linea("M\(n(p.x)) \(n(p.y))" + curva(x, y, r, de, a), tinta, grosor: 5, en: inicio, dura: 0.5), linea("M\(n(b.x)) \(n(b.y))L\(n(q.x)) \(n(q.y))L\(n(c.x)) \(n(c.y))", tinta, grosor: 5, en: inicio + 0.5, dura: 0.2)]
    }

    /// Una tabla del acordeón, pegada por fuera a uno de sus lados. `hacia` es 1 a la izquierda del lado y −1 a su derecha.
    private static func tabla(_ x: Double, _ y: Double, _ lado: Double, _ g: Double, hacia: Double, teclas: Bool) -> String {
        let grueso = lado * 0.17
        func en(_ largo: Double, _ fuera: Double) -> String {
            let p = polar(x, y, largo, g), q = polar(p.x, p.y, fuera * grueso, g + 90 * hacia)
            return "\(n(q.x)) \(n(q.y))"
        }
        let marco = "M" + en(4, 0) + "L" + en(lado, 0) + "L" + en(lado, 1) + "L" + en(4, 1) + "Z"
        return marco + (1...7).map { i in
            let t = lado * Double(i) / 8
            return teclas ? "M" + en(t, 0.35) + "L" + en(t, 1) : "M" + en(t - 1.5, 0.5) + "L" + en(t + 1.5, 0.5)
        }.joined()
    }

    /// El acordeón abierto sin soltar una punta.
    static func acordeon(x: Double, y: Double, lado: Double, grados: Double, _ tinta: Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        let pliegues = 10
        let orilla = (0...pliegues).map { i in polar(x, y, i.isMultiple(of: 2) ? lado * 0.98 : lado * 0.88, grados * Double(i) / Double(pliegues)) }
        let fuelle = "M" + orilla.map { "\(n($0.x)) \(n($0.y))" }.joined(separator: "L") + orilla.dropFirst().dropLast().map { p in
            // Los dobleces no llegan hasta la punta: ahí se amontonarían.
            "M\(n(x + (p.x - x) * 0.32)) \(n(y + (p.y - y) * 0.32))L\(n(p.x)) \(n(p.y))"
        }.joined()
        return [linea(tabla(x, y, lado, 0, hacia: -1, teclas: false), tinta, grosor: 3.5, en: inicio, dura: 0.4), linea(tabla(x, y, lado, grados, hacia: 1, teclas: true), tinta, grosor: 3.5, en: inicio + 0.3, dura: 0.4),
                linea(fuelle, tinta == .gis ? .tenue : tinta, grosor: 2.5, en: inicio + 0.6, dura: 0.4)]
    }

    /// El acordeón abierto parejo: sus lados nunca se juntan. `y` es el lado de abajo.
    static func acordeonParejo(x: Double, y: Double, lado: Double, separacion: Double, en inicio: Double = 0) -> [Trazo] {
        let pliegues = 8, paso = separacion / Double(pliegues)
        func orilla(_ fuera: Double, _ dentro: Double) -> String {
            "M" + (0...pliegues).map { i in "\(n(i.isMultiple(of: 2) ? fuera : dentro)) \(n(y - Double(i) * paso))" }.joined(separator: "L")
        }
        let dobleces = (1..<pliegues).map { "M\(n(x + 12)) \(n(y - Double($0) * paso))H\(n(x + lado - 12))" }.joined()
        return [linea(tabla(x, y, lado, 0, hacia: -1, teclas: false), grosor: 3.5, en: inicio, dura: 0.4), linea(tabla(x, y - separacion, lado, 0, hacia: 1, teclas: true), grosor: 3.5, en: inicio + 0.3, dura: 0.4),
                linea(orilla(x + 2, x + 12) + orilla(x + lado - 2, x + lado - 12) + dobleces, .tenue, grosor: 2.5, en: inicio + 0.6, dura: 0.4)]
    }
}
