import Foundation

// Triángulos y cuadriláteros: las rectas que se trazan adentro de un triángulo.
extension Leccion {
    // MARK: Alturas

    static let lasAlturas = Leccion(
        titulo: "Las alturas",
        saludo: "¿Cuánto mides? Seguro te midieron derechito.",
        promesa: "Vas a encontrar qué tan alto es cualquier triángulo.",
        idea: "La altura cae a 90° sobre la base.",
        pasos: [
            Paso(frases: [
                Frase("¿Qué tan alto es este triángulo? Se mide *derecho*.", juntar(Trazo.figura([tA, tB, tC]), [.seg(tA, tA.pie(tB, tC), .amarillo, grosor: 7, en: 0.8)]).fijos, ve: "Un triángulo. Una raya cae derecho desde su punta de arriba hasta el lado de abajo."),
                Frase("No por el lado: ~va inclinado y mide más~.", [.seg(tA, tB, .rosa, grosor: 7), .texto("más largo", 60, 136, 25, .rosa, en: 0.4)], ve: "El lado izquierdo, inclinado, es más largo."),
            ]),
            Paso(frases: [
                Frase("Se llama *altura*: va de un vértice al lado de enfrente, a 90°.", juntar(Trazo.figura([tA, tB, tC]), Trazo.altura(tA, tB, tC, en: 0.6), [.texto("altura", 192, 272, 29, .amarillo, en: 1.1)]).fijos, ve: "La altura hace un ángulo recto con el lado de abajo."),
                Frase("El lado donde cae se llama ~base~.", [.seg(tB, tC, .rosa, grosor: 8), .texto("base", 185, 356, 38, .rosa, en: 0.3)], ve: "El lado de abajo se llama base."),
            ]),
            Paso(frases: [
                Frase("Gira la hoja: *otro lado queda abajo*. ¡También es base!", juntar(Trazo.figura(giro), [.seg(giro[0], giro[1], .amarillo, grosor: 8, en: 0.8), .texto("otra base", 171, 366, 36, .amarillo, en: 1.1)]).fijos, ve: "El mismo triángulo, girado. Ahora otro de sus lados está abajo."),
                Frase("Y tiene ~su propia altura~, desde el vértice de enfrente.", Trazo.altura(giro[2], giro[0], giro[1], .rosa), ve: "Desde el vértice de arriba cae otra altura."),
            ]),
            Paso(frases: [
                Frase("Son tres lados: hay *tres alturas*, una por vértice.", juntar(Trazo.figura([tA, tB, tC]), Trazo.altura(tA, tB, tC, grosor: 5, cuadro: 18, en: 0.6), Trazo.altura(tB, tA, tC, grosor: 5, cuadro: 18, en: 1.2), Trazo.altura(tC, tA, tB, grosor: 5, cuadro: 18, en: 1.8)).fijos, ve: "Las tres alturas de un mismo triángulo."),
                Frase("Las tres se cruzan en un punto: el ~ortocentro~.", [.bola(Lugar.cruce(tA, tA.pie(tB, tC), tB, tB.pie(tA, tC)), .rosa, r: 12), .texto("ortocentro", 171, 366, 40, .rosa, en: 0.3)], ve: "Las tres pasan por un mismo punto."),
            ]),
            Paso(frases: [
                Frase("En el rectángulo, *dos alturas ya están*: son sus lados.", juntar(Trazo.figura([rA, rB, rC]), [.seg(rB, rA, .amarillo, grosor: 8, en: 0.7), .seg(rB, rC, .amarillo, grosor: 8, en: 1), .cuadrito(rB, 28, .gis, en: 1.3)]).fijos, ve: "Un triángulo rectángulo. Sus dos lados que hacen la esquina son alturas."),
                Frase("Ya hacen 90°. Solo falta ~la tercera~.", Trazo.altura(rB, rA, rC, .rosa), ve: "La tercera altura va de la esquina recta al lado inclinado."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Oye, aquí la altura no cae en la base.", juntar(Trazo.figura([oA, oB, oC]), [.seg(oA, Lugar(oA.x, 330), .rosa, en: 0.7), .texto("¿?", oA.x - 32, 220, 40, .rosa, en: 1)]), ve: "Un triángulo con un ángulo obtuso abajo. La raya que cae derecho desde la punta pasa por afuera."),
            ], cara: .piensa, pose: .barbilla, boton: "¡Buen ojo!"),
            Paso(frases: [
                Frase("Alarga la base con la regla: *la altura cae afuera*.", juntar(Trazo.figura([oA, oB, oC]), [.seg(oB, Lugar(26, 300), .tenue, en: 0.6)], Trazo.altura(oA, oB, oC, en: 1)).fijos, ve: "La base se alarga hacia la izquierda y la altura cae sobre esa parte."),
                Frase("Vale igual. Pasa en los ~obtusángulos~.", [.entre(oB, oA, oC, 30, .rosa), .texto("obtusángulo", 200, 366, 40, .rosa, en: 0.3)], ve: "El triángulo tiene un ángulo obtuso junto a la base."),
            ]),
            Paso(frases: [
                Frase("Trázala con compás: es *la perpendicular* desde A.", juntar(Trazo.figura([pA, pB, pC]), [.letra("A", pA, 0, -14), .arco(pA, 216, 246, 294, .tenue, en: 0.4), .arco(pQ, 110, -64, -24, .tenue, en: 0.9), .arco(pR, 110, 204, 244, .tenue, en: 1.2), .seg(pA, Lugar(171, 344), .amarillo, grosor: 6, en: 1.6), .cuadrito(Lugar(171, 270), 22, en: 2)]).fijos, ve: "Un arco desde A corta la base dos veces. Dos arcos iguales se cruzan abajo, y la raya de A al cruce es la altura."),
                Frase("La vas a usar para saber ~cuánto espacio~ hay adentro.", [.texto("espacio", 124, 252, 23, .rosa)], ve: "Lo de adentro del triángulo."),
            ]),
            Paso(frases: [
                Frase("¿Cuál raya es *la altura* desde A?", juntar(Trazo.figura([kA, kB, kC]), [.letra("A", kA, 0, -14), .seg(kA, Lugar(82, 300), en: 0.8), .seg(kA, Lugar(172, 300), en: 1), .seg(kA, Lugar(262, 300), en: 1.2)]), ve: "Del vértice A salen tres rayas hacia la base. La primera cae derecho."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(82, 300), (172, 300), (262, 300)], correcto: 0, marca: "sí", bien: "¡Eso! Es la que hace 90° con la base.", casi: "Casi. Esa llega inclinada: busca la que cae derecho."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traza la altura desde A", tipo: .construir(.altura(Lugar(160, 40), Lugar(45, 160), Lugar(285, 160), r: 150, guias: ["Desde A, jala hasta pasar tantito la base.", "Misma abertura: toca un corte de la base.", "Toca el otro corte de la base.", "Con la regla, une A con el cruce de abajo."])),
                      guia: "Desde A, jala hasta pasar tantito la base.", casi: "Casi. Une A con el cruce de los dos arcos.", bien: "Cae a 90°: esa es su altura."),
            Ejercicio(instruccion: "¿Cuánto mide la altura?", tipo: .mira(Lamina(juntar(Trazo.figura(lA), Trazo.altura(lA[2], lA[0], lA[1], grosor: 5, cuadro: 14), [.texto("10 cm", 62, 72, 22), .texto("8 cm", 168, 96, 22, .amarillo), .texto("12 cm", 252, 72, 22)]), ve: "Un triángulo. Un lado mide 10 centímetros y otro 12. La raya que cae a 90 grados mide 8."), .elegir(["8 cm", "10 cm", "12 cm"], correcta: 0)),
                      guia: "Busca el cuadrito de 90°.", casi: "Casi. Ese es un lado: va inclinado.", bien: "8 cm: la que hace 90° con la base."),
            Ejercicio(instruccion: "¿Cuántas alturas tiene un triángulo?", tipo: .elegir(["Una", "Dos", "Tres"], correcta: 2),
                      guia: "Cada lado puede ser la base.", casi: "Casi. Sale una desde cada vértice.", bien: "Tres: una por cada vértice."),
            Ejercicio(instruccion: "La base mide 4 cm. ¿Y la altura?", tipo: .mira(Lamina(juntar(Trazo.figura(lR), [.cuadrito(lR[0], 15), .texto("3 cm", 88, 76, 22), .texto("4 cm", 172, 134, 22), .texto("5 cm", 208, 58, 22)]), ve: "Un triángulo rectángulo. La base mide 4 centímetros, el lado que sube derecho mide 3 y el inclinado mide 5."), .escribir([Cuenta("Mide", 3, " cm")])),
                      guia: "¿Qué lado hace 90° con la base?", casi: "Casi. Uno de sus lados ya es la altura.", bien: "El lado de 3 cm ya cae derecho: es la altura."),
            Ejercicio(instruccion: "Ahora cae afuera. Traza la altura desde A", tipo: .construir(.altura(Lugar(90, 40), Lugar(160, 155), Lugar(320, 155), r: 125, guias: [])),
                      guia: "La base ya viene alargada. Los pasos son los mismos.", casi: "Casi. Une A con el cruce de los dos arcos.", bien: "¡Listo! Afuera, pero a 90°."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aP), Trazo.altura(aP[2], aP[0], aP[1], grosor: 5, cuadro: 14), Trazo.figura(aO), [.seg(Lugar(176, 104), aO[0], .tenue, grosor: 4)], Trazo.altura(aO[2], aO[0], aO[1], grosor: 5, cuadro: 14), [.texto("adentro", 84, 130, 20), .texto("afuera", 250, 130, 20)]),
            descripcion: "Un triángulo con su altura adentro y otro con su altura afuera.",
            ideas: [.init(titulo: "Va de un vértice al lado de enfrente, a 90°.", detalle: "Hay tres: una por cada vértice"), .init(titulo: "Puede caer afuera del triángulo.", detalle: "Entonces se alarga la base")],
            errorComun: "Usar un lado inclinado como altura."),
        sigue: "Sigue: ¿dónde se equilibra un triángulo?")

    private static let tA = Lugar(140, 90), tB = Lugar(50, 310), tC = Lugar(300, 310), giro = Trazo.conAngulos(Lugar(46, 320), base: 250, 54, 58.3)
    private static let rA = Lugar(70, 120), rB = Lugar(70, 310), rC = Lugar(290, 310), oA = Lugar(70, 120), oB = Lugar(150, 300), oC = Lugar(310, 300)
    private static let pA = Lugar(171, 70), pB = Lugar(60, 270), pC = Lugar(290, 270), pQ = Lugar(89.4, 270), pR = Lugar(252.6, 270), kA = Lugar(82, 80), kB = Lugar(36, 300), kC = Lugar(316, 300)
    private static let lA = [Lugar(60, 128), Lugar(284, 128), Lugar(136, 18)], lR = [Lugar(120, 112), Lugar(240, 112), Lugar(120, 22)], aP = [Lugar(30, 104), Lugar(146, 104), Lugar(74, 18)], aO = [Lugar(230, 104), Lugar(312, 104), Lugar(192, 18)]

    // MARK: Medianas, mediatrices y bisectrices

    static let medianasYOtras = Leccion(
        titulo: "Medianas y otras rectas",
        saludo: "¿Puedes parar un triángulo en la punta de tu dedo?",
        promesa: "Vas a distinguir las cuatro rectas de un triángulo.",
        idea: "La mediana llega a la mitad del lado.",
        pasos: [
            Paso(frases: [
                Frase("Recorta un triángulo de cartón. ¿Dónde se *equilibra*?", juntar(Trazo.figura([mA, mB, mC], grosor: 7), [.texto("¿aquí?", 100, 278, 24, .tenue, en: 0.8), .texto("¿o aquí?", 150, 194, 20, .tenue, en: 1.1)]).fijos, ve: "Un triángulo de cartón. No se sabe dónde poner el dedo."),
                Frase("Hay ~un solo punto~. Lo encuentran las medianas.", [.bola(mG, .rosa, r: 13)], ve: "Aparece un punto adentro del triángulo."),
            ]),
            Paso(frases: [
                Frase("Una *mediana* va de un vértice a la mitad del lado de enfrente.", juntar(Trazo.figura([mA, mB, mC]), [.letra("A", mA, 0, -14), .seg(mA, mM, .amarillo, grosor: 7, en: 0.7), .bola(mM, .amarillo, r: 9, en: 1.1), .letra("M", mM, 0, 46, .amarillo, en: 1.2)]).fijos, ve: "Una raya va de A al punto M, en la mitad del lado de abajo."),
                Frase("Las rayitas dicen que ~los dos pedazos miden igual~.", juntar(Trazo.rayitas(mB, mM, 2, .rosa), Trazo.rayitas(mM, mC, 2, .rosa, en: 0.4)), ve: "Los dos pedazos del lado tienen las mismas rayitas."),
            ]),
            Paso(frases: [
                Frase("¿Cómo hallas la mitad? Con *la mediatriz* de ese lado.", juntar(Trazo.figura([mA, mB, mC]), [.letra("A", mA, 0, -14), .arco(mB, 150, -46, -14, .tenue, en: 0.4), .arco(mC, 150, 194, 226, .tenue, en: 0.6), .arco(mB, 150, 14, 46, .tenue, en: 0.8), .arco(mC, 150, 134, 166, .tenue, en: 1), .seg(Lugar(mM.x, 208), Lugar(mM.x, 388), .amarillo, en: 1.4), .bola(mM, .amarillo, r: 9, en: 1.8)]).fijos, ve: "Dos arcos arriba y dos abajo del lado. La raya que une sus cruces lo parte a la mitad."),
                Frase("Ya con la mitad, une: ~esa es la mediana~.", [.seg(mA, mM, .rosa, grosor: 7)], ve: "La mediana va de A a la mitad del lado."),
            ]),
            Paso(frases: [
                Frase("Traza las tres medianas: *se cruzan en un punto*.", juntar(Trazo.figura([mA, mB, mC]), [.seg(mA, mM, .amarillo, en: 0.5), .seg(mB, mA.hacia(mC, 0.5), .amarillo, en: 0.9), .seg(mC, mA.hacia(mB, 0.5), .amarillo, en: 1.3)]).fijos, ve: "Las tres medianas se cruzan en un punto."),
                Frase("Es el ~baricentro~: pon ahí tu dedo y no se cae.", [.bola(mG, .rosa, r: 13), .texto("baricentro", 171, 360, 42, .rosa, en: 0.3)], ve: "Ese punto es el baricentro. Ahí se equilibra."),
            ]),
            Paso(frases: [
                Frase("Las tres *mediatrices* también se cruzan.", juntar(Trazo.figura([cA, cB, cC]), [(cA, cB), (cB, cC), (cC, cA)].enumerated().map { i, l in Trazo.seg(l.0.hacia(l.1, 0.5).hacia(cO, -0.35), cO, .amarillo, en: 0.5 + Double(i) * 0.4) }).fijos, ve: "La mediatriz de cada lado. Las tres pasan por un mismo punto."),
                Frase("Clava ahí el compás: ~el círculo toca los 3 vértices~.", [.arco(cO, cO.distancia(a: cA), 90, 450, .rosa, grosor: 5, dura: 1), .bola(cO, .rosa, r: 10)], ve: "Un círculo pasa por los tres vértices."),
            ]),
            Paso(frases: [
                Frase("Y las tres *bisectrices*: parten cada ángulo a la mitad.", juntar(Trazo.figura([cA, cB, cC]), [.seg(cA, Lugar.cruce(cA, cI, cB, cC), .amarillo, en: 0.5), .seg(cB, Lugar.cruce(cB, cI, cA, cC), .amarillo, en: 0.9), .seg(cC, Lugar.cruce(cC, cI, cA, cB), .amarillo, en: 1.3)]).fijos, ve: "Las tres bisectrices se cruzan en un punto."),
                Frase("Desde ahí cabe ~un círculo justo~: toca los 3 lados.", [.arco(cI, cB.y - cI.y, 90, 450, .rosa, grosor: 5, dura: 1), .bola(cI, .rosa, r: 10)], ve: "Un círculo adentro toca los tres lados."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Mediana y altura no son lo mismo?", juntar(Trazo.figura([nA, nB, nC]), [.letra("A", nA, 0, -14), .seg(nA, nB.hacia(nC, 0.5), .amarillo, en: 0.6), .seg(nA, nA.pie(nB, nC), .rosa, en: 1)]), ve: "Un triángulo con dos rayas que salen de A."),
            ], cara: .piensa, pose: .barbilla, boton: "Compáralas"),
            Paso(frases: [
                Frase("*La mediana* llega a la mitad. ~La altura~ cae a 90°.", juntar(Trazo.figura([nA, nB, nC]), [.letra("A", nA, 0, -14), .seg(nA, nM, .amarillo, grosor: 7, en: 0.5)], Trazo.rayitas(nB, nM, 2, en: 0.8), Trazo.rayitas(nM, nC, 2, en: 0.8), Trazo.altura(nA, nB, nC, .rosa, en: 1.2)).fijos, ve: "La mediana llega a la mitad de la base. La altura cae en otro lugar, a 90 grados."),
                Frase("Fíjate *a dónde llega* cada una.", [.texto("mitad", 226, 346, 32, .amarillo), .texto("90°", 76, 346, 32, .rosa, en: 0.2)], ve: "Una llega a la mitad y la otra a 90 grados."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *la mediana* desde A? Mira las rayitas.", juntar(Trazo.figura([qA, qB, qC]), [.letra("A", qA, 0, -14)], Trazo.rayitas(Lugar(100, 300), Lugar(150, 300), 2, en: 0.6), Trazo.rayitas(Lugar(200, 300), Lugar(250, 300), 2, en: 0.6), Trazo.altura(qA, qB, qC, .gis, grosor: 5, en: 0.8), [.seg(qA, Lugar(175, 300), en: 1), .seg(qA, Lugar(275, 300), en: 1.2)]), ve: "De A salen tres rayas. Una cae a 90 grados, otra llega a la mitad del lado y otra llega cerca de la esquina."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(175, 300), (70, 300), (275, 300)], correcto: 0, marca: "sí", bien: "¡Eso! Llega justo a la mitad.", casi: "Casi. Busca la que deja dos pedazos iguales."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traza la mediana desde A", tipo: .construir(.mediana(Lugar(235, 80), Lugar(80, 185), Lugar(270, 185), guias: ["Busca la mitad de BC: desde B, jala hasta pasar la mitad.", "Misma abertura: toca C.", "Con la regla, une los dos cruces.", "Ya salió la mitad. Únela con A."])),
                      guia: "Primero encuentra la mitad de BC.", casi: "Casi. La mediana va de A a la mitad de BC.", bien: "De un vértice a la mitad del lado de enfrente."),
            Ejercicio(instruccion: "AM es mediana y BC mide 10 cm", tipo: .mira(Lamina(juntar(Trazo.figura(lM), [.seg(lM[2], lM[0].hacia(lM[1], 0.5), .amarillo), .letra("A", lM[2], -20, 14, .gis, 24), .letra("B", lM[0], -18, 8, .gis, 24), .letra("C", lM[1], 18, 8, .gis, 24), .letra("M", lM[0].hacia(lM[1], 0.5), 0, 26, .amarillo, 24)]), ve: "El triángulo A B C con la mediana que va de A al punto M del lado B C."), .escribir([Cuenta("BM mide", 5, " cm")])),
                      guia: "M está a la mitad de BC.", casi: "Casi. Parte 10 en dos pedazos iguales.", bien: "La mediana parte el lado en dos de 5 cm."),
            Ejercicio(instruccion: "¿Qué recta es la amarilla?", tipo: .mira(Lamina(juntar(Trazo.figura(lB), [.seg(lB[0], lP, .amarillo), .mideEntre("30°", lB[0], lB[1], lP, 74, .gis, 20), .mideEntre("30°", lB[0], lP, lB[2], 72, .gis, 20)]), ve: "Un triángulo. Una raya amarilla sale de un vértice y deja 30 grados de cada lado."), .elegir(["Altura", "Bisectriz", "Mediana"], correcta: 1)),
                      guia: "Mira qué parte a la mitad.", casi: "Casi. Hay 30° de cada lado: ¿qué partió?", bien: "Parte el ángulo a la mitad: bisectriz."),
            Ejercicio(instruccion: "¿Cuáles dan el círculo de los 3 vértices?", tipo: .elegir(["Las mediatrices", "Las bisectrices", "Las alturas"], correcta: 0),
                      guia: "¿Cuál queda igual de lejos de dos puntos?", casi: "Casi. Busca la que está igual de lejos de los extremos.", bien: "Su cruce está igual de lejos de los 3 vértices."),
            Ejercicio(instruccion: "¿En cuál punto se equilibra?", tipo: .elegir(["Ortocentro", "Un vértice", "Baricentro"], correcta: 2),
                      guia: "Es donde se cruzan las medianas.", casi: "Casi. Ahí se cruzan otras rectas. Busca el de las medianas.", bien: "¡Listo! Pruébalo con un triángulo de cartón."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aQ), [.seg(aQ[2], aQ[0].hacia(aQ[1], 0.5), .amarillo, grosor: 5), .bola(Lugar((aQ[0].x + aQ[1].x + aQ[2].x) / 3, (aQ[0].y + aQ[1].y + aQ[2].y) / 3), .rosa)], Trazo.rayitas(aQ[0], aQ[0].hacia(aQ[1], 0.5), 2), Trazo.rayitas(aQ[0].hacia(aQ[1], 0.5), aQ[1], 2), [.texto("mediana:", 262, 40, 21, .amarillo), .texto("a la mitad", 262, 66, 21, .amarillo), .texto("altura: a 90°", 262, 98, 21)]),
            descripcion: "Un triángulo con una mediana, que llega a la mitad de la base.",
            ideas: [.init(titulo: "Mediana: del vértice a la mitad del lado.", detalle: "Las tres se cruzan donde se equilibra"), .init(titulo: "Bisectriz: parte un ángulo a la mitad.", detalle: "Mediatriz: parte un lado, y a 90°")],
            errorComun: "Confundir la mediana con la altura."),
        sigue: "Sigue: figuras de cuatro lados.")

    private static let mA = Lugar(120, 90), mB = Lugar(40, 300), mC = Lugar(300, 300), mM = Lugar(170, 300), mG = Lugar(460.0 / 3, 230)
    private static let cA = Lugar(150, 80), cB = Lugar(60, 280), cC = Lugar(290, 280)
    /// Donde se cruzan las mediatrices y donde se cruzan las bisectrices.
    private static let cO: Lugar = {
        let m = cB.hacia(cC, 0.5), n = cA.hacia(cB, 0.5)
        return Lugar.cruce(m, m.a(50, 90), n, n.a(50, cA.rumbo(a: cB) + 90))
    }()
    private static let cI: Lugar = {
        let a = cB.distancia(a: cC), b = cA.distancia(a: cC), c = cA.distancia(a: cB), s = a + b + c
        return Lugar((a * cA.x + b * cB.x + c * cC.x) / s, (a * cA.y + b * cB.y + c * cC.y) / s)
    }()
    private static let nA = Lugar(80, 90), nB = Lugar(50, 300), nC = Lugar(310, 300), nM = Lugar(180, 300), qA = Lugar(70, 90), qB = Lugar(36, 300), qC = Lugar(314, 300)
    private static let lM = [Lugar(70, 112), Lugar(250, 112), Lugar(120, 18)], lB = Trazo.conAngulos(Lugar(80, 128), base: 180, 60, 45), lP = Lugar.cruce(Lugar(80, 128), Lugar(80, 128).a(100, 30), lB[1], lB[2]), aQ = [Lugar(26, 112), Lugar(186, 112), Lugar(70, 20)]
}
