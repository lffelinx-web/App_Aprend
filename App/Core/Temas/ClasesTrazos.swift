import Foundation

// Ángulos y trazos: lo que se hace con regla y compás.
extension Leccion {
    // MARK: El compás

    static let elCompas = Leccion(
        titulo: "El compás guarda medidas",
        saludo: "Hoy no vas a necesitar números. Solo un compás.",
        promesa: "Vas a copiar una medida exacta sin leer ningún número.",
        idea: "El compás guarda la distancia si no lo cierras.",
        pasos: [
            Paso(frases: [
                Frase("¿Cómo copias esta medida *sin leer números*?", [.seg(aA, aB, .amarillo, grosor: 6), .bola(aA, en: 0.3), .bola(aB, en: 0.3), .letra("A", aA, 0, -20, en: 0.4), .letra("B", aB, 0, -20, en: 0.4)] + Trazo.sinFin(aC, Lugar(312, 330), en: 0.8) + [.bola(aC, en: 1.2), .letra("C", aC, 0, 44, en: 1.2)], ve: "El segmento A B y, abajo, una raya que empieza en C."),
                Frase("Con un ~compás~: una punta se clava y la otra pinta.", Trazo.compas(Lugar(120, 262), Lugar(222, 262), alto: 110, .rosa), ve: "Un compás abierto."),
            ]),
            Paso(frases: [
                Frase("Clava la punta en A y ábrelo *hasta B*.", juntar([Trazo.seg(aA, aB, grosor: 6), .bola(aA), .bola(aB), .letra("A", aA, -4, 44), .letra("B", aB, 4, 44)], Trazo.compas(aA, aB, alto: 84, .amarillo, en: 0.6)).fijos, ve: "El compás clavado en A y abierto hasta B."),
                Frase("Levántalo ~sin cerrarlo~: ahí va guardada la medida.", juntar(Trazo.compas(Lugar(90, 320), Lugar(220, 320), alto: 84, .rosa), [.texto("misma abertura", 171, 384, 38, .rosa, en: 0.7)]), ve: "El compás levantado, con la misma abertura."),
            ]),
            Paso(frases: [
                Frase("Clávalo en C y traza *un arquito*.", juntar([Trazo.seg(aA, aB, grosor: 6), .letra("A", aA, 0, -14), .letra("B", aB, 0, -14)], Trazo.sinFin(aC, Lugar(312, 330)), [.bola(aC), .letra("C", aC, 0, 44)], Trazo.compas(aC, aD, alto: 84, en: 0.6), [.arco(aC, 130, -22, 24, .amarillo, grosor: 5, en: 1.2)]).fijos, ve: "El compás clavado en C. El lápiz traza un arco que corta la raya."),
                Frase("Donde corta la raya marca ~D~: CD mide igual que AB.", [.bola(aD, .rosa, r: 10), .letra("D", aD, 22, 46, .rosa, 40, en: 0.2), .seg(aC, aD, .rosa, grosor: 8, en: 0.5)], ve: "El punto D. El segmento C D mide lo mismo que A B."),
            ]),
            Paso(frases: [
                Frase("Dos segmentos que miden igual son *congruentes*.", [.seg(Lugar(50, 120), Lugar(210, 120), grosor: 6), .seg(Lugar(130, 190), Lugar(290, 190), grosor: 6, en: 0.4), .linea("M130 108V132M210 178V202", .amarillo, grosor: 5, en: 0.8), .texto("congruentes", 171, 290, 52, .amarillo, en: 1)], ve: "Dos segmentos iguales, cada uno con una marquita."),
            ]),
            Paso(frases: [
                Frase("Si el lápiz da la vuelta completa, sale *un círculo*.", [.arco(cC, 120, 0, 360, .amarillo, grosor: 5, dura: 1.2), .bola(cC, r: 9)].fijos, ve: "Un círculo con su centro."),
                Frase("Todos sus puntos están ~a la misma distancia~ del centro.", [20.0, 140, 265].enumerated().flatMap { i, g in [Trazo.seg(cC, cC.a(120, g), .rosa, en: Double(i) * 0.3), .bola(cC.a(120, g), .rosa, r: 9, en: Double(i) * 0.3 + 0.2)] }, ve: "Tres rayas iguales van del centro a la orilla."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿No es más fácil medir con la regla y ya?", juntar([Trazo.seg(Lugar(60, 150), Lugar(256, 150), grosor: 6)], [.linea("M50 190H310V236H50Z" + (1...12).map { "M\(50 + $0 * 20) 190v\($0 % 2 == 0 ? 18 : 10)" }.joined(), .rosa, grosor: 3, en: 0.4)]), ve: "Un segmento y una regla abajo."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Con la regla lees un número, y *a veces no cae justo*.", [.texto("¿9.7?  ¿9.8?", 171, 150, 48, .amarillo)], ve: "9 punto 7 o 9 punto 8, con duda."),
                Frase("El compás copia la medida ~exacta~, sin leer nada.", Trazo.compas(Lugar(90, 340), Lugar(250, 340), alto: 120, .rosa), ve: "El compás abierto."),
            ]),
            Paso(frases: [
                Frase("Con la abertura AB, clavado en C, ¿*a cuál llega*?", juntar([Trazo.seg(Lugar(90, 140), Lugar(222, 140), .amarillo, grosor: 6), .letra("A", Lugar(90, 140), -4, 44), .letra("B", Lugar(222, 140), 4, 44)], Trazo.compas(Lugar(90, 140), Lugar(222, 140), alto: 84, en: 0.4), [.seg(Lugar(40, 310), Lugar(320, 310), en: 0.9), .bola(Lugar(40, 310), en: 1), .letra("C", Lugar(40, 310), 0, 46, en: 1)]), ve: "El segmento A B con el compás abierto. Abajo, una raya desde C con tres lugares: uno cerca, uno en medio y uno lejos."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(108, 310), (172, 310), (240, 310)], correcto: 1, marca: "D",
                              bien: "¡Eso! De C a D hay lo mismo que de A a B.", casi: "Casi. Tiene que haber lo mismo que de A a B."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traza el círculo con centro A que pasa por B", tipo: .construir(.circulo(Lugar(160, 150), Lugar(250, 110), guias: ["Pon el dedo en A y jala hasta B."])),
                      guia: "Pon el dedo en A y jala hasta B.", casi: "Casi. Clava el compás en A.", bien: "Todo el círculo está tan lejos de A como B."),
            Ejercicio(instruccion: "Copia AB sobre la raya, desde C", tipo: .construir(.copiar(Lugar(60, 60), Lugar(170, 60), desde: Lugar(60, 200), guias: ["Guarda la medida: jala desde A hasta B.", "Ya está guardada. Ahora solo toca C."])),
                      guia: "Guarda la medida: jala desde A hasta B.", casi: "Casi. Guarda AB y clava en C.", bien: "CD mide exactamente lo mismo que AB."),
            Ejercicio(instruccion: "El compás está abierto 5 cm. El círculo…", tipo: .elegir(["Queda a 5 cm del centro", "Queda a 10 cm del centro", "Mide 5 cm de orilla"], correcta: 0),
                      guia: "¿Qué distancia guarda el compás?", casi: "Casi. Va de la punta clavada al lápiz.", bien: "Todo el círculo queda a 5 cm del centro."),
            Ejercicio(instruccion: "Copia AB en la otra raya, desde C", tipo: .construir(.copiar(Lugar(50, 90), Lugar(130, 50), desde: Lugar(90, 240), giro: 40, guias: ["No importa que esté chueca: la medida es la misma.", "Ya la guardaste. ¿Dónde empieza la copia?"])),
                      guia: "No importa que esté chueca: la medida es la misma.", casi: "Casi. Guarda AB y clava en C.", bien: "Chueca o derecha, mide lo mismo."),
            Ejercicio(instruccion: "Copia AB dos veces seguidas, desde C", tipo: .construir(.copiar(Lugar(60, 60), Lugar(160, 60), desde: Lugar(50, 200), veces: 2, guias: ["Primero guarda la medida AB.", "Clava en C.", "¿Dónde empieza la segunda copia?"])),
                      guia: "Primero guarda la medida AB.", casi: "Casi. La segunda empieza donde terminó la primera.", bien: "¡Listo! CE mide el doble que AB."),
        ],
        apunte: Apunte(
            trazos: juntar([Trazo.seg(Lugar(40, 50), Lugar(130, 50), .amarillo, grosor: 5), .letra("A", Lugar(40, 50), -20, 10, .gis, 26), .letra("B", Lugar(130, 50), 20, 10, .gis, 26), .seg(Lugar(40, 110), Lugar(170, 110)), .letra("C", Lugar(40, 110), -20, 10, .gis, 26), .seg(Lugar(40, 110), Lugar(130, 110), .rosa, grosor: 7), .arco(Lugar(40, 110), 90, -14, 20, .amarillo), .letra("D", Lugar(130, 110), 22, 24, .rosa, 24)], Trazo.compas(Lugar(210, 112), Lugar(300, 112), alto: 76)),
            descripcion: "El segmento A B copiado como C D, y un compás abierto.",
            ideas: [.init(titulo: "Clava en A, abre hasta B y no lo cierres.", detalle: "Clavado en C, marca la misma medida"), .init(titulo: "Congruentes: que miden igual.", detalle: "AB y CD son congruentes")],
            errorComun: "Mover la abertura al levantar el compás."),
        sigue: "Sigue: encontrar la mitad justa.")

    private static let aA = Lugar(106, 120), aB = Lugar(236, 120), aC = Lugar(50, 330), aD = Lugar(180, 330), cC = Lugar(171, 190)

    // MARK: Mediatriz

    static let laMitadJusta = Leccion(
        titulo: "La mitad justa",
        saludo: "Ana y Beto se quieren ver a medio camino. ¿Dónde?",
        promesa: "Vas a encontrar la mitad de un segmento sin medirlo.",
        idea: "La mediatriz está igual de lejos de A que de B.",
        pasos: [
            Paso(frases: [
                Frase("Ana está en A y Beto en B. ¿Qué lugar les queda *igual de lejos*?", [.seg(mA, mB), .bola(mA, .amarillo, r: 10), .bola(mB, .amarillo, r: 10), .letra("A", mA, -26, 12, .gis, 40), .letra("B", mB, 26, 12, .gis, 40), .texto("¿?", 171, 130, 64, .amarillo, en: 0.6)], ve: "El segmento A B y una pregunta en medio."),
            ]),
            Paso(frases: [
                Frase("Clava en A, abre *más de la mitad* y traza.", juntar(base8, [.arco(mA, 122, -62, 62, .amarillo, grosor: 5, en: 0.5, dura: 0.9)]).fijos, ve: "Un arco amarillo con centro en A."),
                Frase("Ahora clava en B, con ~la misma abertura~.", [.arco(mB, 122, 118, 242, .rosa, grosor: 5, dura: 0.9)], ve: "Un arco rosa con centro en B. Los dos arcos se cruzan arriba y abajo."),
            ]),
            Paso(frases: [
                Frase("Donde se cruzan queda *igual de lejos* de A y de B…", juntar(base8, [.arco(mA, 122, -62, 62, .tenue, grosor: 4), .arco(mB, 122, 118, 242, .tenue, grosor: 4), .bola(m1, .amarillo, r: 11, en: 0.5), .bola(m2, .amarillo, r: 11, en: 0.7)]).fijos, ve: "Dos puntos donde se cruzan los arcos."),
                Frase("…porque ~la abertura fue la misma~.", [.seg(mA, m1, .rosa), .seg(mB, m1, .rosa, en: 0.4)], ve: "Dos rayas iguales van de A y de B al cruce."),
            ]),
            Paso(frases: [
                Frase("Une los dos cruces con la regla: es la *mediatriz*.", juntar(base8, [.arco(mA, 122, -62, 62, .tenue, grosor: 4), .arco(mB, 122, 118, 242, .tenue, grosor: 4), .seg(Lugar(171, 66), Lugar(171, 330), .amarillo, grosor: 6, en: 0.5, dura: 0.7), .bola(m1, .amarillo), .bola(m2, .amarillo), .texto("mediatriz", 171, 384, 48, .amarillo, en: 1.1)]).fijos, ve: "Una línea une los dos cruces. Se llama mediatriz."),
                Frase("Corta a AB en su mitad: el ~punto medio~.", [.bola(Lugar(171, 200), .rosa, r: 11), .letra("M", Lugar(171, 200), 24, 36, .rosa, 38, en: 0.2)], ve: "El punto M, a la mitad de A B."),
            ]),
            Paso(frases: [
                Frase("La mediatriz cae derecha: hace *un ángulo recto*.", juntar(base8, [.seg(Lugar(171, 66), Lugar(171, 340), grosor: 5, en: 0.4), .cuadrito(Lugar(171, 200), 28, en: 0.8)]).fijos, ve: "La mediatriz y el segmento forman una esquina de 90 grados."),
                Frase("Y toda ella está ~igual de lejos~ de A que de B.", [.seg(mA, Lugar(171, 110), .rosa, grosor: 4), .seg(mB, Lugar(171, 110), .rosa, grosor: 4), .seg(mA, Lugar(171, 310), .rosa, grosor: 4, en: 0.5), .seg(mB, Lugar(171, 310), .rosa, grosor: 4, en: 0.5)], ve: "Desde varios puntos de la mediatriz salen rayas iguales hacia A y B."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y si abro el compás menos de la mitad?", juntar(base8, [.arco(mA, 62, -80, 80, .rosa, en: 0.5), .arco(mB, 62, 100, 260, .rosa, en: 0.9)]), ve: "Dos arcos chicos que no se tocan."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Los arcos *no se alcanzan*: nunca se cruzan.", juntar(base8, [.arco(mA, 62, -80, 80, .amarillo), .arco(mB, 62, 100, 260, .amarillo, en: 0.3), .texto("no se tocan", 171, 340, 44, .amarillo, en: 0.7)]), ve: "Los dos arcos chicos quedan separados."),
                Frase("Por eso se abre ~más de la mitad~.", [.arco(mA, 122, -62, 62, .rosa, grosor: 5), .arco(mB, 122, 118, 242, .rosa, grosor: 5, en: 0.4)], ve: "Con arcos más grandes, sí se cruzan."),
            ]),
            Paso(frases: [
                Frase("¿Qué lugar queda *igual de lejos* de A y de B?", [.seg(Lugar(70, 180), Lugar(272, 180)), .bola(Lugar(70, 180), r: 9), .bola(Lugar(272, 180), r: 9), .letra("A", Lugar(70, 180), -28, 12, .gis, 38), .letra("B", Lugar(272, 180), 28, 12, .gis, 38)], ve: "El segmento A B y tres lugares para tocar."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(100, 90), (262, 100), (171, 320)], correcto: 2, marca: "sí",
                              bien: "¡Eso! Está en la mediatriz, aunque quede lejos.", casi: "Casi. Ese queda más cerca de uno que del otro."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traza la mediatriz de AB", tipo: .construir(.mediatriz(Lugar(95, 150), Lugar(255, 150), guias: ["Desde A, jala hasta pasar la mitad.", "Con la misma abertura: solo toca B.", "Cambia a la regla y une los dos cruces."])),
                      guia: "Desde A, jala hasta pasar la mitad.", casi: "Casi. Une los dos puntos donde se cruzan.", bien: "Corta justo a la mitad y hace un ángulo recto."),
            Ejercicio(instruccion: "Traza la mediatriz de AB: va inclinado", tipo: .construir(.mediatriz(Lugar(110, 200), Lugar(240, 110), guias: ["Es igual: primero el compás en A.", "Misma abertura, ahora en B.", "Une los cruces con la regla."])),
                      guia: "Es igual: primero el compás en A.", casi: "Casi. La abertura debe ser igual en A y en B.", bien: "Inclinado, pero sale igual."),
            Ejercicio(instruccion: "La mediatriz corta AB (14 cm) en M. ¿Y AM?", tipo: .mira(Lamina([.seg(Lugar(60, 78), Lugar(274, 78)), .seg(Lugar(167, 16), Lugar(167, 138), .amarillo), .cuadrito(Lugar(167, 78), 20), .bola(Lugar(60, 78)), .bola(Lugar(274, 78)), .bola(Lugar(167, 78), .rosa), .letra("A", Lugar(60, 78), -24, 12), .letra("B", Lugar(274, 78), 24, 12), .letra("M", Lugar(167, 78), -22, 34, .rosa)], ve: "La mediatriz corta al segmento A B en M."), .escribir([Cuenta("AM =", 7, " cm")])),
                      guia: "La mediatriz pasa justo por la mitad.", casi: "Casi. M está justo a la mitad.", bien: "14 ÷ 2 = 7."),
            Ejercicio(instruccion: "Un poste igual de lejos de dos casas va en…", tipo: .elegir(["La mediatriz", "Una de las casas", "Cualquier lugar"], correcta: 0),
                      guia: "Piensa en las casas como A y B.", casi: "Casi. ¿Qué línea está igual de lejos de los dos?", bien: "Toda la mediatriz sirve, no solo la mitad."),
            Ejercicio(instruccion: "Traza la mediatriz, sin ayuda", tipo: .construir(.mediatriz(Lugar(180, 60), Lugar(180, 240), guias: [])),
                      guia: "Dos veces el compás y una la regla.", casi: "Casi. Misma abertura en los dos y une los cruces.", bien: "¡Listo! Ya sabes trazar la mediatriz."),
        ],
        apunte: Apunte(
            trazos: [.seg(Lugar(50, 72), Lugar(190, 72)), .letra("A", Lugar(50, 72), -18, 10, .gis, 26), .letra("B", Lugar(190, 72), 18, 10, .gis, 26), .arco(Lugar(50, 72), 88, -46, 46, .tenue), .arco(Lugar(190, 72), 88, 134, 226, .tenue), .seg(Lugar(120, 8), Lugar(120, 132), .amarillo), .cuadrito(Lugar(120, 72), 14), .bola(Lugar(120, 72), .rosa, r: 6), .letra("M", Lugar(120, 72), -16, 24, .rosa, 22), .texto("mediatriz", 268, 60, 25, .amarillo), .texto("M: la mitad", 274, 104, 20, .rosa)],
            descripcion: "El segmento A B con su mediatriz y su punto medio M.",
            ideas: [.init(titulo: "Mismo arco desde A y desde B; une los cruces.", detalle: "Abre el compás más de la mitad"), .init(titulo: "Pasa por la mitad y hace 90°.", detalle: "Toda ella está igual de lejos de A y B")],
            errorComun: "Cambiar la abertura entre A y B."),
        sigue: "Sigue: partir un ángulo en dos.")

    private static let mA = Lugar(76, 200), mB = Lugar(266, 200), m1 = Lugar(171, 123.5), m2 = Lugar(171, 276.5)
    private static var base8: [Trazo] { [.seg(mA, mB), .bola(mA), .bola(mB), .letra("A", mA, -26, 12, .gis, 38), .letra("B", mB, 26, 12, .gis, 38)] }

    // MARK: Bisectriz

    static let partirUnAngulo = Leccion(
        titulo: "Partir un ángulo en dos",
        saludo: "Una rebanada de pizza para dos, y sin pelear.",
        promesa: "Vas a partir cualquier ángulo en dos pedazos iguales.",
        idea: "La bisectriz parte el ángulo en dos iguales.",
        pasos: [
            Paso(frases: [
                Frase("¿Cómo partes este ángulo en *dos iguales*?", juntar(Trazo.angulo(vP, 262, 60), [.texto("¿por dónde?", 200, 74, 40, .amarillo, en: 0.8)]), ve: "Un ángulo de 60 grados."),
            ]),
            Paso(frases: [
                Frase("Clava en el vértice y *corta los dos lados*.", juntar(Trazo.angulo(vP, 262, 60), [.arco(vP, 130, -8, 68, .amarillo, grosor: 5, en: 0.8)]).fijos, ve: "Un arco con centro en el vértice corta los dos lados."),
                Frase("P y Q quedan ~igual de lejos~ del vértice.", [.bola(pP, .rosa, r: 10), .letra("P", pP, 14, 46, .rosa, 38, en: 0.2), .bola(pQ, .rosa, r: 10, en: 0.4), .letra("Q", pQ, -32, 2, .rosa, 38, en: 0.6)], ve: "Los cortes se llaman P y Q."),
            ]),
            Paso(frases: [
                Frase("Desde P, un arco. Desde Q, *otro igual*.", juntar(Trazo.angulo(vP, 262, 60), [.bola(pP), .bola(pQ), .letra("P", pP, 14, 46, .gis, 36), .letra("Q", pQ, -32, 2, .gis, 36), .arco(pP, 130, 32, 88, .amarillo, grosor: 5, en: 0.7), .arco(pQ, 130, -28, 28, .amarillo, grosor: 5, en: 1.3)]).fijos, ve: "Dos arcos iguales, uno desde P y otro desde Q."),
                Frase("Se cruzan en ~R~.", [.bola(pR, .rosa, r: 11), .letra("R", pR, 30, 12, .rosa, 40, en: 0.2)], ve: "El cruce se llama R."),
            ]),
            Paso(frases: [
                Frase("Une el vértice con R: es la *bisectriz*.", juntar(Trazo.angulo(vP, 262, 60), [.bola(pR), .letra("R", pR, -4, -20, .gis, 36), .seg(vP, vP.a(290, 30), .amarillo, grosor: 6, en: 0.7, dura: 0.6), .texto("bisectriz", 220, 74, 48, .amarillo, en: 1.2)]).fijos, ve: "Una raya va del vértice a R y sigue. Es la bisectriz."),
                Frase("Los dos pedazos ~miden igual~.", [.abre(vP, 74, 30, .rosa), .abre(vP, 74, 30, giro: 30, .rosa, en: 0.4), .seg(vP, vP.a(90, 30), .amarillo, grosor: 6, en: 0.7)], ve: "Los dos pedazos del ángulo, pintados de rosa."),
            ]),
            Paso(frases: [
                Frase("¿Por qué sale? P y Q están *igual de lejos* del vértice…", juntar(Trazo.angulo(vP, 262, 60), [.bola(pP), .bola(pQ), .bola(pR), .letra("P", pP, 14, 46, .gis, 34), .letra("Q", pQ, -32, 2, .gis, 34), .letra("R", pR, 30, 12, .gis, 34), .seg(vP, pP, .amarillo, grosor: 8, en: 0.6), .seg(vP, pQ, .amarillo, grosor: 8, en: 0.9)]).fijos, ve: "Del vértice a P y del vértice a Q hay lo mismo."),
                Frase("…y también ~igual de lejos de R~: no moviste el compás.", [Trazo.seg(pP, pR, .rosa, grosor: 8), .seg(pQ, pR, .rosa, grosor: 8, en: 0.3)].fijos, ve: "De P a R y de Q a R también hay lo mismo."),
                Frase("Si doblas la hoja por en medio, *P cae justo en Q*.", [.seg(vP, vP.a(290, 30), .tenue, grosor: 6), .texto("un lado sobre el otro", 200, 60, 30, .amarillo, en: 0.4)], ve: "Al doblar por la bisectriz, un lado queda sobre el otro."),
            ]),
            Paso(frases: [
                Frase("Si el ángulo mide 60°, cada pedazo mide *30°*.", juntar(Trazo.angulo(vP, 262, 60), [.seg(vP, vP.a(290, 30), .amarillo, en: 0.6), .grados("30°", vP, 120, 14, .amarillo, 34, en: 0.9), .grados("30°", vP, 120, 45, .amarillo, 34, en: 1.1), .texto("60 ÷ 2 = 30", 196, 74, 44, .amarillo, en: 1.4)]), ve: "60 entre 2 son 30."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿La bisectriz y la mediatriz son lo mismo?", [.texto("bisectriz", 171, 160, 56), .texto("mediatriz", 171, 270, 56, .rosa, en: 0.5)], ve: "Bisectriz y mediatriz."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("La *mediatriz* parte un segmento.", [.seg(Lugar(60, 110), Lugar(220, 110)), .seg(Lugar(140, 40), Lugar(140, 180), .amarillo, grosor: 6, en: 0.4), .cuadrito(Lugar(140, 110), 18, en: 0.7), .texto("segmento", 262, 60, 30, .amarillo, en: 0.9)], ve: "Una mediatriz corta un segmento a la mitad."),
                Frase("La ~bisectriz~ parte un ángulo.", juntar(Trazo.angulo(Lugar(60, 370), 170, 56), [.seg(Lugar(60, 370), Lugar(60, 370).a(180, 28), .rosa, grosor: 6, en: 0.6), .texto("ángulo", 272, 330, 34, .rosa, en: 0.9)]), ve: "Una bisectriz parte un ángulo en dos."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es la *bisectriz*? Tócala.", [.seg(Lugar(171, 372), Lugar(171, 372).a(222, 45), grosor: 6), .seg(Lugar(171, 372), Lugar(171, 372).a(222, 135), grosor: 6, en: 0.2), .seg(Lugar(171, 372), Lugar(171, 96), .amarillo, en: 0.5), .seg(Lugar(171, 372), Lugar(171, 372).a(206, 68), .amarillo, en: 0.7), .seg(Lugar(171, 372), Lugar(171, 372).a(206, 116), .amarillo, en: 0.9)], ve: "Un ángulo con tres rayas adentro: una justo en medio y dos más cerca de un lado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(171, 68), (258, 158), (69, 164)], correcto: 0, marca: "sí",
                              bien: "¡Eso! Deja dos pedazos iguales.", casi: "Casi. Un pedazo queda más grande que el otro."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Parte el ángulo A en dos iguales", tipo: .construir(.bisectriz(Lugar(60, 250), grados: 60, r: 110, guias: ["Desde A, jala sobre uno de los lados.", "Misma abertura: toca donde cortó un lado.", "Ahora toca donde cortó el otro lado.", "Con la regla, une A con el cruce."])),
                      guia: "Desde A, jala sobre uno de los lados.", casi: "Casi. Une A con el cruce de los dos arcos.", bien: "Dos pedazos de 30° cada uno."),
            Ejercicio(instruccion: "Partes en dos iguales un ángulo de 84°", tipo: .escribir([Cuenta("Cada pedazo mide", 42, "°")]),
                      guia: "Los dos pedazos miden igual.", casi: "Casi. Parte 84 entre 2.", bien: "84 ÷ 2 = 42."),
            Ejercicio(instruccion: "Ahora parte este, más abierto", tipo: .construir(.bisectriz(Lugar(135, 245), grados: 110, giro: 20, r: 118, guias: ["Igual que antes: empieza en A.", "Toca un corte.", "Toca el otro corte.", "Falta la regla."])),
                      guia: "Igual que antes: empieza en A.", casi: "Casi. Une A con el cruce de los dos arcos.", bien: "55° y 55°: sirve para cualquier ángulo."),
            Ejercicio(instruccion: "La mitad mide 35°. ¿Y el ángulo completo?", tipo: .escribir([Cuenta("Mide", 70, "°")]),
                      guia: "Son dos pedazos iguales.", casi: "Casi. Si una mitad es 35, faltan otros 35.", bien: "35 + 35 = 70."),
            Ejercicio(instruccion: "¿Qué parte un ángulo en dos iguales?", tipo: .elegir(["La bisectriz", "La mediatriz", "El transportador"], correcta: 0),
                      guia: "Una es para ángulos y otra, para segmentos.", casi: "Casi. Esa parte un segmento, o solo mide.", bien: "Bisectriz, para ángulos."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.angulo(Lugar(40, 118), 150, 50), [.seg(Lugar(40, 118), Lugar(40, 118).a(160, 25), .amarillo, grosor: 5), .abre(Lugar(40, 118), 44, 25, .rosa), .abre(Lugar(40, 118), 44, 25, giro: 25, .rosa), .seg(Lugar(40, 118), Lugar(40, 118).a(60, 25), .amarillo), .texto("bisectriz", 262, 66, 30, .amarillo), .texto("dos iguales", 262, 104, 24, .rosa)]),
            descripcion: "Un ángulo partido en dos iguales por su bisectriz.",
            ideas: [.init(titulo: "Corta los lados; desde ahí, dos arcos iguales.", detalle: "Une el vértice con el cruce"), .init(titulo: "Cada pedazo mide la mitad.", detalle: "Uno de 60° queda en 30° y 30°")],
            errorComun: "Confundirla con la mediatriz, que es de segmentos."),
        sigue: "Sigue: copiar un ángulo en otro lugar.")

    private static let vP = Lugar(56, 330), pP = Lugar(186, 330), pQ = Lugar(56, 330).a(130, 60), pR = Lugar(56, 330).a(225.2, 30)
}
