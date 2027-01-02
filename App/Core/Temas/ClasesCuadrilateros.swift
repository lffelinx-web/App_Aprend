import Foundation

// Triángulos y cuadriláteros: las figuras de cuatro lados y sus nombres.
extension Leccion {
    // MARK: Cuatro lados

    static let cuatroLados = Leccion(
        titulo: "Cuatro lados",
        saludo: "Puertas, canchas, pantallas… ¡todas tienen cuatro lados!",
        promesa: "Vas a saber cómo se llama cualquier figura de cuatro lados.",
        idea: "Cuenta cuántos pares de lados son paralelos.",
        pasos: [
            Paso(frases: [
                Frase("Cuatro lados derechos que cierran: *un cuadrilátero*.", Trazo.figura(qA, .amarillo, grosor: 7).fijos, ve: "Una figura de cuatro lados, todos distintos."),
                Frase("Se nombra dando la vuelta, sin saltarte vértices: ~ABCD~.", juntar(Trazo.nombres(qA, .rosa), [.texto("ABCD", 171, 394, 40, .rosa, en: 0.5)]), ve: "Las letras A, B, C y D en sus vértices, dando la vuelta."),
            ]),
            Paso(frases: [
                Frase("AB y CD no se tocan: son *lados opuestos*.", juntar(Trazo.figura(qA), Trazo.nombres(qA), [.seg(qA[0], qA[1], .amarillo, grosor: 10, en: 0.7), .seg(qA[2], qA[3], .amarillo, grosor: 10, en: 1.1)]).fijos, ve: "Los lados A B y C D, en amarillo. Están uno enfrente del otro."),
                Frase("BC y DA también. Siempre hay ~dos pares de opuestos~.", [.seg(qA[1], qA[2], .rosa, grosor: 10), .seg(qA[3], qA[0], .rosa, grosor: 10, en: 0.4)], ve: "Los lados B C y D A, en rosa. También están uno enfrente del otro."),
            ]),
            Paso(frases: [
                Frase("¿Te acuerdas? Las *paralelas* nunca se juntan.", juntar(Trazo.sinFin(Lugar(40, 90), Lugar(302, 90), dosLados: true), Trazo.sinFin(Lugar(40, 160), Lugar(302, 160), dosLados: true, en: 0.4), [.seg(Lugar(110, 92), Lugar(110, 158), .amarillo, grosor: 4, en: 0.9), .seg(Lugar(230, 92), Lugar(230, 158), .amarillo, grosor: 4, en: 1.1)]).fijos, ve: "Dos rectas que siguen y siguen, siempre igual de separadas."),
                Frase("Dos lados con la misma flechita ~son paralelos~.", juntar([.seg(Lugar(60, 340), Lugar(280, 340)), .seg(Lugar(110, 250), Lugar(250, 250), en: 0.3)], Trazo.paralelos(Lugar(60, 340), Lugar(280, 340), 1, .rosa, en: 0.8), Trazo.paralelos(Lugar(110, 250), Lugar(250, 250), 1, .rosa, en: 1.1)), ve: "Dos lados, uno arriba del otro, con una flechita igual en medio."),
            ]),
            Paso(frases: [
                Frase("Revisa los pares. AB y CD: *paralelos*.", juntar(Trazo.figura(pA, grosor: 6), Trazo.nombres(pA), Trazo.paralelos(pA[0], pA[1], en: 0.9), Trazo.paralelos(pA[3], pA[2], en: 1.2)).fijos, ve: "Una figura inclinada. Los lados A B y C D tienen una flechita."),
                Frase("BC y DA: también. ~Dos pares~: es un *paralelogramo*.", juntar(Trazo.paralelos(pA[1], pA[2], 2, .rosa), Trazo.paralelos(pA[0], pA[3], 2, .rosa, en: 0.3), [.texto("paralelogramo", 171, 382, 40, .amarillo, en: 0.8)]), ve: "Los lados B C y D A tienen dos flechitas. Se llama paralelogramo."),
            ]),
            Paso(frases: [
                Frase("Aquí *solo un par* es paralelo: es un trapecio.", juntar(Trazo.figura(tA, grosor: 6), Trazo.paralelos(tA[0], tA[1], en: 0.8), Trazo.paralelos(tA[3], tA[2], en: 1.1), [.texto("trapecio", 171, 392, 40, .amarillo, en: 1.4)]).fijos, ve: "Una figura con el lado de arriba y el de abajo paralelos. Se llama trapecio."),
                Frase("Alarga los otros dos: ~se juntan~. No son paralelos.", [.seg(tA[0], Lugar.cruce(tA[0], tA[3], tA[1], tA[2]), .rosa), .seg(tA[1], Lugar.cruce(tA[0], tA[3], tA[1], tA[2]), .rosa, en: 0.4), .bola(Lugar.cruce(tA[0], tA[3], tA[1], tA[2]), .rosa, r: 10, en: 0.8)], ve: "Los lados inclinados, alargados, se juntan arriba."),
            ]),
            Paso(frases: [
                Frase("¿Ningún par es paralelo? Es un *trapezoide*.", juntar(Trazo.figura(zA, grosor: 6), [.texto("trapezoide", 171, 206, 38, .amarillo, en: 1.1)]).fijos, ve: "Una figura con todos sus lados en distinta dirección. Se llama trapezoide."),
                Frase("Cuenta los pares y ~ya tienes el nombre~.", [.texto("2 pares: paralelogramo", 171, 276, 31, .rosa), .texto("1 par: trapecio", 171, 326, 31, .rosa, en: 0.4), .texto("ninguno: trapezoide", 171, 376, 31, .rosa, en: 0.8)], ve: "Dos pares, paralelogramo. Un par, trapecio. Ninguno, trapezoide."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y si no trae flechitas? A ojo no estoy segura.", [.seg(Lugar(40, 150), Lugar(300, 158), grosor: 7), .seg(Lugar(40, 270), Lugar(300, 258), grosor: 7, en: 0.4)], ve: "Dos lados que casi parecen paralelos."),
            ], cara: .piensa, pose: .barbilla, boton: "Se mide"),
            Paso(frases: [
                Frase("Mide qué tan separados están *en dos lugares*, a 90°.", juntar([.seg(Lugar(40, 60), Lugar(302, 60)), .seg(Lugar(40, 160), Lugar(302, 160), en: 0.3)], medidas(60, 160, 60, 160, "4 cm", "4 cm", .amarillo, 0.7)).fijos, ve: "Dos lados con 4 centímetros de separación en dos lugares."),
                Frase("¿Sale igual? Son paralelos. ~¿Cambia? No lo son~.", juntar([.seg(Lugar(40, 251), Lugar(302, 278)), .seg(Lugar(40, 360), Lugar(302, 360), en: 0.3)], medidas(260, 360, 273, 360, "4 cm", "3.5 cm", .rosa, 0.7)), ve: "Otros dos lados: 4 centímetros en un lugar y 3.5 en el otro."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *el trapecio*? Cuenta los pares y tócalo.", juntar(Trazo.figura(oA), Trazo.paralelos(oA[0], oA[1], en: 0.8), Trazo.paralelos(oA[3], oA[2], en: 0.8), Trazo.paralelos(oA[1], oA[2], 2, .rosa, en: 1), Trazo.paralelos(oA[0], oA[3], 2, .rosa, en: 1), Trazo.figura(oB, en: 0.3), Trazo.figura(oC, en: 0.6), Trazo.paralelos(oC[0], oC[1], en: 1.4), Trazo.paralelos(oC[3], oC[2], en: 1.4)), ve: "Tres figuras: una con dos pares de lados paralelos, otra con ninguno y otra, inclinada, con un solo par."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [oA, oB, oC].map { let c = Lugar.centro($0); return (c.x, c.y) }, correcto: 2, marca: "sí", bien: "¡Eso! Está inclinado, pero tiene un solo par.", casi: "Casi. Cuenta los pares de flechitas."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál es un paralelogramo?", tipo: .angulos(Angulos(figuras: [
                .figura(Poligono(puntos: [Lugar(0, 70), Lugar(130, 70), Lugar(90, 0), Lugar(36, 0)], ve: "Cuatro lados. Solo el de arriba y el de abajo son paralelos")),
                .figura(Poligono(puntos: [Lugar(0, 56), Lugar(110, 74), Lugar(84, 0), Lugar(18, 14)], ve: "Cuatro lados sin ningún par de paralelos")),
                .figura(Poligono(puntos: [Lugar(0, 70), Lugar(96, 70), Lugar(136, 0), Lugar(40, 0)], ve: "Cuatro lados. Los opuestos son paralelos")),
            ], toques: [2])),
                      guia: "Busca dos pares de lados paralelos.", casi: "Casi. Imagina sus lados alargados: ¿se juntan?", bien: "Sus dos pares de opuestos son paralelos."),
            Ejercicio(instruccion: "En ABCD, ¿qué lado es opuesto a BC?", tipo: .mira(Lamina(juntar(Trazo.figura(lA), Trazo.nombres(lA, .gis, 26, lejos: 18), [.seg(lA[1], lA[2], .amarillo, grosor: 8)]), ve: "Una figura de cuatro lados con las letras A, B, C y D. El lado B C está marcado."), .elegir(["AB", "DA", "CD"], correcta: 1)),
                      guia: "Es el que no toca a BC.", casi: "Casi. Ese comparte un vértice con BC.", bien: "DA no lleva ni la B ni la C."),
            Ejercicio(instruccion: "¿Son paralelos AB y CD?", tipo: .mira(Lamina(juntar([.seg(Lugar(50, 128), Lugar(294, 128)), .seg(Lugar(90, 38), Lugar(264, 38))], Trazo.nombres([Lugar(50, 128), Lugar(294, 128), Lugar(264, 38), Lugar(90, 38)], .gis, 24, lejos: 18), [.seg(Lugar(130, 38), Lugar(130, 128), .amarillo, grosor: 4), .seg(Lugar(220, 38), Lugar(220, 128), .amarillo, grosor: 4), .texto("5 cm", 160, 92, 24, .amarillo), .texto("5 cm", 250, 92, 24, .amarillo)]), ve: "Los lados A B y C D. En dos lugares, su separación es de 5 centímetros."), .elegir(["Sí: no cambia la separación", "No: uno es más corto", "No: no se tocan"], correcta: 0)),
                      guia: "Mira la separación en los dos lugares.", casi: "Casi. Lo que importa es la separación.", bien: "5 cm en un lugar y 5 cm en el otro: paralelos."),
            Ejercicio(instruccion: "Solo AB y CD son paralelos. ¿Qué figura es?", tipo: .elegir(["Trapezoide", "Paralelogramo", "Trapecio"], correcta: 2),
                      guia: "Cuenta los pares de paralelos.", casi: "Casi. ¿Cuántos pares hay: 2, 1 o ninguno?", bien: "Un solo par: trapecio."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .mira(Lamina(juntar(Trazo.figura(lG), Trazo.paralelos(lG[0], lG[1]), Trazo.paralelos(lG[3], lG[2]), Trazo.paralelos(lG[1], lG[2], 2, .rosa), Trazo.paralelos(lG[0], lG[3], 2, .rosa)), ve: "Una figura inclinada con dos pares de lados paralelos."), .corregir(Correccion(
                dice: "Está todo chueco: es un trapezoide.",
                error: "Sí tiene lados paralelos", otras: ["Le falta un lado", "Sus lados no cierran"],
                arregla: "¿Qué figura es?", .elegir(["Paralelogramo", "Trapecio", "Trapezoide"], correcta: 0), guia: "Cuenta los pares de flechitas."))),
                      guia: "Mira las flechitas, no cómo está acomodada.", casi: "Casi. Cuenta sus lados y sus flechitas.", bien: "¡Listo! Aunque esté girado, tiene dos pares."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aA), Trazo.paralelos(aA[0], aA[1]), Trazo.paralelos(aA[3], aA[2]), Trazo.paralelos(aA[1], aA[2], 2, .rosa), Trazo.paralelos(aA[0], aA[3], 2, .rosa), Trazo.figura(aB), Trazo.paralelos(aB[0], aB[1]), Trazo.paralelos(aB[3], aB[2]), Trazo.figura(aC), [.texto("paralelogramo", 60, 128, 17), .texto("trapecio", 174, 128, 17), .texto("trapezoide", 280, 128, 17)]),
            descripcion: "Un paralelogramo, con dos pares de lados paralelos; un trapecio, con uno; y un trapezoide, con ninguno.",
            ideas: [.init(titulo: "Paralelogramo: 2 pares de lados paralelos.", detalle: "Trapecio: 1 par. Trapezoide: ninguno"), .init(titulo: "Para saberlo, mide la separación.", detalle: "Si no cambia, los lados son paralelos")],
            errorComun: "Dar el nombre por cómo está acomodado."),
        sigue: "Sigue: los cuatro paralelogramos más famosos.")

    private static let qA = [Lugar(56, 300), Lugar(290, 330), Lugar(244, 110), Lugar(110, 70)], pA = Lugar.paralelogramo(Lugar(44, 290), 176, 190, 66), tA = [Lugar(50, 340), Lugar(300, 340), Lugar(226, 200), Lugar(116, 200)]
    private static let zA = [Lugar(80, 150), Lugar(280, 160), Lugar(236, 50), Lugar(120, 30)]
    private static let oA = Lugar.paralelogramo(Lugar(24, 160), 110, 110, 70), oB = [Lugar(196, 176), Lugar(322, 146), Lugar(292, 60), Lugar(222, 34)], oC = Lugar.girada([Lugar(80, 360), Lugar(250, 360), Lugar(208, 270), Lugar(122, 270)], 24)
    private static let lA = [Lugar(90, 122), Lugar(256, 112), Lugar(224, 30), Lugar(114, 40)], lG = Lugar.girada(Lugar.paralelogramo(Lugar(97, 106), 116, 68, 60), 24)
    private static let aA = Lugar.paralelogramo(Lugar(12, 98), 72, 76, 70), aB = [Lugar(124, 98), Lugar(226, 98), Lugar(198, 30), Lugar(148, 30)], aC = [Lugar(242, 92), Lugar(324, 102), Lugar(304, 40), Lugar(262, 22)]
    /// La separación de dos lados en dos lugares, con lo que mide.
    private static func medidas(_ a: Double, _ b: Double, _ c: Double, _ d: Double, _ una: String, _ otra: String, _ tinta: Trazo.Tinta, _ inicio: Double) -> [Trazo] {
        [.seg(Lugar(90, a), Lugar(90, b), tinta, en: inicio), .cuadrito(Lugar(90, b), 16, tinta, en: inicio + 0.3), .texto(una, 134, (a + b) / 2 + 6, 28, tinta, en: inicio + 0.3),
         .seg(Lugar(220, c), Lugar(220, d), tinta, en: inicio + 0.5), .cuadrito(Lugar(220, d), 16, tinta, en: inicio + 0.8), .texto(otra, 270, (c + d) / 2 + 6, 28, tinta, en: inicio + 0.8)]
    }

    // MARK: Cuadrado, rectángulo, rombo y romboide

    static let cuatroParalelogramos = Leccion(
        titulo: "Cuatro paralelogramos",
        saludo: "Cuadrado, rectángulo, rombo y romboide: ¡familia completa!",
        promesa: "Vas a distinguirlos con solo dos preguntas.",
        idea: "Pregunta por sus lados y por sus ángulos.",
        pasos: [
            Paso(frases: [
                Frase("En un paralelogramo, desliza AD *sin girarlo*.", juntar(Trazo.figura(bA), Trazo.nombres(bA), [.seg(bA[0], bA[3], .amarillo, grosor: 10, en: 0.7), .flecha(116, 206, 206, 206, .amarillo, en: 1.2)]).fijos, ve: "Un paralelogramo A B C D. Una flecha empuja el lado A D hacia la derecha."),
                Frase("Cae justo sobre BC. Por eso ~los opuestos miden igual~.", juntar([.seg(bA[1], bA[2], .rosa, grosor: 10)], Trazo.iguales(bA, 1, 2, en: 0.5)), ve: "El lado A D cae sobre B C. Los lados opuestos llevan las mismas rayitas."),
            ]),
            Paso(frases: [
                Frase("Hay cuatro con nombre propio. Haz *dos preguntas*.", [Trazo.texto("1", 40, 130, 60, .amarillo), Trazo.texto("2", 40, 290, 60, .amarillo, en: 0.3)].fijos, ve: "Los números 1 y 2."),
                Frase("¿Sus *4 lados* miden igual?", [Trazo.texto("¿4 lados iguales?", 196, 124, 36)].fijos, ve: "Primera pregunta: ¿cuatro lados iguales?"),
                Frase("¿Sus ~4 ángulos~ son rectos?", [.texto("¿4 ángulos rectos?", 196, 284, 34, .rosa)], ve: "Segunda pregunta: ¿cuatro ángulos rectos?"),
            ]),
            Paso(frases: [
                Frase("Lados: no. Ángulos rectos: sí. Es un *rectángulo*.", juntar(Trazo.figura(rA, grosor: 6), Trazo.rectos(rA, en: 0.8), [.texto("rectángulo", 171, 378, 42, .amarillo, en: 1.3)]).fijos, ve: "Una figura con sus cuatro ángulos rectos. Se llama rectángulo."),
                Frase("¿Para qué sirve? Mides 2 lados y ~ya sabes los 4~.", [.medida("8", rA[0], rA[1], adentro: Lugar.centro(rA), .gis, 36), .medida("5", rA[1], rA[2], adentro: Lugar.centro(rA), .gis, 36, en: 0.2), .medida("8", rA[2], rA[3], adentro: Lugar.centro(rA), .rosa, 36, en: 0.7), .medida("5", rA[3], rA[0], adentro: Lugar.centro(rA), .rosa, 36, en: 0.9)], ve: "Dos lados miden 8 y 5. Sus opuestos también miden 8 y 5."),
            ]),
            Paso(frases: [
                Frase("Lados: sí. Ángulos rectos: no. Es un *rombo*.", juntar(Trazo.palos(oP, .amarillo), Trazo.iguales(oP, 1, 1, en: 1.3), [.texto("rombo", 171, 378, 42, .amarillo, en: 1.6)]).fijos, ve: "Una figura de palitos, todos iguales, inclinada. Se llama rombo."),
                Frase("Es el cuadrado de palitos cuando ~lo ladeas~.", juntar(Trazo.figura([oP[0], oP[1], Lugar(oP[1].x, oP[1].y - 160), Lugar(oP[0].x, oP[0].y - 160)], .tenue, grosor: 4), Trazo.giro(x: oP[0].x, y: oP[0].y, r: 130, de: 88, a: 68, .rosa, en: 0.7)), ve: "Atrás se ve el cuadrado que era antes de ladearse."),
            ]),
            Paso(frases: [
                Frase("¿Sí a las dos? Es un *cuadrado*.", juntar(Trazo.figura(cA, .amarillo, grosor: 6), Trazo.iguales(cA, 1, 1, en: 0.8), Trazo.rectos(cA, 18, .gis, en: 1.1), [.texto("cuadrado", 91, 236, 32, .amarillo, en: 1.4)]).fijos, ve: "Una figura con cuatro lados iguales y cuatro ángulos rectos: un cuadrado."),
                Frase("¿No a las dos? Es un ~romboide~.", juntar(Trazo.figura(dA, .rosa, grosor: 6), Trazo.iguales(dA, 1, 2, en: 0.8), [.texto("romboide", 236, 390, 32, .rosa, en: 1.2)]), ve: "Una figura inclinada con lados de dos tamaños: un romboide."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Un momento… ¿el cuadrado también es rectángulo?", juntar(Trazo.figura(eA, .rosa, grosor: 7), [.texto("¿?", 171, 224, 70, .rosa, en: 0.9)]), ve: "Un cuadrado con un signo de interrogación."),
            ], cara: .piensa, pose: .barbilla, boton: "Revísalo", estelaSonrie: true),
            Paso(frases: [
                Frase("Un rectángulo pide *4 ángulos rectos*. ¡Los tiene!", juntar(Trazo.figura(eA, grosor: 6), Trazo.rectos(eA, 28, en: 0.7)).fijos, ve: "El cuadrado con sus cuatro ángulos rectos marcados."),
                Frase("Un rombo pide ~4 lados iguales~. ¡También!", Trazo.iguales(eA, 1, 1, .rosa).fijos, ve: "El cuadrado con sus cuatro lados iguales marcados."),
                Frase("El cuadrado es *rectángulo y rombo* a la vez.", [.texto("rectángulo y rombo", 171, 374, 36, .amarillo)], ve: "Es rectángulo y rombo."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("¿Cuál es *el rombo*? Fíjate en las rayitas y tócalo.", juntar(Trazo.figura(uA), Trazo.iguales(uA, 1, 2, .amarillo, en: 1), Trazo.figura(uB, en: 0.3), Trazo.iguales(uB, 1, 1, .amarillo, en: 1.2), Trazo.figura(uC, en: 0.6), Trazo.iguales(uC, 2, 1, .amarillo, en: 1.4), Trazo.rectos(uC, 18, .rosa, en: 1.8)), ve: "Tres figuras: una inclinada con lados de dos tamaños, otra con los cuatro lados iguales y un rectángulo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [uA, uB, uC].map { let c = Lugar.centro($0); return (c.x, c.y) }, correcto: 1, marca: "sí", bien: "¡Eso! Sus 4 lados llevan la misma rayita.", casi: "Casi. El rombo tiene los 4 lados iguales."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Completa el paralelogramo ABCD", tipo: .construir(.paralelogramo(Lugar(70, 220), Lugar(230, 220), Lugar(275, 110), guias: ["Mide BC: desde B, jala hasta C.", "Misma abertura: toca A. Ahí va el lado AD.", "Ahora mide AB: desde B, jala hasta A.", "Misma abertura: toca C. Ahí va el lado CD.", "Con la regla, une A con el cruce de arriba.", "Une C con ese mismo cruce."])),
                      guia: "Los lados opuestos miden igual: cópialos.", casi: "Casi. AD mide lo que BC, y CD lo que AB.", bien: "Los opuestos miden igual: por eso cierra en D."),
            Ejercicio(instruccion: "ABCD es rectángulo. ¿Cuánto miden CD y DA?", tipo: .mira(Lamina(juntar(Trazo.figura(lR), Trazo.rectos(lR, 14), Trazo.nombres(lR, .gis, 24, lejos: 18), [.medida("9 cm", lR[0], lR[1], adentro: Lugar.centro(lR), .amarillo, 24, lejos: 18), .medida("4 cm", lR[1], lR[2], adentro: Lugar.centro(lR), .amarillo, 24, lejos: 34)]), ve: "El rectángulo A B C D. A B mide 9 centímetros y B C mide 4."), .escribir([Cuenta("CD mide", 9, " cm"), Cuenta("DA mide", 4, " cm")])),
                      guia: "Busca el opuesto de cada lado.", casi: "Casi. CD está enfrente de AB; DA, enfrente de BC.", bien: "Con dos medidas supiste las cuatro."),
            Ejercicio(instruccion: "Lados iguales, sin ángulos rectos. ¿Qué es?", tipo: .elegir(["Rectángulo", "Romboide", "Rombo"], correcta: 2),
                      guia: "Haz las dos preguntas.", casi: "Casi. ¿Cuál tiene los 4 lados iguales?", bien: "4 lados iguales, sin ángulos rectos: rombo."),
            Ejercicio(instruccion: "Un cuadrado también es…", tipo: .elegir(["Trapecio y romboide", "Rectángulo y rombo", "Solo rectángulo"], correcta: 1),
                      guia: "¿Qué pide cada nombre?", casi: "Casi. Revisa sus lados y también sus ángulos.", bien: "Tiene los 4 ángulos rectos y los 4 lados iguales."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .mira(Lamina(juntar(Trazo.figura(lC), Trazo.iguales(lC, 1, 1, .gis), Trazo.rectos(lC, 14)), ve: "Un cuadrado parado en una punta, con sus lados iguales y sus ángulos rectos marcados."), .corregir(Correccion(
                dice: "Lo giré y dejó de ser cuadrado.",
                error: "Girarlo no cambia sus ángulos", otras: ["Sus lados ya no son iguales", "Ahora le falta un lado"],
                arregla: "¿Qué nombre le queda mejor?", .elegir(["Cuadrado", "Romboide", "Trapecio"], correcta: 0), guia: "Lados iguales: sí. Ángulos rectos: sí."))),
                      guia: "Mira las marcas de sus lados y de sus ángulos.", casi: "Casi. Las marcas dicen que siguen iguales.", bien: "¡Listo! Parado o de punta, es un cuadrado."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aR), Trazo.rectos(aR, 11), Trazo.figura(aS), Trazo.iguales(aS, 1, 1, largo: 6), Trazo.figura(aT), Trazo.iguales(aT, 1, 1, largo: 6), Trazo.rectos(aT, 11), Trazo.figura(aU), Trazo.iguales(aU, 1, 2, largo: 6), [.texto("rectángulo", 46, 122, 17), .texto("rombo", 134, 122, 17), .texto("cuadrado", 212, 122, 17), .texto("romboide", 290, 122, 17)]),
            descripcion: "Un rectángulo, un rombo, un cuadrado y un romboide, con sus lados iguales y sus ángulos rectos marcados.",
            ideas: [.init(titulo: "¿4 lados iguales? ¿4 ángulos rectos?", detalle: "Lados: rombo. Ángulos: rectángulo"), .init(titulo: "El cuadrado cumple las dos.", detalle: "También es rectángulo y rombo")],
            errorComun: "Creer que un cuadrado girado ya no es cuadrado."),
        sigue: "Sigue: las rayas que los cruzan por dentro.")

    private static let bA = Lugar.paralelogramo(Lugar(50, 290), 180, 180, 68), rA = [Lugar(56, 286), Lugar(286, 286), Lugar(286, 130), Lugar(56, 130)], oP = Lugar.paralelogramo(Lugar(70, 300), 160, 160, 62)
    private static let cA = [Lugar(26, 196), Lugar(156, 196), Lugar(156, 66), Lugar(26, 66)], dA = Lugar.paralelogramo(Lugar(140, 350), 142, 90, 60), eA = [Lugar(76, 300), Lugar(266, 300), Lugar(266, 110), Lugar(76, 110)]
    private static let uA = Lugar.paralelogramo(Lugar(16, 150), 130, 90, 60), uB = Lugar.girada(Lugar.paralelogramo(Lugar(180, 200), 118, 118, 60), 20), uC = [Lugar(30, 350), Lugar(200, 350), Lugar(200, 256), Lugar(30, 256)]
    private static let lR = [Lugar(82, 116), Lugar(236, 116), Lugar(236, 40), Lugar(82, 40)], lC = Lugar.girada([Lugar(122, 120), Lugar(212, 120), Lugar(212, 30), Lugar(122, 30)], 45)
    private static let aR = [Lugar(10, 92), Lugar(82, 92), Lugar(82, 46), Lugar(10, 46)], aS = Lugar.paralelogramo(Lugar(96, 92), 56, 56, 65), aT = [Lugar(186, 92), Lugar(238, 92), Lugar(238, 40), Lugar(186, 40)], aU = Lugar.paralelogramo(Lugar(250, 92), 56, 42, 60)
}
