import Foundation

// Triángulos y cuadriláteros: qué es un triángulo.
extension Leccion {
    static let tresLados = Leccion(
        titulo: "Tres lados, tres ángulos",
        saludo: "¿Por qué las torres de metal están llenas de triángulos?",
        promesa: "Vas a conocer las partes de un triángulo y cómo se nombra.",
        idea: "Tres lados derechos que cierran: un triángulo.",
        pasos: [
            Paso(frases: [
                Frase("Una figura con 4 palitos *se ladea*.", juntar(Trazo.figura([Lugar(60, 176), Lugar(170, 176), Lugar(170, 66), Lugar(60, 66)], .tenue, grosor: 4), Trazo.palos([Lugar(60, 176), Lugar(170, 176), Lugar(222, 80), Lugar(112, 80)], .amarillo, en: 0.6), [.flecha(236, 56, 296, 56, en: 1.4)]), ve: "Un cuadrado de palitos que se ladea hacia la derecha."),
                Frase("Con 3 palitos, ~no se mueve~.", Trazo.palos([Lugar(90, 366), Lugar(252, 366), Lugar(171, 236)], .rosa), ve: "Un triángulo de palitos."),
            ]),
            Paso(frases: [
                Frase("Por eso los puentes y las torres llevan *triángulos*.", juntar([Trazo.seg(Lugar(24, 250), Lugar(318, 250), grosor: 7), .seg(Lugar(73, 165), Lugar(269, 165), grosor: 7, en: 0.3)], (0..<6).map { i in
                    let x = 24 + Double(i) * 49, sube = i.isMultiple(of: 2)
                    return Trazo.seg(Lugar(x, sube ? 250 : 165), Lugar(x + 49, sube ? 165 : 250), .amarillo, grosor: 7, en: 0.6 + Double(i) * 0.15, dura: 0.2)
                }), ve: "Un puente hecho con triángulos."),
            ]),
            Paso(frases: [
                Frase("Tres lados derechos que cierran: eso es *un triángulo*.", Trazo.figura([Lugar(100, 170), Lugar(242, 170), Lugar(190, 50)], .amarillo, grosor: 7), ve: "Un triángulo."),
                Frase("Si queda abierto o un lado es curvo, ~no es~.", [.linea("M130 356H40L92 256L116 300", .rosa, grosor: 7), .linea("M38 372L132 262", grosor: 6, en: 1.2, dura: 0.3), .linea("M206 340H306L256 246Q190 280 206 340", .rosa, grosor: 7, en: 0.5), .linea("M206 362L306 256", grosor: 6, en: 1.4, dura: 0.3)], ve: "Una figura abierta y otra con un lado curvo, tachadas."),
            ]),
            Paso(frases: [
                Frase("Tiene 3 lados: *AB, BC y CA*.", juntar(Trazo.figura([tA, tB, tC], .amarillo, grosor: 7), letras(en: 0.9)).fijos, ve: "Un triángulo con las letras A, B y C en sus puntas."),
                Frase("3 vértices: ~A, B y C~.", [tA, tB, tC].enumerated().map { i, p in Trazo.bola(p, .rosa, r: 12, en: Double(i) * 0.3).comoFijo }, ve: "Las tres puntas, marcadas."),
                Frase("Y en cada vértice, *un ángulo*.", juntar([.abre(tB, 46, 61, .gis), .abre(tC, 46, 61, giro: 119, .gis, en: 0.3), .abre(tA, 46, 58, giro: 241, .gis, en: 0.6)], [tA, tB, tC].map { .bola($0, .rosa, r: 12, en: 0.7) }), ve: "Los tres ángulos, pintados."),
            ]),
            Paso(frases: [
                Frase("Se llama triángulo ABC. También se escribe *△ABC*.", juntar(Trazo.figura([tA, tB, tC]), letras(), [.texto("△ABC", 92, 390, 42, .amarillo, en: 0.9)]).fijos, ve: "Triángulo ABC."),
                Frase("Puedes empezar por cualquiera: ~△BCA~ es el mismo.", [.texto("△BCA", 250, 390, 42, .rosa)], ve: "Triángulo BCA."),
            ]),
            Paso(frases: [
                Frase("El lado que no toca a A es BC. Está *enfrente de A*.", juntar(Trazo.figura([kA, kB, kC], grosor: 6), [.seg(kB, kC, .amarillo, grosor: 10, en: 0.7), .bola(kA, .rosa, r: 11, en: 1), .letra("A", kA, -28, 6, .rosa), .letra("B", kB, -22, 14), .letra("C", kC, 22, 14)]).fijos, ve: "Un triángulo angosto. El lado BC, enfrente de A, está en amarillo."),
                Frase("Si A se abre más, ~el lado de enfrente crece~. ¡Como el acordeón!", juntar(Trazo.figura([Lugar(171, 268), Lugar(50, 356), Lugar(292, 356)], grosor: 6), [.seg(Lugar(50, 356), Lugar(292, 356), .rosa, grosor: 10, en: 0.7), .letra("A", Lugar(171, 268), 0, -16, .rosa, en: 0.7)]), ve: "Otro triángulo con los mismos lados junto a A, pero más abierto. El de enfrente es más largo."),
            ]),
            Paso(frases: [
                Frase("¿Cuál lado está *enfrente de B*? Tócalo.", juntar(Trazo.figura([tA, tB, tC]), letras(), [.bola(tB, .amarillo, r: 12, en: 0.8)]), ve: "El triángulo ABC con un lugar para tocar en cada lado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(110, 190), (171, 300), (232, 190)], correcto: 2, marca: "CA",
                              bien: "¡Eso! CA es el que no toca a B.", casi: "Casi. Ese lado sí toca a B.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y con la punta para abajo? ¿Sigue siendo triángulo?", Trazo.figura([Lugar(60, 130), Lugar(282, 130), Lugar(171, 320)], .rosa, grosor: 7), ve: "Un triángulo de cabeza."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Sí: tiene *3 lados* derechos y cierran.", Trazo.figura([Lugar(40, 70), Lugar(170, 70), Lugar(105, 180)], .amarillo, grosor: 7).fijos, ve: "El triángulo de cabeza."),
                Frase("De cabeza, flaco o chiquito: ~sigue siendo triángulo~.", juntar(Trazo.figura([Lugar(210, 190), Lugar(306, 60), Lugar(322, 90)], .rosa, grosor: 7), Trazo.figura([Lugar(60, 340), Lugar(110, 340), Lugar(80, 296)], .rosa, grosor: 7, en: 0.4), Trazo.figura([Lugar(170, 350), Lugar(320, 350), Lugar(190, 250)], .rosa, grosor: 7, en: 0.8)), ve: "Tres triángulos más: uno flaco, uno chiquito y uno inclinado."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Junta las puntas y cierra el triángulo", tipo: .cerrar(Palitos(6, 5, 4)),
                      guia: "Jala los círculos azules hasta que se toquen.", casi: "Sí se puede. Acerca una punta a la otra.", bien: "Tres lados que cierran: ya no se mueve."),
            Ejercicio(instruccion: "¿Cuál sí es un triángulo?", tipo: .angulos(Angulos(figuras: [
                .figura(Poligono(puntos: [Lugar(0, 60), Lugar(110, 60), Lugar(70, 0)], abierta: true, ve: "Tres lados que no cierran")),
                .figura(Poligono(puntos: [Lugar(0, 0), Lugar(190, 14), Lugar(120, 66)], ve: "Tres lados derechos que cierran, inclinado")),
                .figura(Poligono(puntos: [Lugar(0, 70), Lugar(120, 70), Lugar(60, 0)], curva: true, ve: "Tres lados, uno de ellos curvo")),
            ], toques: [1])),
                      guia: "Tres lados derechos, y que cierren.", casi: "Casi. Revisa si cierra y si sus lados son derechos.", bien: "Está inclinado, pero es un triángulo."),
            Ejercicio(instruccion: "¿Qué otro nombre le queda a △PQR?", tipo: .elegir(["△RPQ", "△PQS", "△PRS"], correcta: 0),
                      guia: "Puedes empezar por cualquier vértice.", casi: "Casi. Tiene que llevar las mismas tres letras.", bien: "Las mismas letras: el mismo triángulo."),
            Ejercicio(instruccion: "¿Qué lado está enfrente de M?", tipo: .mira(Lamina(juntar(Trazo.figura([Lugar(90, 122), Lugar(250, 122), Lugar(210, 24)]), [.bola(Lugar(90, 122), .amarillo, r: 9), .letra("M", Lugar(90, 122), -26, 12), .letra("N", Lugar(250, 122), 26, 12), .letra("P", Lugar(210, 24), 26, 14)]), ve: "Un triángulo con las letras M, N y P. La M está marcada."), .elegir(["NP", "MN", "MP"], correcta: 0)),
                      guia: "Es el lado que no toca a M.", casi: "Casi. Ese lado lleva la M: sí la toca.", bien: "NP no lleva la M: está enfrente."),
            Ejercicio(instruccion: "Sin medir, ¿cuál lado es el más largo?", tipo: .mira(Lamina(juntar(Trazo.figura([Lugar(130, 40), Lugar(48, 122), Lugar(286, 122)]), [.abre(Lugar(130, 40), 26, 108, giro: 225, .amarillo), .letra("A", Lugar(130, 40), 0, -10, .gis, 28), .letra("B", Lugar(48, 122), -22, 12, .gis, 28), .letra("C", Lugar(286, 122), 22, 12, .gis, 28)]), ve: "El triángulo ABC. El ángulo A es el que más se abre."), .elegir(["BC", "AB", "CA"], correcta: 0)),
                      guia: "Busca el ángulo que más se abre.", casi: "Casi. El más largo está enfrente del más abierto.", bien: "¡Listo! BC está enfrente de A, el más abierto."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura([Lugar(110, 20), Lugar(40, 108), Lugar(190, 108)]), [.seg(Lugar(40, 108), Lugar(190, 108), .amarillo, grosor: 8), .bola(Lugar(110, 20), .rosa, r: 8), .letra("A", Lugar(110, 20), -24, 12, .rosa, 26), .letra("B", Lugar(40, 108), -20, 10, .gis, 26), .letra("C", Lugar(190, 108), 20, 10, .gis, 26), .texto("△ABC", 274, 56, 32), .texto("BC: enfrente", 270, 92, 20, .amarillo), .texto("de A", 270, 118, 20, .rosa)]),
            descripcion: "El triángulo ABC. El lado BC está enfrente del vértice A.",
            ideas: [.init(titulo: "3 lados, 3 vértices y 3 ángulos.", detalle: "Los lados son derechos y cierran"), .init(titulo: "Más se abre un ángulo, más largo el de enfrente.", detalle: "Enfrente de A está el lado BC")],
            errorComun: "Pensar que siempre tiene la punta hacia arriba."),
        sigue: "Sigue: ¿tres palitos siempre cierran?")

    private static let tA = Lugar(171, 80), tB = Lugar(50, 300), tC = Lugar(292, 300)
    private static func letras(en inicio: Double = 0) -> [Trazo] { [.letra("A", tA, 34, 6, en: inicio), .letra("B", tB, -14, 44, en: inicio), .letra("C", tC, 14, 44, en: inicio)] }
    /// Un triángulo angosto, con dos lados de 150.
    private static let kA = Lugar(171, 44), kB = Lugar(122, 186), kC = Lugar(220, 186)
}

// MARK: Dibujos con gis

extension Trazo {
    /// Una figura cerrada de lados derechos.
    static func figura(_ puntos: [Lugar], _ tinta: Tinta = .gis, grosor: Double = 5, en inicio: Double = 0) -> [Trazo] {
        puntos.indices.map { i in seg(puntos[i], puntos[(i + 1) % puntos.count], tinta, grosor: grosor, en: inicio + Double(i) * 0.25, dura: 0.25) }
    }

    /// Una figura de palitos: gruesos y con un broche en cada punta.
    static func palos(_ puntos: [Lugar], _ tinta: Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        figura(puntos, tinta, grosor: 11, en: inicio) + puntos.map { bola($0, .gis, r: 8, en: inicio + 0.25 * Double(puntos.count)) }
    }
}
