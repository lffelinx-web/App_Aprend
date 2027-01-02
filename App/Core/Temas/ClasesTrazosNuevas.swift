import Foundation

// Ángulos y trazos: copiar un ángulo, la perpendicular y las paralelas.
extension Leccion {
    // MARK: Copiar un ángulo

    static let copiarUnAngulo = Leccion(
        titulo: "Copiar un ángulo",
        saludo: "Hoy haces un gemelo: otro ángulo que mide igual.",
        promesa: "Vas a copiar un ángulo exacto sin saber cuánto mide.",
        idea: "Mismo arco y misma distancia: mismo ángulo.",
        pasos: [
            Paso(frases: [
                Frase("Quiero *este mismo ángulo*, pero acá abajo.", juntar(Trazo.angulo(kA, 170, 45), [.letra("A", kA, -20, 14), .seg(kB, Lugar(300, 350), .amarillo, en: 0.8), .letra("B", kB, -20, 14, .amarillo, en: 1)]).fijos, ve: "Un ángulo con vértice en A. Abajo, una raya que empieza en B."),
                Frase("Sin transportador: ~solo compás y regla~.", [.texto("¿cuánto mide?", 230, 250, 30, .rosa), .tacha(140, 320, y: 240, en: 0.4)], ve: "¿Cuánto mide?, tachado. No hace falta saberlo."),
                Frase("Sirve para que dos piezas *encajen igual*: un techo, un marco…", [.texto("techos · marcos · mosaicos", 186, 398, 25, .amarillo)], ve: "Techos, marcos y mosaicos."),
            ]),
            Paso(frases: [
                Frase("Clava en A y traza un arco: corta en *P y Q*.", juntar(copia(q: false), [.arco(kA, 110, -8, 54, .amarillo, grosor: 5, en: 0.6), .bola(kP, .amarillo, r: 9, en: 1.1), .letra("P", kP, 16, 40, .amarillo, 34, en: 1.2), .bola(kQ, .amarillo, r: 9, en: 1.3), .letra("Q", kQ, 4, -18, .amarillo, 34, en: 1.4)]).fijos, ve: "Un arco con centro en A corta los lados en P y Q."),
                Frase("El ~mismo arco~, ahora clavado en B: corta en R.", [.arco(kB, 110, -8, 62, .rosa, grosor: 5), .bola(kR, .rosa, r: 9, en: 0.5), .letra("R", kR, 16, 40, .rosa, 34, en: 0.6)], ve: "El mismo arco con centro en B corta la raya en R."),
            ]),
            Paso(frases: [
                Frase("Ahora abre el compás *de P a Q*.", juntar(copia(), [.arco(kA, 110, -8, 54, .tenue), .arco(kB, 110, -8, 62, .tenue), .seg(kP, kQ, .amarillo, grosor: 7, en: 0.6)]).fijos, ve: "La distancia de P a Q, marcada en amarillo."),
                Frase("Clávalo en R y corta el arco: sale ~S~.", [.arco(kR, kP.distancia(a: kQ), 88, 138, .rosa, grosor: 5), .bola(kS, .rosa, r: 10, en: 0.5), .letra("S", kS, 6, -20, .rosa, 38, en: 0.6)], ve: "Un arco chico desde R corta al otro en S."),
            ]),
            Paso(frases: [
                Frase("Une B con S: *es el mismo ángulo*.", juntar(copia(), [.bola(kS), .letra("S", kS, -22, 0, .gis, 32), .seg(kB, kB.a(170, 45), .amarillo, grosor: 6, en: 0.6)]).fijos, ve: "Una raya va de B a S y completa el ángulo."),
                Frase("Miden igual: son ángulos ~congruentes~.", [.abre(kA, 44, 45, .rosa), .abre(kB, 44, 45, .rosa, en: 0.3)], ve: "Los dos ángulos, pintados de rosa."),
            ]),
            Paso(frases: [
                Frase("¿Por qué sale? Los dos arcos son *iguales*…", juntar(copia(), [.seg(kB, kB.a(170, 45)), .bola(kS), .letra("S", kS, -22, 0, .gis, 32), .arco(kA, 110, 0, 45, .amarillo, grosor: 6, en: 0.4), .arco(kB, 110, 0, 45, .amarillo, grosor: 6, en: 0.7)]).fijos, ve: "Los dos arcos grandes, en amarillo."),
                Frase("…y de P a Q hay ~lo mismo~ que de R a S.", [.seg(kP, kQ, .rosa, grosor: 7), .seg(kR, kS, .rosa, grosor: 7, en: 0.4)], ve: "Las rayas P Q y R S, iguales y en rosa."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y si mi segundo arco sale más grande?", juntar(copia(q: false), [.arco(kA, 110, -8, 54, .gis, en: 0.4), .arco(kB, 165, -8, 48, .rosa, grosor: 5, en: 0.8)]), ve: "Un arco chico en A y uno más grande en B."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Entonces la copia queda *más cerrada*.", juntar(copia(q: false), [.arco(kA, 110, 0, 45, .gis), .seg(kP, kQ, .rosa, grosor: 6, en: 0.3), .arco(kB, 165, -6, 40, .gis, en: 0.6), .seg(kB.a(165, 0), kB.a(165, 29.6), .rosa, grosor: 6, en: 0.9), .seg(kB, kB.a(200, 29.6), .amarillo, en: 1.2)]).fijos, ve: "Con un arco más grande, la misma distancia abre menos."),
                Frase("Los dos primeros arcos llevan ~la misma abertura~.", [.texto("¡mismo arco!", 226, 396, 38, .rosa)], ve: "¡Mismo arco!"),
            ]),
            Paso(frases: [
                Frase("El compás ya va de P a Q. ¿*Dónde se clava* ahora?", juntar(Trazo.angulo(kA, 160, 45), [.letra("A", kA, -20, 14), .arco(kA, 110, -6, 52, .tenue), .seg(kP, kQ, .amarillo, grosor: 6, en: 0.3), .letra("P", kP, 16, 40, .gis, 32), .letra("Q", kQ, 4, -18, .gis, 32), .seg(kB, Lugar(320, 350), en: 0.6), .arco(kB, 110, -12, 62, .gis, en: 0.8)]), ve: "El ángulo de arriba con P y Q. Abajo, el arco y tres lugares en la raya: el inicio, donde la corta el arco y la punta."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(40, 350), (150, 350), (260, 350)], correcto: 1, marca: "R",
                              bien: "¡Eso! En R, donde el arco corta la raya.", casi: "Casi. Busca donde el arco corta la raya."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Copia el ángulo A en B", tipo: .construir(.copiarAngulo(Lugar(50, 135), grados: 50, en: Lugar(155, 280), r: 120, guias: ["Desde A, jala sobre su lado de abajo.", "El mismo arco en B: solo tócala.", "Jala de un corte al otro, en el ángulo A.", "Toca donde el arco de B corta su raya.", "Con la regla, une B con el cruce."])),
                      guia: "Desde A, jala sobre su lado de abajo.", casi: "Casi. Une B con el último cruce que hiciste.", bien: "Dos ángulos gemelos, sin medir nada."),
            Ejercicio(instruccion: "B es copia de A. ¿Cuánto mide B?", tipo: .mira(Lamina(juntar(Trazo.angulo(Lugar(40, 124), 116, 72), [.abre(Lugar(40, 124), 30, 72, .amarillo), .grados("72°", Lugar(40, 124), 62, 34, .amarillo, 26), .letra("A", Lugar(40, 124), -20, 10)], Trazo.angulo(Lugar(206, 124), 104, 72, giro: 10), [.abre(Lugar(206, 124), 30, 72, giro: 10, .rosa), .grados("¿?", Lugar(206, 124), 58, 46, .rosa, 26), .letra("B", Lugar(206, 124), -20, 10)]), ve: "El ángulo A mide 72 grados. El ángulo B es su copia, un poco girado."), .escribir([Cuenta("Mide", 72, "°")])),
                      guia: "Está un poco girado, pero es su copia.", casi: "Casi. Una copia mide lo mismo.", bien: "Congruentes: miden igual."),
            Ejercicio(instruccion: "Copia A en B. Ahora es un ángulo obtuso", tipo: .construir(.copiarAngulo(Lugar(140, 95), grados: 115, en: Lugar(70, 280), r: 80, guias: ["Son los mismos pasos: empieza en A.", "Mismo arco en B.", "De un corte al otro.", "En B, donde el arco corta la raya.", "Falta la regla."])),
                      guia: "Son los mismos pasos: empieza en A.", casi: "Casi. Une B con el último cruce que hiciste.", bien: "También sale con los obtusos."),
            Ejercicio(instruccion: "¿Qué no debe cambiar entre A y B?", tipo: .elegir(["La abertura del primer arco", "El largo de los lados", "Hacia dónde mira"], correcta: 0),
                      guia: "Si el segundo arco sale más grande, ¿qué pasa?", casi: "Casi. Eso puede cambiar y el ángulo es el mismo.", bien: "El mismo arco en los dos."),
            Ejercicio(instruccion: "Copia A en B, sin ayuda", tipo: .construir(.copiarAngulo(Lugar(26, 95), grados: 35, en: Lugar(60, 280), r: 120, guias: [])),
                      guia: "Arco, mismo arco, distancia y regla.", casi: "Casi. Revisa desde dónde trazaste el último arco.", bien: "¡Listo! Ya copias cualquier ángulo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.angulo(Lugar(30, 104), 120, 40), [.arco(Lugar(30, 104), 76, -6, 48, .amarillo), .seg(Lugar(106, 104), Lugar(30, 104).a(76, 40), .rosa, grosor: 5), .letra("A", Lugar(30, 104), 0, 28, .gis, 24)], Trazo.angulo(Lugar(194, 104), 120, 40), [.arco(Lugar(194, 104), 76, -6, 48, .amarillo), .seg(Lugar(270, 104), Lugar(194, 104).a(76, 40), .rosa, grosor: 5), .letra("B", Lugar(194, 104), 0, 28, .gis, 24)]),
            descripcion: "Dos ángulos iguales con el mismo arco y la misma distancia entre los cortes.",
            ideas: [.init(titulo: "Mismo arco en A y en B.", detalle: "Luego copia la distancia entre los cortes"), .init(titulo: "Ángulos congruentes: miden igual.", detalle: "No importa hacia dónde miren")],
            errorComun: "Cambiar la abertura del arco en la copia."),
        sigue: "Sigue: el camino más corto a una recta.")

    private static let kA = Lugar(40, 180), kB = Lugar(40, 350), kP = Lugar(150, 180), kQ = Lugar(40, 180).a(110, 45), kR = Lugar(150, 350), kS = Lugar(40, 350).a(110, 45)
    /// El ángulo A y la raya de B, con los cortes que ya se hicieron.
    private static func copia(q: Bool = true) -> [Trazo] {
        juntar(Trazo.angulo(kA, 170, 45), [.letra("A", kA, -20, 14), .seg(kB, Lugar(300, 350)), .letra("B", kB, -20, 14)],
               q ? [.bola(kP), .letra("P", kP, 16, 40, .gis, 32), .bola(kQ), .letra("Q", kQ, 4, -18, .gis, 32), .bola(kR), .letra("R", kR, 16, 40, .gis, 32)] : [])
    }

    // MARK: Perpendicular

    static let elCaminoMasCorto = Leccion(
        titulo: "El camino más corto",
        saludo: "¡Va a llover! ¿Por dónde llegas antes a la calle?",
        promesa: "Vas a trazar el camino más corto de un punto a una recta.",
        idea: "La distancia a una recta se mide derecho: a 90°.",
        pasos: [
            Paso(frases: [
                Frase("Estás en P. ¿Cuál es el camino *más corto* a la calle?", [.seg(Lugar(20, 290), Lugar(322, 290), grosor: 7), .bola(dP, .amarillo, r: 11), .letra("P", dP, 0, -24, .amarillo, 42), .seg(dP, Lugar(60, 290), .tenue, en: 0.5), .seg(dP, Lugar(150, 290), .tenue, en: 0.8), .seg(dP, Lugar(296, 290), .tenue, en: 1.1), .texto("calle", 280, 340, 34, en: 1.3)].fijos, ve: "Un punto P arriba de una calle y tres caminos."),
                Frase("El que ~cae derecho~. Los demás van chuecos y son más largos.", [.seg(dP, Lugar(150, 290), .rosa, grosor: 8)], ve: "El camino de en medio, que cae derecho, en rosa."),
            ]),
            Paso(frases: [
                Frase("Con la calle hace 90°: es *perpendicular*.", [.seg(Lugar(20, 290), Lugar(322, 290)), .bola(dP), .letra("P", dP, 0, -24, .gis, 40), .seg(dP, Lugar(150, 290), .amarillo, grosor: 6, en: 0.4), .cuadrito(Lugar(150, 290), 28, en: 0.8), .texto("perpendicular", 171, 360, 44, .amarillo, en: 1.1)].fijos, ve: "El camino hace un ángulo recto con la calle. Es perpendicular."),
                Frase("Lo que mide ese camino es ~la distancia~ de P a la recta.", [.texto("distancia", 262, 206, 32, .rosa), .linea("M192 114V286", .rosa, grosor: 4, en: 0.3), .linea("M183 114H201M183 286H201", .rosa, grosor: 4, en: 0.5, dura: 0.2)], ve: "El largo del camino es la distancia."),
            ]),
            Paso(frases: [
                Frase("Para trazarlo: clava en P y *corta la recta dos veces*.", [.seg(Lugar(20, 250), Lugar(322, 250)), .bola(eP), .letra("P", eP, 0, -22, .gis, 40), .arco(eP, 184, 212, 328, .amarillo, grosor: 5, en: 0.6, dura: 0.9)].fijos, ve: "Un arco grande desde P corta la recta en dos lugares."),
                Frase("A y B quedan ~igual de lejos~ de P.", [.bola(eA, .rosa, r: 10), .letra("A", eA, -14, 48, .rosa, 38, en: 0.2), .bola(eB, .rosa, r: 10, en: 0.4), .letra("B", eB, 14, 48, .rosa, 38, en: 0.6)], ve: "Los cortes se llaman A y B."),
            ]),
            Paso(frases: [
                Frase("Desde A y desde B, *el mismo arco*: se cruzan abajo.", juntar(calleAB, [.arco(eA, 140, -66, -18, .amarillo, grosor: 5, en: 0.5), .arco(eB, 140, 198, 246, .amarillo, grosor: 5, en: 1), .bola(eC, .amarillo, r: 9, en: 1.5)]).fijos, ve: "Dos arcos iguales, desde A y desde B, se cruzan abajo de la recta."),
                Frase("De P a ese cruce: ~la perpendicular~.", [.seg(eP, Lugar(171, 384), .rosa, grosor: 6), .cuadrito(Lugar(171, 250), 26, .rosa, en: 0.5)], ve: "Una raya va de P al cruce y hace un ángulo recto con la recta."),
            ]),
            Paso(frases: [
                Frase("¿Lo reconoces? Es *la mediatriz* de AB.", juntar(calleAB, [.seg(eP, Lugar(171, 384), .amarillo, grosor: 6, en: 0.4), .cuadrito(Lugar(171, 250), 26, en: 0.8)]).fijos, ve: "La misma línea es la mediatriz de A B."),
                Frase("Pasa por P porque P está ~igual de lejos~ de A y de B.", [.seg(eP, eA, .rosa), .seg(eP, eB, .rosa, en: 0.3)], ve: "Dos rayas iguales van de P a A y a B."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y si P ya está sobre la recta?", [.seg(Lugar(20, 220), Lugar(322, 220)), .bola(Lugar(171, 220), .rosa, r: 12, en: 0.5), .letra("P", Lugar(171, 220), 0, -26, .rosa, 44, en: 0.6)], ve: "Una recta con el punto P encima."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Desde P, marca A y B *a los dos lados*.", [.seg(Lugar(20, 220), Lugar(322, 220)), .bola(Lugar(171, 220)), .letra("P", Lugar(171, 220), 22, -14, .gis, 36), .arco(Lugar(171, 220), 80, -24, 24, .amarillo, grosor: 5, en: 0.5), .arco(Lugar(171, 220), 80, 156, 204, .amarillo, grosor: 5, en: 0.5), .letra("A", Lugar(91, 220), -24, -16, .amarillo, 36, en: 0.9), .letra("B", Lugar(251, 220), 24, -16, .amarillo, 36, en: 0.9)].fijos, ve: "Dos marcas, A y B, a la misma distancia de P."),
                Frase("Y traza ~la mediatriz~ de AB: pasa por P.", [.arco(Lugar(91, 220), 130, 30, 72, .tenue), .arco(Lugar(251, 220), 130, 108, 150, .tenue), .arco(Lugar(91, 220), 130, -72, -30, .tenue, en: 0.3), .arco(Lugar(251, 220), 130, 210, 252, .tenue, en: 0.3), .seg(Lugar(171, 70), Lugar(171, 370), .rosa, grosor: 6, en: 0.8)], ve: "La mediatriz de A B pasa por P y es perpendicular a la recta."),
            ]),
            Paso(frases: [
                Frase("¿Cuál raya es *la distancia* de P a la recta?", [.seg(Lugar(270, 40), Lugar(270, 384), grosor: 7), .bola(Lugar(60, 100), .amarillo, r: 11), .letra("P", Lugar(60, 100), 0, -24, .amarillo, 40), .seg(Lugar(60, 100), Lugar(270, 100), en: 0.4), .seg(Lugar(60, 100), Lugar(270, 210), en: 0.7), .seg(Lugar(60, 100), Lugar(270, 330), en: 1)], ve: "Una recta parada y tres rayas desde P. La primera llega derecho y las otras dos, chuecas."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(270, 100), (270, 210), (270, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! Llega derecho, a 90°: es la más corta.", casi: "Casi. Esa llega chueca, y es más larga."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traza desde P la perpendicular a la recta", tipo: .construir(.perpendicular(desde: Lugar(175, 60), a: Rayon(a: Lugar(10, 165), b: Lugar(340, 165), clase: .recta), r: 140, guias: ["Desde P, jala hasta pasar la recta.", "Misma abertura: toca un corte.", "Ahora toca el otro corte.", "Con la regla, une P con el cruce de abajo."])),
                      guia: "Desde P, jala hasta pasar la recta.", casi: "Casi. Une P con el cruce de los dos arcos.", bien: "Cae derecho: ese es el camino más corto."),
            Ejercicio(instruccion: "¿A qué distancia está P de la recta?", tipo: .mira(Lamina([.seg(Lugar(20, 124), Lugar(314, 124)), .bola(Lugar(150, 28), .amarillo), .letra("P", Lugar(150, 28), -24, 6, .amarillo, 28), .seg(Lugar(150, 28), Lugar(44, 124)), .seg(Lugar(150, 28), Lugar(150, 124)), .seg(Lugar(150, 28), Lugar(290, 124)), .cuadrito(Lugar(150, 124), 15), .texto("7 cm", 66, 72, 23), .texto("5 cm", 182, 90, 23), .texto("9 cm", 256, 72, 23)], ve: "Tres rayas van de P a la recta. Miden 7, 5 y 9 centímetros. La de 5 hace un ángulo recto."), .elegir(["7 cm", "5 cm", "9 cm"], correcta: 1)),
                      guia: "Busca el cuadrito.", casi: "Casi. La distancia se mide a 90°.", bien: "5 cm: la que cae derecho."),
            Ejercicio(instruccion: "P está en la recta. Traza la perpendicular", tipo: .construir(.perpendicular(en: Lugar(175, 150), de: Rayon(a: Lugar(10, 150), b: Lugar(340, 150), clase: .recta), r: 62, guias: ["Desde P, jala un poco sobre la recta.", "Jala de un corte hasta el otro.", "Misma abertura: toca el otro corte.", "Une los dos cruces."])),
                      guia: "Desde P, jala un poco sobre la recta.", casi: "Casi. Une los cruces de los dos arcos grandes.", bien: "Es la mediatriz de los dos cortes."),
            Ejercicio(instruccion: "Una perpendicular forma ángulos de…", tipo: .elegir(["90°", "180°", "45°"], correcta: 0),
                      guia: "Piensa en la esquina de una hoja.", casi: "Casi. Cae derecho, como una esquina.", bien: "90°: los cuatro son rectos."),
            Ejercicio(instruccion: "Traza la perpendicular, sin ayuda", tipo: .construir(.perpendicular(desde: Lugar(120, 70), a: Rayon(a: Lugar(10, 210), b: Lugar(340, 130), clase: .recta), r: 135, guias: [])),
                      guia: "La recta está inclinada, pero es igual.", casi: "Casi. Une P con el cruce de los dos arcos.", bien: "¡Listo! Derecho a la recta, aunque esté inclinada."),
        ],
        apunte: Apunte(
            trazos: [.seg(Lugar(20, 104), Lugar(216, 104)), .bola(Lugar(118, 24), .amarillo), .letra("P", Lugar(118, 24), -22, 8, .amarillo, 26), .seg(Lugar(118, 24), Lugar(118, 104), .amarillo), .cuadrito(Lugar(118, 104), 16), .seg(Lugar(118, 24), Lugar(40, 104), .tenue, grosor: 4), .seg(Lugar(118, 24), Lugar(200, 104), .tenue, grosor: 4), .texto("distancia", 272, 60, 24, .amarillo), .texto("a 90°", 272, 94, 24, .amarillo)],
            descripcion: "Un punto P, una recta y la perpendicular que los une.",
            ideas: [.init(titulo: "Perpendicular: hace 90°.", detalle: "Es la mediatriz de los dos cortes"), .init(titulo: "Es el camino más corto a la recta.", detalle: "Lo que mide es la distancia")],
            errorComun: "Medir la distancia con una raya chueca."),
        sigue: "Sigue: rectas que nunca se tocan.")

    private static let dP = Lugar(150, 110), eP = Lugar(171, 110), eA = Lugar(51.8, 250), eB = Lugar(290.2, 250), eC = Lugar(171, 323.4)
    private static var calleAB: [Trazo] { [.seg(Lugar(20, 250), Lugar(322, 250)), .bola(eP), .letra("P", eP, 0, -22, .gis, 38), .bola(eA), .letra("A", eA, -14, 48, .gis, 34), .bola(eB), .letra("B", eB, 14, 48, .gis, 34)] }

    // MARK: Paralelas

    static let rectasQueNoSeTocan = Leccion(
        titulo: "Rectas que no se tocan",
        saludo: "¿Te acuerdas del acordeón abierto parejo?",
        promesa: "Vas a trazar dos rectas que nunca se juntan.",
        idea: "Paralelas: siempre a la misma distancia.",
        pasos: [
            Paso(frases: [
                Frase("Abierto parejo, sus lados *no forman ángulo*.", juntar(Trazo.acordeonParejo(x: 86, y: 230, lado: 170, separacion: 80)).fijos, ve: "El acordeón abierto parejo."),
                Frase("Aunque sigan y sigan, ~nunca se tocan~.", juntar(Trazo.sinFin(Lugar(14, 150), Lugar(328, 150), dosLados: true, .rosa), Trazo.sinFin(Lugar(14, 230), Lugar(328, 230), dosLados: true, .rosa, en: 0.4)), ve: "Los dos lados del acordeón se alargan y no se juntan."),
            ]),
            Paso(frases: [
                Frase("Son rectas *paralelas*.", [.seg(Lugar(24, 130), Lugar(318, 130), .amarillo, grosor: 6), .seg(Lugar(24, 240), Lugar(318, 240), .amarillo, grosor: 6, en: 0.4), .texto("paralelas", 171, 340, 54, .amarillo, en: 0.8)].fijos, ve: "Dos rectas paralelas."),
                Frase("Siempre están ~a la misma distancia~.", [70.0, 171, 272].enumerated().flatMap { i, x in [Trazo.seg(Lugar(x, 130), Lugar(x, 240), .rosa, grosor: 4, en: Double(i) * 0.3), .cuadrito(Lugar(x, 240), 16, .rosa, en: Double(i) * 0.3 + 0.3)] }, ve: "Tres rayas a 90 grados, todas del mismo largo, van de una recta a la otra."),
            ]),
            Paso(frases: [
                Frase("Quiero una paralela que pase por P. Mide *de A a B*…", juntar(recta12, [.seg(fA, fB, .amarillo, grosor: 8, en: 0.6)]).fijos, ve: "Una recta con los puntos A y B, y un punto P arriba. A B está en amarillo."),
                Frase("…y con esa abertura traza un arco ~desde P~.", [.arco(fP, 150, -26, 24, .rosa, grosor: 5)], ve: "Un arco desde P, con la abertura A B."),
            ]),
            Paso(frases: [
                Frase("Ahora mide *de A a P*…", juntar(recta12, [.arco(fP, 150, -26, 24, .tenue), .seg(fA, fP, .amarillo, grosor: 7, en: 0.5)]).fijos, ve: "A P en amarillo."),
                Frase("…y con esa abertura, un arco ~desde B~. Se cruzan en D.", [.arco(fB, fA.distancia(a: fP), 42, 86, .rosa, grosor: 5), .bola(fD, .rosa, r: 11, en: 0.6), .letra("D", fD, 26, -14, .rosa, 38, en: 0.7)], ve: "Un arco desde B cruza al otro en D."),
            ]),
            Paso(frases: [
                Frase("Une P con D: es *la paralela*.", juntar(recta12, [.bola(fD), .letra("D", fD, 26, -14, .gis, 34), .seg(Lugar(20, 150), Lugar(322, 150), .amarillo, grosor: 6, en: 0.5)]).fijos, ve: "La recta que pasa por P y D es paralela a la de A B."),
                Frase("De A a P y de B a D diste ~el mismo paso~: subiste igual.", [.seg(fA, fP, .rosa, grosor: 6), .seg(fB, fD, .rosa, grosor: 6, en: 0.4)], ve: "A P y B D, iguales y en rosa."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Estas se acercan poquitito. ¿También son paralelas?", [.seg(Lugar(24, 150), Lugar(318, 170)), .seg(Lugar(24, 270), Lugar(318, 250), en: 0.4)], ve: "Dos rectas que se acercan muy poquito."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Mide la distancia *en dos lugares*: 6 y 4.", [.seg(Lugar(24, 150), Lugar(318, 170)), .seg(Lugar(24, 270), Lugar(318, 250)), .seg(Lugar(50, 152), Lugar(50, 268), .amarillo, en: 0.4), .texto("6", 78, 224, 42, .amarillo, en: 0.6), .seg(Lugar(292, 168), Lugar(292, 252), .amarillo, en: 0.8), .texto("4", 264, 224, 42, .amarillo, en: 1)].fijos, ve: "De un lado hay 6 y del otro, 4."),
                Frase("Cambió: se van acercando. Algún día ~se tocan~.", [.texto("no son paralelas", 171, 352, 38, .rosa)], ve: "No son paralelas."),
            ]),
            Paso(frases: [
                Frase("¿Cuáles son *paralelas*? Toca esa pareja.", [.seg(Lugar(96, 50), Lugar(310, 80)), .seg(Lugar(96, 120), Lugar(310, 100)), .seg(Lugar(96, 180), Lugar(310, 170)), .seg(Lugar(96, 200), Lugar(310, 240)), .seg(Lugar(96, 340), Lugar(310, 290)), .seg(Lugar(96, 384), Lugar(310, 334))], ve: "Tres parejas de rectas. Las dos primeras se acercan de un lado. Las últimas están inclinadas, pero siempre igual de separadas."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(50, 86), (50, 190), (50, 362)], correcto: 2, marca: "sí",
                              bien: "¡Eso! Inclinadas, pero siempre igual de separadas.", casi: "Casi. Esas se acercan de un lado."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuáles son paralelas?", tipo: .angulos(Angulos(figuras: [.init(grados: 0, giro: 8, aspecto: .pareja), .init(grados: 12, aspecto: .pareja), .init(grados: 20, giro: -10, aspecto: .pareja)], toques: [0])),
                      guia: "Compara la distancia en las dos orillas.", casi: "Casi. Esas se acercan de un lado.", bien: "Siempre están igual de separadas."),
            Ejercicio(instruccion: "Traza la paralela a AB que pasa por P", tipo: .construir(.paralela(Lugar(85, 265), Lugar(225, 265), por: Lugar(155, 60), guias: ["Guarda la medida: jala de A a B.", "Misma abertura: toca P.", "Ahora guarda otra: jala de A a P.", "Misma abertura: toca B.", "Con la regla, une P con el cruce de la derecha."])),
                      guia: "Guarda la medida: jala de A a B.", casi: "Casi. Une P con el cruce que queda a su altura.", bien: "Siempre a la misma distancia de AB."),
            Ejercicio(instruccion: "Son paralelas. ¿Cuánto mide la otra?", tipo: .mira(Lamina([.seg(Lugar(20, 34), Lugar(314, 34)), .seg(Lugar(20, 122), Lugar(314, 122)), .seg(Lugar(90, 34), Lugar(90, 122), .amarillo), .cuadrito(Lugar(90, 122), 15), .texto("4 cm", 132, 86, 26, .amarillo), .seg(Lugar(230, 34), Lugar(230, 122), .rosa), .cuadrito(Lugar(230, 122), 15, .rosa), .texto("¿?", 260, 86, 28, .rosa)], ve: "Dos rectas paralelas y dos rayas a 90 grados entre ellas. Una mide 4 centímetros."), .escribir([Cuenta("Mide", 4, " cm")])),
                      guia: "Las dos rayas caen derecho.", casi: "Casi. En las paralelas, la distancia no cambia.", bien: "4 cm aquí y en cualquier lugar."),
            Ejercicio(instruccion: "Traza la paralela: la recta va inclinada", tipo: .construir(.paralela(Lugar(45, 270), Lugar(145, 237), por: Lugar(125, 70), guias: ["Son los mismos pasos: de A a B.", "Toca P.", "De A a P.", "Toca B.", "Falta la regla."])),
                      guia: "Son los mismos pasos: de A a B.", casi: "Casi. Une P con el cruce que va igual que AB.", bien: "Inclinadas, pero nunca se tocan."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Entre mis rectas hay 6 cm aquí y 5 allá. Son paralelas.", dibujo: nil, error: "La distancia cambió", otras: ["Midió en dos lugares", "Midió en centímetros"],
                arregla: "Traza una paralela a AB por P", .construir(.paralela(Lugar(75, 250), Lugar(205, 250), por: Lugar(125, 70), guias: ["Guarda la medida: jala de A a B.", "Misma abertura: toca P.", "Guarda otra: jala de A a P.", "Misma abertura: toca B.", "Con la regla, une P con el cruce de la derecha."])), guia: "Que siempre queden igual de separadas.")),
                      guia: "En las paralelas, ¿qué no debe cambiar?", casi: "Casi. Eso está bien hecho. Mira los dos números.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.seg(Lugar(20, 36), Lugar(216, 36), .amarillo), .seg(Lugar(20, 104), Lugar(216, 104), .amarillo), .seg(Lugar(60, 36), Lugar(60, 104), .rosa, grosor: 4), .seg(Lugar(118, 36), Lugar(118, 104), .rosa, grosor: 4), .seg(Lugar(176, 36), Lugar(176, 104), .rosa, grosor: 4), .cuadrito(Lugar(60, 104), 12, .rosa), .cuadrito(Lugar(118, 104), 12, .rosa), .cuadrito(Lugar(176, 104), 12, .rosa), .texto("paralelas", 274, 60, 26, .amarillo), .texto("misma distancia", 274, 94, 17, .rosa)],
            descripcion: "Dos rectas paralelas con tres distancias iguales entre ellas.",
            ideas: [.init(titulo: "Paralelas: nunca se tocan.", detalle: "Siempre están igual de separadas"), .init(titulo: "Para trazarla: mismo paso desde A y desde B.", detalle: "Copia AB desde P, y AP desde B")],
            errorComun: "Decir que son paralelas solo porque no se tocan aquí."),
        sigue: "Sigue: el examen. ¡Ya sabes todo lo que viene!")

    private static let fA = Lugar(80, 290), fB = Lugar(230, 290), fP = Lugar(120, 150), fD = Lugar(270, 150)
    private static var recta12: [Trazo] { [.seg(Lugar(20, 290), Lugar(322, 290)), .bola(fA), .letra("A", fA, 0, 44, .gis, 34), .bola(fB), .letra("B", fB, 0, 44, .gis, 34), .bola(fP), .letra("P", fP, -6, -20, .gis, 34)] }
}
