import Foundation

// Triángulos y cuadriláteros: trazarlos con regla y compás.
extension Leccion {
    // MARK: Con sus tres lados

    static let conSusTresLados = Leccion(
        titulo: "Trázalo con sus 3 lados",
        saludo: "Hoy sacamos el compás. ¡Con cuidado, que pica!",
        promesa: "Vas a trazar un triángulo exacto si sabes cuánto mide cada lado.",
        idea: "La punta está donde se cruzan los dos arcos.",
        pasos: [
            Paso(frases: [
                Frase("Quieres un triángulo con lados de *6, 5 y 4 cm*.", [.seg(Lugar(40, 80), Lugar(250, 80), grosor: 7), .texto("6 cm", 300, 91, 32, en: 0.3), .seg(Lugar(40, 150), Lugar(215, 150), grosor: 7, en: 0.5), .texto("5 cm", 265, 161, 32, en: 0.8), .seg(Lugar(40, 220), Lugar(180, 220), grosor: 7, en: 1), .texto("4 cm", 230, 231, 32, en: 1.3)].fijos, ve: "Tres rayas: de 6, de 5 y de 4 centímetros."),
                Frase("Primero revisa que cierre: ~5 + 4 es más que 6~. Sí cierra.", [.texto("5 + 4 = 9", 171, 310, 46, .rosa), .texto("9 > 6", 171, 370, 46, .rosa, en: 0.5)], ve: "5 más 4 es 9, y 9 es mayor que 6."),
            ]),
            Paso(frases: [
                Frase("Con la regla traza un lado. *El más largo* es buena base.", [.seg(tB, tC, .amarillo, grosor: 7), .texto("6 cm", 171, 352, 34, .amarillo, en: 0.5)].fijos, ve: "Una raya acostada de 6 centímetros."),
                Frase("Ponles nombre a sus puntas: ~B~ y ~C~.", [.bola(tB, .rosa), .bola(tC, .rosa, en: 0.2), .letra("B", tB, -24, 12, .rosa), .letra("C", tC, 24, 12, .rosa, en: 0.2)], ve: "La punta izquierda es B y la derecha es C."),
            ]),
            Paso(frases: [
                Frase("Falta la punta A. Está *a 5 cm de B*, pero… ¿hacia dónde?", juntar(base, [20.0, 45, 70, 95].enumerated().map { i, g in Trazo.seg(tB, tB.a(175, g), .tenue, grosor: 4, en: 0.5 + Double(i) * 0.25) }, [20.0, 45, 70, 95].map { Trazo.bola(tB.a(175, $0), .amarillo, en: 1.5) }).fijos, ve: "Desde B salen varias rayas de 5 centímetros, cada una hacia un lado distinto."),
                Frase("Puede ser cualquiera. ~El compás los marca todos~.", [.arco(tB, 175, 8, 104, .rosa, grosor: 6, dura: 0.9)], ve: "Un arco pasa por la punta de todas las rayas."),
            ]),
            Paso(frases: [
                Frase("Abre el compás 5 cm, clava en B y traza *un arco*.", juntar(base, [.arco(tB, 175, 10, 100, .amarillo, grosor: 5, en: 0.6, dura: 0.8), .texto("a 5 de B", 84, 92, 26, .amarillo, en: 1.3)]).fijos, ve: "Un arco de 5 centímetros con centro en B."),
                Frase("Ahora ábrelo 4 cm, clava en C y traza ~el otro~.", [.arco(tC, 140, 80, 165, .rosa, grosor: 5, dura: 0.8), .texto("a 4 de C", 282, 128, 26, .rosa, en: 0.7)], ve: "Un arco de 4 centímetros con centro en C."),
            ]),
            Paso(frases: [
                Frase("El cruce está a 5 de B *y* a 4 de C: ¡esa es A!", juntar(base, arcos, [.bola(tA, .amarillo, r: 11, en: 0.5), .letra("A", tA, 0, -24, .amarillo, 42, en: 0.6)]).fijos, ve: "En el cruce de los dos arcos está el punto A."),
                Frase("Une A con B y con C. ~Quedó exacto~.", [.seg(tB, tA, .rosa, grosor: 7), .seg(tC, tA, .rosa, grosor: 7, en: 0.4), .medida("5 cm", tB, tA, adentro: tC, .rosa, 28, lejos: 34, en: 0.8), .medida("4 cm", tC, tA, adentro: tB, .rosa, 28, lejos: 36, en: 0.8)], ve: "El triángulo queda con lados de 6, 5 y 4 centímetros."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y si nomás uso la regla, a ojo?", juntar(base, [.seg(tB, Lugar(150, 176), .rosa, en: 0.4), .seg(tC, Lugar(166, 168), .rosa, en: 0.7), .texto("¿?", 160, 146, 40, .rosa, en: 1)]), ve: "Dos rayas trazadas a ojo que casi se juntan, pero no."),
            ], cara: .piensa, pose: .barbilla, boton: "Se puede, pero…"),
            Paso(frases: [
                Frase("Tendrías que atinarle a *las dos medidas a la vez*.", juntar(base, arcos, Trazo.figura([tB, tC, tA], .amarillo, grosor: 6, en: 0.4)).fijos, ve: "El triángulo con sus dos arcos."),
                Frase("Con compás, a todos les sale ~el mismo~: basta con 3 medidas.", [.texto("6, 5 y 4", 171, 384, 40, .rosa)], ve: "Con 6, 5 y 4 siempre sale este triángulo."),
            ]),
            Paso(frases: [
                Frase("Los arcos también se cruzan abajo. *¿Es otro triángulo?*", juntar([.seg(uB, uC), .letra("B", uB, -24, 12), .letra("C", uC, 24, 12)], Trazo.figura([uB, uC, uA], .amarillo, grosor: 6, en: 0.3), [.arco(uB, 140, -52, -24, en: 1), .arco(uC, 112, 218, 250, en: 1.3)]).fijos, ve: "Un triángulo hacia arriba y, abajo de la misma base, otro cruce de arcos."),
                Frase("No: es ~el mismo~, volteado como en un espejo.", [.seg(uB, uD, .rosa, grosor: 6), .seg(uC, uD, .rosa, grosor: 6, en: 0.3)], ve: "El triángulo de abajo es igual, pero de cabeza."),
            ]),
            Paso(frases: [
                Frase("A está *a 5 de B y a 4 de C*. ¿Cuál punto es?", juntar(base, [.arco(tB, 175, 6, 100, .tenue, grosor: 5), .arco(tC, 140, 80, 172, .tenue, grosor: 5, en: 0.2), .texto("a 5 de B", 78, 92, 24), .texto("a 4 de C", 288, 128, 24), .bola(qB, r: 11, en: 0.6), .bola(tA, r: 11, en: 0.8), .bola(qC, r: 11, en: 1)]), ve: "Tres puntos: uno solo en el arco de B, uno en el cruce de los dos arcos y uno solo en el arco de C."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(qB.x, qB.y), (qC.x, qC.y), (tA.x, tA.y)], correcto: 2, marca: "A", bien: "¡Eso! Es el único que está en los dos arcos.", casi: "Casi. Ese solo está en un arco."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traza el triángulo con lados BC, DE y FG", tipo: .construir(.triangulo(Lugar(90, 270), Lugar(265, 270), Lugar(25, 30), Lugar(175, 30), Lugar(205, 30), Lugar(325, 30), guias: ["Guarda una medida: jala de D a E.", "Con esa abertura, toca B.", "Ahora guarda la otra: jala de F a G.", "Con esa abertura, toca C.", "Cambia a la regla y une B con el cruce.", "Une C con el mismo cruce."])),
                      guia: "Guarda una medida: jala de D a E.", casi: "Casi. Une con el punto donde se cruzan los dos arcos.", bien: "Tres medidas, un solo triángulo."),
            Ejercicio(instruccion: "A está a 7 cm de B. ¿Cómo la buscas?", tipo: .elegir(["Con un arco desde B", "Con una raya, a ojo", "Con un arco desde C"], correcta: 0),
                      guia: "¿Qué marca todos los puntos a 7 cm de B?", casi: "Casi. Hay muchos puntos a 7 cm de B: ¿quién los marca todos?", bien: "Clavas en B: todo el arco está a 7 cm."),
            Ejercicio(instruccion: "Traza un equilátero con base BC", tipo: .construir(.equilatero(Lugar(95, 250), Lugar(255, 250), guias: ["Sus 3 lados miden igual: jala de B a C.", "Misma abertura: toca C.", "Cambia a la regla y une B con el cruce.", "Une C con el cruce."])),
                      guia: "Sus tres lados miden lo mismo que BC.", casi: "Casi. Une con el cruce de los dos arcos.", bien: "Una sola abertura para los tres lados."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(dice: "Para 8, 6 y 5 cm: tracé 8, y abrí 6 en B y 6 en C.", error: "Le faltó cambiar a 5 cm", otras: ["Empezó por el más largo", "Usó el compás dos veces"], arregla: "Trázalo bien: lados BC, DE y FG", .construir(.triangulo(Lugar(75, 275), Lugar(275, 275), Lugar(25, 40), Lugar(175, 40), Lugar(205, 40), Lugar(330, 40), guias: ["Guarda una medida: jala de D a E.", "Toca B.", "Guarda la otra: jala de F a G.", "Toca C.", "Con la regla, une B con el cruce.", "Y C con el cruce."])), guia: "Cada lado lleva su propia abertura.")),
                      guia: "Compara sus aberturas con las tres medidas.", casi: "Casi. Eso está bien. ¿Qué medida nunca usó?", bien: "Con 6 y 6 salía un isósceles, no el que quería."),
            Ejercicio(instruccion: "Traza el triángulo BC, DE y FG, sin ayuda", tipo: .construir(.triangulo(Lugar(120, 265), Lugar(255, 265), Lugar(25, 40), Lugar(205, 40), Lugar(235, 40), Lugar(330, 40), guias: [])),
                      guia: "DE desde B y FG desde C.", casi: "Casi. Une con el cruce de los dos arcos.", bien: "¡Listo! Ya lo traza el compás, no tu ojo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aT), [.arco(aT[0], 125, 22, 66, .amarillo), .arco(aT[1], 100, 104, 152, .rosa), .bola(aT[2], .amarillo), .letra("B", aT[0], -18, 8, .gis, 26), .letra("C", aT[1], 18, 8, .gis, 26), .letra("A", aT[2], 0, -14, .amarillo, 26), .texto("desde B", 290, 44, 21, .amarillo), .texto("desde C", 290, 74, 21, .rosa)]),
            descripcion: "Un triángulo. Un arco desde B y otro desde C se cruzan en A.",
            ideas: [.init(titulo: "La punta está donde se cruzan los arcos.", detalle: "Un arco desde cada extremo de la base"), .init(titulo: "Con 3 lados sale un solo triángulo.", detalle: "Si cambia de lado, es el mismo volteado")],
            errorComun: "No cambiar la abertura para el segundo lado."),
        sigue: "Sigue: ¿y si sabes un ángulo?")

    private static let tB = Lugar(66, 310), tC = Lugar(276, 310), tA = Trazo.tres(66, 310, base: 210, izquierdo: 175, derecho: 140)[2]
    private static let qB = tB.a(175, 86), qC = tC.a(140, 158)
    private static let base: [Trazo] = [.seg(tB, tC), .bola(tB), .bola(tC), .letra("B", tB, -24, 12), .letra("C", tC, 24, 12)]
    private static let arcos: [Trazo] = [.arco(tB, 175, 10, 100, .tenue, grosor: 5), .arco(tC, 140, 80, 165, .tenue, grosor: 5)]
    /// El mismo triángulo, más chico y con lugar abajo para su espejo.
    private static let uB = Lugar(87, 205), uC = Lugar(255, 205), uA = Trazo.tres(87, 205, base: 168, izquierdo: 140, derecho: 112)[2], uD = Lugar(uA.x, 410 - uA.y)
    private static let aT = Trazo.tres(60, 120, base: 150, izquierdo: 125, derecho: 100)

    // MARK: Con otros datos

    static let conOtrosDatos = Leccion(
        titulo: "Trázalo con otros datos",
        saludo: "A veces no sabes los tres lados. ¡Y no pasa nada!",
        promesa: "Vas a trazar un triángulo sabiendo solo algunos lados y ángulos.",
        idea: "Con 2 lados y el ángulo entre ellos, alcanza.",
        pasos: [
            Paso(frases: [
                Frase("Sabes *dos lados* y el ángulo que hay entre ellos.", [.seg(dB, dC, .amarillo, grosor: 7), .seg(dB, dA, .amarillo, grosor: 7, en: 0.4), .abre(dB, 40, 50, .gis, en: 0.8), .mideEntre("50°", dB, dC, dA, 66, .gis, 26, en: 0.9), .texto("6 cm", 200, 340, 30, .amarillo, en: 1), .medida("4 cm", dB, dA, adentro: dC, .amarillo, 30, lejos: 40, en: 1)].fijos, ve: "Un ángulo de 50 grados. Uno de sus lados mide 6 centímetros y el otro mide 4."),
                Frase("El tercer lado no lo sabes. ~No hace falta~.", [.seg(dA, dC, .rosa, grosor: 5), .texto("¿?", 268, 236, 40, .rosa, en: 0.4)], ve: "Falta el tercer lado, que no se sabe cuánto mide."),
            ]),
            Paso(frases: [
                Frase("Traza el de 6 cm. En B, *mide 50°* con el transportador.", juntar([.seg(dB, dC), .letra("B", dB, 0, 46), .letra("C", dC, 24, 12)], Trazo.transportador(dB, 84, rosa: false, en: 0.4), [.bola(dB.a(98, 50), .amarillo, r: 8, en: 1.5)]).fijos, ve: "El transportador en B. Una marca señala los 50 grados."),
                Frase("Traza una raya de B a la marca. ~Que siga de largo~.", Trazo.sinFin(dB, dB.a(210, 50), .rosa, grosor: 6), ve: "Una raya sale de B, pasa por la marca y sigue."),
            ]),
            Paso(frases: [
                Frase("Sobre esa raya, *mide 4 cm desde B*: ahí va A.", juntar([.seg(dB, dC), .letra("B", dB, 0, 46), .letra("C", dC, 24, 12)], Trazo.sinFin(dB, dB.a(210, 50), .tenue), [.seg(dB, dA, .amarillo, grosor: 7, en: 0.5), .bola(dA, .amarillo, r: 10, en: 0.9), .letra("A", dA, -20, -14, .amarillo, 40, en: 1)]).fijos, ve: "A está sobre la raya, a 4 centímetros de B."),
                Frase("Une A con C. ~El tercer lado sale solo~.", [.seg(dA, dC, .rosa, grosor: 7)], ve: "La raya de A a C cierra el triángulo."),
            ]),
            Paso(frases: [
                Frase("Otro caso: sabes *un lado* y los ángulos de sus dos puntas.", [.seg(gB, gC, .amarillo, grosor: 7), .texto("5 cm", 171, 352, 32, .amarillo, en: 0.3), .letra("B", gB, -24, 12), .letra("C", gC, 24, 12)].fijos, ve: "El lado B C mide 5 centímetros."),
                Frase("Abre ~40° en B y 60° en C~, con el transportador.", juntar(Trazo.sinFin(gB, gB.a(225, 40), .rosa), Trazo.sinFin(gC, gC.a(180, 120), .rosa, en: 0.5), [.mideEntre("40°", gB, gC, gA, 60, .gis, 22, en: 0.9), .mideEntre("60°", gC, gB, gA, 46, .gis, 22, en: 0.9)]), ve: "De B sale una raya a 40 grados y de C otra a 60 grados."),
            ]),
            Paso(frases: [
                Frase("Donde se cruzan las rayas está *A*. ¡No mediste más lados!", juntar(Trazo.figura([gB, gC, gA]), [.letra("B", gB, -24, 12), .letra("C", gC, 24, 12), .mideEntre("40°", gB, gC, gA, 60, .gis, 22), .mideEntre("60°", gC, gB, gA, 46, .gis, 22), .bola(gA, .amarillo, r: 11, en: 0.6), .letra("A", gA, 0, -24, .amarillo, 42, en: 0.7)]).fijos, ve: "El triángulo completo, con A en el cruce."),
                Frase("Y el ángulo de A también sale solo: ~180° − 100° = 80°~.", [.mideEntre("80°", gA, gB, gC, 42, .rosa, 23), .texto("180° − 100° = 80°", 171, 384, 38, .rosa, en: 0.3)], ve: "El ángulo de A mide 80 grados."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y si solo sé los tres ángulos?", juntar([.texto("40°", 66, 200, 48), .texto("60°", 171, 200, 48, en: 0.3), .texto("80°", 276, 200, 48, en: 0.6), .texto("¿alcanza?", 171, 290, 44, .rosa, en: 1)]), ve: "Se saben los ángulos: 40, 60 y 80 grados. ¿Alcanza?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a probar"),
            Paso(frases: [
                Frase("Salen *muchos*: todos miden 40°, 60° y 80°.", juntar(Trazo.figura(Trazo.conAngulos(Lugar(30, 150), base: 90, 40, 60)), Trazo.figura(Trazo.conAngulos(Lugar(160, 150), base: 150, 40, 60), en: 0.4), Trazo.figura(Trazo.conAngulos(Lugar(46, 350), base: 240, 40, 60), en: 0.8)).fijos, ve: "Tres triángulos con la misma forma: uno chico, uno mediano y uno grande."),
                Frase("Misma forma, otro tamaño. ~Te falta saber un lado~.", [.texto("¿cuál de todos?", 171, 394, 36, .rosa)], ve: "No se sabe cuál de todos es."),
            ]),
            Paso(frases: [
                Frase("Sirve para medir *sin llegar*, como el ancho de un río.", juntar([.seg(Lugar(20, 130), Lugar(322, 130), .tenue, grosor: 6), .seg(Lugar(20, 290), Lugar(322, 290), .tenue, grosor: 6), .texto("río", 60, 222, 32, .tenue)], [.bola(rA2, .gis, r: 12, en: 0.4), .texto("árbol", rA2.x, 98, 32, en: 0.5), .seg(rB2, rC2, .amarillo, grosor: 8, en: 0.9)]).fijos, ve: "Un río con un árbol del otro lado. De este lado hay una raya marcada en la orilla."),
                Frase("Mides ~un lado y dos ángulos~, sin mojarte los pies.", [.seg(rB2, rA2, .rosa), .seg(rC2, rA2, .rosa, en: 0.3), .entre(rB2, rC2, rA2, 34, .rosa, en: 0.6), .entre(rC2, rB2, rA2, 34, .rosa, en: 0.7), .texto("aquí sí mides", 171, 344, 32, .amarillo, en: 0.9)], ve: "Desde cada punta de la raya se mira el árbol. Queda un triángulo."),
            ]),
            Paso(frases: [
                Frase("¿Con cuáles datos te sale *un solo* triángulo?", [.texto("40°, 60° y 80°", 204, 116, 35), .texto("5 cm y 60°", 204, 216, 35, en: 0.3), .texto("5 cm, 40° y 60°", 204, 316, 35, en: 0.6)], ve: "Tres opciones: tres ángulos; un lado y un ángulo; un lado y dos ángulos."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(40, 102), (40, 202), (40, 302)], correcto: 2, marca: "sí", bien: "¡Eso! Un lado y sus dos ángulos: ya no se mueve nada.", casi: "Casi. Con esos datos salen muchos distintos."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "El ángulo B ya está. Marca DE y FG, y cierra", tipo: .construir(.ladoAnguloLado(Lugar(70, 275), grados: 55, Lugar(25, 30), Lugar(175, 30), Lugar(215, 30), Lugar(320, 30), guias: ["Guarda una medida: jala de D a E.", "Con esa abertura, toca B.", "Guarda la otra: jala de F a G.", "Toca B otra vez.", "Con la regla, une un corte de cada lado."])),
                      guia: "Las dos medidas se marcan desde B.", casi: "Casi. Une un corte grande con uno chico, uno de cada lado.", bien: "Dos lados y el ángulo entre ellos. ¡Alcanzó!"),
            Ejercicio(instruccion: "¿Cuánto mide el ángulo de A?", tipo: .mira(Lamina(juntar(Trazo.figura(lG), [.mideEntre("50°", lG[0], lG[1], lG[2], 40, .gis, 20), .mideEntre("60°", lG[1], lG[0], lG[2], 36, .gis, 20), .letra("A", lG[2], 0, -8, .amarillo, 26), .texto("6 cm", 167, 146, 21)]), ve: "Un triángulo con base de 6 centímetros. Los ángulos de la base miden 50 y 60 grados."), .escribir([Cuenta("Mide", 70, "°")])),
                      guia: "Los tres juntan 180°.", casi: "Casi. Suma 50 y 60, y réstalo de 180.", bien: "180 − 110 = 70. Ese no hacía falta medirlo."),
            Ejercicio(instruccion: "Mide 60°, 60° y 60°. ¿Qué te falta saber?", tipo: .elegir(["Un lado", "Otro ángulo", "Nada"], correcta: 0),
                      guia: "¿De qué tamaño lo trazas?", casi: "Casi. Hay equiláteros chicos y grandes.", bien: "Con un lado ya sabes de qué tamaño es."),
            Ejercicio(instruccion: "7 cm, 5 cm y 40° entre ellos: ¿cuántos salen?", tipo: .elegir(["Ninguno", "Muchos", "Uno solo"], correcta: 2),
                      guia: "Es como el primero que trazaste.", casi: "Casi. Trázalo en tu mente: ¿algo se puede mover?", bien: "Uno solo: el tercer lado ya quedó decidido."),
            Ejercicio(instruccion: "Traza el triángulo sin ayuda: es obtuso", tipo: .construir(.ladoAnguloLado(Lugar(150, 275), grados: 120, Lugar(25, 30), Lugar(165, 30), Lugar(220, 30), Lugar(320, 30), guias: [])),
                      guia: "Marca DE y FG desde B, uno en cada lado.", casi: "Casi. Une el corte de DE con el de FG, uno de cada lado.", bien: "¡Listo! El tercer lado salió solo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aL), [.seg(aL[0], aL[1], .amarillo, grosor: 7), .seg(aL[0], aL[2], .amarillo, grosor: 7), .entre(aL[0], aL[1], aL[2], 24, .rosa)], Trazo.figura(aM), [.seg(aM[0], aM[1], .amarillo, grosor: 7), .entre(aM[0], aM[1], aM[2], 24, .rosa), .entre(aM[1], aM[0], aM[2], 20, .rosa), .texto("2 lados y 1 ángulo", 86, 130, 19), .texto("1 lado y 2 ángulos", 250, 130, 19)]),
            descripcion: "Un triángulo con dos lados y el ángulo entre ellos marcados. Otro con un lado y sus dos ángulos.",
            ideas: [.init(titulo: "2 lados y el ángulo entre ellos: alcanza.", detalle: "También 1 lado y sus dos ángulos"), .init(titulo: "Con 3 ángulos no alcanza.", detalle: "Salen muchos, de distinto tamaño")],
            errorComun: "Medir un ángulo que no está entre los dos lados."),
        sigue: "Sigue: ¿qué tan alto es un triángulo?")

    private static let dB = Lugar(110, 300), dC = Lugar(290, 300), dA = Lugar(110, 300).a(120, 50)
    private static let gT = Trazo.conAngulos(Lugar(81, 300), base: 180, 40, 60), gB = gT[0], gC = gT[1], gA = gT[2]
    private static let rB2 = Lugar(80, 290), rC2 = Lugar(270, 290), rA2 = Lugar(190, 130)
    private static let lG = Trazo.conAngulos(Lugar(102, 124), base: 130, 50, 60), aL = Trazo.conAngulos(Lugar(30, 104), base: 116, 50, 62), aM = Trazo.conAngulos(Lugar(192, 104), base: 116, 50, 62)
}
