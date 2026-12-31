import Foundation

// Triángulos y cuadriláteros: el círculo que pasa por los vértices y el que toca los lados.
extension Leccion {
    static let mediatricesYBisectrices = Leccion(
        titulo: "Mediatrices y bisectrices",
        saludo: "Cada triángulo esconde dos círculos. ¡Vamos por ellos!",
        promesa: "Vas a hallar el círculo de afuera y el de adentro.",
        idea: "Mediatrices: 3 vértices. Bisectrices: 3 lados.",
        pasos: [
            Paso(frases: [
                Frase("¿Te acuerdas? *La mediatriz* parte un lado a la mitad, a 90°.", juntar([.seg(sB, sC), .letra("B", sB, -24, 12), .letra("C", sC, 24, 12), .seg(Lugar(171, 90), Lugar(171, 370), .amarillo, grosor: 6, en: 0.6), .cuadrito(Lugar(171, 300), 24, en: 1)], Trazo.rayitas(sB, Lugar(171, 300), 2, en: 1.2), Trazo.rayitas(Lugar(171, 300), sC, 2, en: 1.2)).fijos, ve: "El lado B C y su mediatriz, que lo cruza a la mitad y a 90 grados."),
                Frase("Todos sus puntos están ~igual de lejos de B y de C~.", [.bola(sP, .rosa, r: 11), .seg(sP, sB, .rosa, en: 0.3), .seg(sP, sC, .rosa, en: 0.6)], ve: "Un punto de la mediatriz con dos rayas iguales, una a B y otra a C."),
            ]),
            Paso(frases: [
                Frase("Traza la mediatriz de *AB* y la de *BC*. Se cruzan en O.", juntar(abc, [.seg(cAB.hacia(cO, -0.35), cAB.hacia(cO, 1.2), .amarillo, en: 0.6), .seg(cBC.hacia(cO, -0.5), cBC.hacia(cO, 1.6), .amarillo, en: 1.1), .bola(cO, .amarillo, r: 10, en: 1.6), .letra("O", cO, 26, -12, .amarillo, 34, en: 1.7)]).fijos, ve: "El triángulo A B C con dos mediatrices que se cruzan en el punto O."),
                Frase("O está igual de lejos de A y B, y de B y C: ~¡de los tres!~", [.seg(cO, cA, .rosa), .seg(cO, cB, .rosa, en: 0.3), .seg(cO, cC, .rosa, en: 0.6)], ve: "Tres rayas iguales van de O a los tres vértices."),
            ]),
            Paso(frases: [
                Frase("Clava el compás en O y ábrelo *hasta A*.", juntar(abc, [.bola(cO, .amarillo, r: 10), .letra("O", cO, 0, 40, .amarillo, 34), .seg(cO, cA, .amarillo, en: 0.5)]).fijos, ve: "De O sale una raya hasta el vértice A."),
                Frase("El círculo pasa ~por los 3 vértices~. O es el *circuncentro*.", [.arco(cO, cO.distancia(a: cA), 90, 450, .rosa, grosor: 5, dura: 1), .texto("circuncentro", 171, 392, 34, .amarillo, en: 0.9)], ve: "Un círculo pasa por A, por B y por C. Su centro se llama circuncentro."),
            ]),
            Paso(frases: [
                Frase("¿Para qué? Un pozo *igual de lejos de tres casas*.", [.bola(cA, .gis, r: 13), .bola(cB, .gis, r: 13, en: 0.3), .bola(cC, .gis, r: 13, en: 0.6), .texto("casa", cA.x, cA.y - 24, 28, en: 0.2), .texto("casa", cB.x, cB.y + 44, 28, en: 0.5), .texto("casa", cC.x, cC.y + 44, 28, en: 0.8)].fijos, ve: "Tres casas separadas."),
                Frase("Une las casas, traza dos mediatrices y ~ahí va el pozo~.", juntar(Trazo.figura([cA, cB, cC], .tenue), [.seg(cAB, cO, .amarillo, en: 0.6), .seg(cBC, cO, .amarillo, en: 0.8), .bola(cO, .rosa, r: 13, en: 1.1), .texto("pozo", 128, 254, 27, .rosa, en: 1.2)]), ve: "El pozo queda donde se cruzan las mediatrices."),
            ]),
            Paso(frases: [
                Frase("*La bisectriz* parte un ángulo a la mitad.", juntar(Trazo.angulo(bV, 270, 60), [.seg(bV, bV.a(280, 30), .amarillo, grosor: 6, en: 0.7), .mideEntre("30°", bV, bV.a(100, 0), bV.a(100, 30), 82, .gis, 24, en: 1), .mideEntre("30°", bV, bV.a(100, 30), bV.a(100, 60), 82, .gis, 24, en: 1)]).fijos, ve: "Un ángulo de 60 grados y su bisectriz, que deja 30 de cada lado."),
                Frase("Sus puntos están ~igual de lejos de los dos lados~.", juntar([.bola(bP, .rosa, r: 11)], Trazo.altura(bP, bV, bV.a(100, 0), .rosa, grosor: 5, cuadro: 16, en: 0.3), Trazo.altura(bP, bV.a(100, 60), bV, .rosa, grosor: 5, cuadro: 16, en: 0.7)), ve: "Un punto de la bisectriz. Dos rayas iguales caen derecho a cada lado del ángulo."),
            ]),
            Paso(frases: [
                Frase("Donde se cruzan *las bisectrices* estás igual de lejos de los 3 lados.", juntar(Trazo.figura([cA, cB, cC]), [.seg(cA, Lugar.cruce(cA, cI, cB, cC), .amarillo, en: 0.5), .seg(cB, Lugar.cruce(cB, cI, cA, cC), .amarillo, en: 0.9), .seg(cC, Lugar.cruce(cC, cI, cA, cB), .amarillo, en: 1.3)]).fijos, ve: "Las tres bisectrices se cruzan en un punto."),
                Frase("Ahí cabe un círculo justo: ~toca los 3 lados~. Es el *incentro*.", [.arco(cI, cB.y - cI.y, 90, 450, .rosa, grosor: 5, dura: 1), .bola(cI, .rosa, r: 10), .texto("incentro", 171, 350, 38, .amarillo, en: 0.9)], ve: "Un círculo adentro toca los tres lados. Su centro se llama incentro."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¡Siempre las confundo! ¿Cuál era cuál?", [.texto("mediatriz", 171, 180, 50, .amarillo), .texto("bisectriz", 171, 270, 50, .rosa, en: 0.5)], ve: "Dos palabras: mediatriz y bisectriz."),
            ], cara: .piensa, pose: .barbilla, boton: "Hay un truco"),
            Paso(frases: [
                Frase("*Mediatriz*: cruza la mitad de ~un lado~.", juntar([.texto("mediatriz", 246, 100, 36, .amarillo), .texto("un lado", 246, 142, 30)], [.seg(Lugar(30, 130), Lugar(150, 130), en: 0.3), .seg(Lugar(90, 60), Lugar(90, 190), .amarillo, grosor: 6, en: 0.7), .cuadrito(Lugar(90, 130), 18, en: 1)]).fijos, ve: "La mediatriz cruza un lado por la mitad."),
                Frase("*Bisectriz*: sale de un vértice y parte ~su ángulo~.", juntar([.texto("bisectriz", 246, 290, 36, .amarillo), .texto("un ángulo", 246, 332, 30)], Trazo.angulo(Lugar(36, 360), 130, 60, en: 0.3), [.seg(Lugar(36, 360), Lugar(36, 360).a(136, 30), .amarillo, grosor: 6, en: 0.8)]), ve: "La bisectriz sale de un vértice y parte el ángulo."),
            ]),
            Paso(frases: [
                Frase("¿Dónde clavas para que el círculo toque *los 3 vértices*?", juntar(Trazo.figura([cA, cB, cC]), [.seg(cAB.hacia(cO, -0.35), cAB.hacia(cO, 1.3), .tenue, en: 0.5), .seg(cBC.hacia(cO, -0.5), cBC.hacia(cO, 1.6), .tenue, en: 0.8)], Trazo.rayitas(cB, cBC, 2, .tenue, en: 1), Trazo.rayitas(cBC, cC, 2, .tenue, en: 1), Trazo.rayitas(cA, cAB, 1, .tenue, en: 1), Trazo.rayitas(cAB, cB, 1, .tenue, en: 1), [.bola(cBC, r: 10, en: 1.2), .bola(cO, r: 10, en: 1.3), .bola(cA, r: 10, en: 1.4)]), ve: "Un triángulo con dos mediatrices. Hay un punto en un vértice, otro en el cruce de las mediatrices y otro en la mitad de un lado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(cO.x, cO.y), (cBC.x, cBC.y), (cA.x, cA.y)], correcto: 0, marca: "O", bien: "¡Eso! Está igual de lejos de los tres.", casi: "Casi. Busca donde se cruzan las mediatrices."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traza el círculo que pasa por A, B y C", tipo: .construir(.circuncirculo(Lugar(150, 45), Lugar(85, 185), Lugar(255, 185), r: 120, guias: ["Desde A, jala hasta pasar la mitad de AB.", "Misma abertura: toca B.", "Misma abertura: toca C.", "Con la regla, une los cruces de A y B.", "Une también los cruces de B y C.", "Con el compás, jala de O, el cruce de tus rayas, hasta A."])),
                      guia: "Dos mediatrices te dan el centro.", casi: "Casi. Esa raya no es una mediatriz: une dos cruces iguales.", bien: "Pasa por los tres: O es el circuncentro."),
            Ejercicio(instruccion: "¿Qué recta es la amarilla?", tipo: .mira(Lamina(juntar(Trazo.figura(lB), [.seg(lB[0], lP, .amarillo), .mideEntre("30°", lB[0], lB[1], lP, 74, .gis, 20), .mideEntre("30°", lB[0], lP, lB[2], 72, .gis, 20)]), ve: "Un triángulo. Una raya amarilla sale de un vértice y deja 30 grados de cada lado."), .elegir(["Altura", "Bisectriz", "Mediatriz"], correcta: 1)),
                      guia: "Mira qué parte a la mitad.", casi: "Casi. Hay 30° de cada lado: ¿qué partió?", bien: "Parte el ángulo a la mitad: bisectriz."),
            Ejercicio(instruccion: "O es el circuncentro y OA mide 6 cm", tipo: .escribir([Cuenta("OB mide", 6, " cm"), Cuenta("OC mide", 6, " cm")]),
                      guia: "O es el centro del círculo de los 3 vértices.", casi: "Casi. O está igual de lejos de los tres vértices.", bien: "Los tres miden 6: por eso el círculo los toca."),
            Ejercicio(instruccion: "¿Qué trazas para el círculo de adentro?", tipo: .elegir(["Las mediatrices", "Las medianas", "Las bisectrices"], correcta: 2),
                      guia: "Tiene que quedar igual de lejos de los 3 lados.", casi: "Casi. ¿Cuál queda igual de lejos de dos lados?", bien: "Su cruce es el incentro: el círculo toca los 3 lados."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(dice: "Tracé la bisectriz de A: pasé por la mitad del lado de enfrente.", error: "Esa es la mediana", otras: ["Esa es la mediatriz", "Esa es la altura"], arregla: "Traza bien la bisectriz de A", .construir(.bisectriz(Lugar(60, 250), grados: 70, r: 105, guias: ["Desde A, jala sobre uno de los lados.", "Misma abertura: toca donde cortó un lado.", "Ahora toca donde cortó el otro lado.", "Con la regla, une A con el cruce."])), guia: "Parte el ángulo, no el lado.")),
                      guia: "¿Qué recta llega a la mitad del lado de enfrente?", casi: "Casi. Va de un vértice a la mitad de un lado.", bien: "¡Listo! La bisectriz parte el ángulo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aC), [.arco(aO, aO.distancia(a: aC[0]), 90, 450, .amarillo), .bola(aO, .amarillo, r: 5)], Trazo.figura(aD), [.arco(aI, aD[0].y - aI.y, 90, 450, .rosa), .bola(aI, .rosa, r: 5), .texto("mediatrices", 88, 132, 19, .amarillo), .texto("bisectrices", 248, 132, 19, .rosa)]),
            descripcion: "Un triángulo dentro de un círculo que toca sus vértices. Otro con un círculo adentro que toca sus lados.",
            ideas: [.init(titulo: "Mediatrices: círculo por los 3 vértices.", detalle: "Se cruzan en el circuncentro"), .init(titulo: "Bisectrices: círculo que toca los 3 lados.", detalle: "Se cruzan en el incentro")],
            errorComun: "Usar mediatrices para el círculo de adentro."),
        sigue: "Sigue: figuras de cuatro lados.")

    private static let sB = Lugar(50, 300), sC = Lugar(292, 300), sP = Lugar(171, 160)
    private static let cA = Lugar(150, 80), cB = Lugar(60, 280), cC = Lugar(290, 280), cAB = Lugar(150, 80).hacia(Lugar(60, 280), 0.5), cBC = Lugar(175, 280)
    private static let cO = centroDeAfuera([cB, cC, cA]), cI = centroDeAdentro([cB, cC, cA])
    private static let abc: [Trazo] = juntar(Trazo.figura([cA, cB, cC]), [.letra("A", cA, 0, -14), .letra("B", cB, -22, 20), .letra("C", cC, 22, 20)])
    private static let bV = Lugar(50, 330), bP = Lugar(50, 330).a(200, 30)
    private static let lB = Trazo.conAngulos(Lugar(80, 128), base: 180, 60, 45), lP = Lugar.cruce(Lugar(80, 128), Lugar(80, 128).a(100, 30), lB[1], lB[2])
    private static let aC = [Lugar(44, 86), Lugar(132, 86), Lugar(76, 14)], aO = centroDeAfuera(aC), aD = [Lugar(190, 106), Lugar(306, 106), Lugar(236, 12)], aI = centroDeAdentro(aD)

    /// Donde se cruzan las mediatrices.
    private static func centroDeAfuera(_ t: [Lugar]) -> Lugar {
        let m = t[0].hacia(t[1], 0.5), n = t[0].hacia(t[2], 0.5)
        return Lugar.cruce(m, m.a(50, t[0].rumbo(a: t[1]) + 90), n, n.a(50, t[0].rumbo(a: t[2]) + 90))
    }
    /// Donde se cruzan las bisectrices.
    private static func centroDeAdentro(_ t: [Lugar]) -> Lugar {
        let a = t[1].distancia(a: t[2]), b = t[0].distancia(a: t[2]), c = t[0].distancia(a: t[1]), s = a + b + c
        return Lugar((a * t[0].x + b * t[1].x + c * t[2].x) / s, (a * t[0].y + b * t[1].y + c * t[2].y) / s)
    }
}
