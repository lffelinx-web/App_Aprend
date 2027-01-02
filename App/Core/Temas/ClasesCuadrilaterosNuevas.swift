import Foundation

// Triángulos y cuadriláteros: las diagonales y los cuatro ángulos.
extension Leccion {
    // MARK: Diagonales

    static let lasDiagonales = Leccion(
        titulo: "Las diagonales",
        saludo: "¿Cómo sabes si una puerta quedó chueca? Con dos rayas.",
        promesa: "Vas a reconocer una figura por las rayas que la cruzan.",
        idea: "Iguales: rectángulo. A 90°: rombo.",
        pasos: [
            Paso(frases: [
                Frase("Una *diagonal* une dos vértices que no son vecinos.", juntar(Trazo.figura(qA), Trazo.nombres(qA), [.seg(qA[0], qA[2], .amarillo, grosor: 7, en: 0.8)]).fijos, ve: "Una figura A B C D con una raya de A a C, por adentro."),
                Frase("De A a B no: eso es un lado. Solo hay dos: ~AC y BD~.", [.seg(qA[1], qA[3], .rosa, grosor: 7), .texto("AC", 130, 394, 38, .amarillo, en: 0.4), .texto("BD", 212, 394, 38, .rosa, en: 0.5)], ve: "La otra diagonal va de B a D."),
            ]),
            Paso(frases: [
                Frase("Gira un paralelogramo media vuelta: *cae en su lugar*.", juntar(Trazo.figura(pA, grosor: 6), Trazo.nombres(pA), Trazo.diagonales(pA, .tenue, .tenue, grosor: 5, en: 0.6), [.bola(pO, .amarillo, r: 9, en: 1)], Trazo.giro(x: pO.x, y: pO.y, r: 44, de: 200, a: 20, en: 1.2)).fijos, ve: "Un paralelogramo con sus dos diagonales. Una flecha da media vuelta sobre el cruce."),
                Frase("A cae en C, y B en D. ~El cruce es la mitad~ de las dos.", juntar(Trazo.rayitas(pA[0], pO, 1, .rosa), Trazo.rayitas(pO, pA[2], 1, .rosa, en: 0.2), Trazo.rayitas(pA[1], pO, 2, .rosa, en: 0.5), Trazo.rayitas(pO, pA[3], 2, .rosa, en: 0.7)), ve: "Los dos pedazos de cada diagonal llevan las mismas rayitas."),
            ]),
            Paso(frases: [
                Frase("En el rectángulo, además, *las dos miden lo mismo*.", juntar(Trazo.figura(rA), Trazo.rectos(rA, 18, .gis, en: 0.5), Trazo.diagonales(rA, .amarillo, .amarillo, en: 0.9)).fijos, ve: "Un rectángulo con sus dos diagonales, del mismo tamaño."),
                Frase("Si lo ladeas, ~una crece y la otra se encoge~.", juntar(Trazo.figura(rB), Trazo.diagonales(rB, .rosa, .rosa, en: 0.6), [.texto("corta", 88, 252, 28, .rosa, en: 1), .texto("larga", 302, 244, 28, .rosa, en: 1.2)]), ve: "El rectángulo ladeado: una diagonal es más larga que la otra."),
            ]),
            Paso(frases: [
                Frase("Así se revisa una puerta: *mide sus dos diagonales*.", juntar(Trazo.figura(puerta, grosor: 7), Trazo.diagonales(puerta, .amarillo, .amarillo, grosor: 5, en: 0.6), [.texto("230 cm", 92, 330, 30, .amarillo, en: 1), .texto("230 cm", 92, 368, 30, .amarillo, en: 1.2)]).fijos, ve: "Una puerta con sus dos diagonales: 230 y 230 centímetros."),
                Frase("¿Iguales? Está derecha. ~¿Distintas? Se ladeó~.", juntar(Trazo.figura(chueca, grosor: 7), Trazo.diagonales(chueca, .rosa, .rosa, grosor: 5, en: 0.6), [.texto("236 cm", 246, 330, 30, .rosa, en: 1), .texto("224 cm", 246, 368, 30, .rosa, en: 1.2)]), ve: "Una puerta ladeada. Sus diagonales miden 236 y 224 centímetros."),
            ]),
            Paso(frases: [
                Frase("En el rombo, las diagonales *se cruzan a 90°*.", juntar(Trazo.figura(oA), Trazo.nombres(oA), Trazo.iguales(oA, 1, 1, en: 0.6), Trazo.diagonales(oA, .amarillo, .gis, en: 0.9), [.cuadrito(Lugar(171, 210), 24, en: 1.5)]).fijos, ve: "Un rombo A B C D. Sus diagonales se cruzan y hacen un ángulo recto."),
                Frase("A está igual de lejos de B que de D. *Y C también*.", [.seg(oA[0], oA[1], .rosa, grosor: 8), .seg(oA[0], oA[3], .rosa, grosor: 8, en: 0.2), .seg(oA[2], oA[1], .rosa, grosor: 8, en: 0.6), .seg(oA[2], oA[3], .rosa, grosor: 8, en: 0.8)], ve: "Los lados que salen de A, y los que salen de C, miden lo mismo."),
                Frase("Entonces AC es ~la mediatriz de BD~: la cruza a 90°.", [.seg(oA[0], oA[2], .amarillo, grosor: 8), .cuadrito(Lugar(171, 210), 24, .rosa, en: 0.4), .texto("mediatriz", 171, 396, 34, .rosa, en: 0.6)], ve: "La diagonal A C es la mediatriz de B D."),
            ]),
            Paso(frases: [
                Frase("El cuadrado tiene *las dos cosas*: iguales y a 90°.", juntar(Trazo.figura(cA), Trazo.diagonales(cA, .amarillo, .amarillo, en: 0.6), [.cuadrito(Lugar.centro(cA), giro: 45, 18, .gis, en: 1.2), .texto("cuadrado", 254, 124, 32, .amarillo, en: 1.2)]).fijos, ve: "Un cuadrado con sus diagonales iguales, que se cruzan a 90 grados."),
                Frase("El romboide, ninguna: ~solo se parten a la mitad~.", juntar(Trazo.figura(dA), Trazo.diagonales(dA, .rosa, .rosa, en: 0.6), [.texto("romboide", 171, 384, 32, .rosa, en: 1.2)]), ve: "Un romboide. Una diagonal es más larga y no se cruzan a 90 grados."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y el papalote? Sus palitos también van a 90°.", juntar(Trazo.figura(kA, .rosa, grosor: 6), Trazo.diagonales(kA, .gis, .gis, en: 0.6), [.cuadrito(kO, giro: 0, 22, en: 1.1), .linea("M171 336Q150 352 171 368Q192 384 171 400", .rosa, en: 1.2)]), ve: "Un papalote. Sus dos palitos se cruzan a 90 grados."),
            ], cara: .piensa, pose: .barbilla, boton: "¡Buen ojo!", estelaSonrie: true),
            Paso(frases: [
                Frase("Sí, pero *solo un palito* queda partido a la mitad.", juntar(Trazo.figura(kA), Trazo.diagonales(kA, .rosa, .amarillo, en: 0.5), [.cuadrito(kO, giro: 0, 22, .gis, en: 1)], Trazo.rayitas(kA[1], kO, 1, en: 1.1), Trazo.rayitas(kO, kA[3], 1, en: 1.2), [.texto("corto", 268, 88, 28, .rosa, en: 1.4), .texto("largo", 268, 256, 28, .rosa, en: 1.5)]).fijos, ve: "El palito acostado queda a la mitad. El parado queda con un pedazo corto y uno largo."),
                Frase("En el rombo, *los dos* se parten. ~El papalote no es rombo~.", juntar(Trazo.rayitas(kA[0], kA[1], 2), Trazo.rayitas(kA[0], kA[3], 2, en: 0.1), Trazo.rayitas(kA[1], kA[2], 3, en: 0.3), Trazo.rayitas(kA[3], kA[2], 3, en: 0.4), [.texto("sus 4 lados no son iguales", 171, 388, 27, .rosa, en: 0.6)]), ve: "Dos lados del papalote son cortos y dos son largos."),
            ]),
            Paso(frases: [
                Frase("¿En cuál miden lo mismo *las dos diagonales*? Tócalo.", juntar(Trazo.figura(uA), Trazo.diagonales(uA, .tenue, .tenue, grosor: 4, en: 0.8), Trazo.figura(uB, en: 0.3), Trazo.rectos(uB, 16, .amarillo, en: 1), Trazo.diagonales(uB, .tenue, .tenue, grosor: 4, en: 1), Trazo.figura(uC, en: 0.6), Trazo.diagonales(uC, .tenue, .tenue, grosor: 4, en: 1.2)), ve: "Tres figuras con sus diagonales: un rombo, un rectángulo y un romboide."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [uA, uB, uC].map { let c = Lugar.centro($0); return (c.x, c.y) }, correcto: 1, marca: "sí", bien: "¡Eso! Es rectángulo: sus diagonales son iguales.", casi: "Casi. En esa, una es más larga que la otra."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "AB es diagonal de un rombo. Traza la otra", tipo: .construir(.mediatriz(Lugar(105, 150), Lugar(245, 150), guias: ["Desde A, jala hasta pasar la mitad.", "Misma abertura: toca B.", "Con la regla, une los dos cruces."])),
                      guia: "La cruza a la mitad y a 90°. ¿Qué recta es?", casi: "Casi. Es la mediatriz: une los dos cruces.", bien: "La mediatriz. ¡Los cruces son los otros dos vértices!"),
            Ejercicio(instruccion: "Rectángulo ABCD. AC mide 12 cm: ¿BD y AO?", tipo: .mira(Lamina(juntar(Trazo.figura(lR), Trazo.nombres(lR, .gis, 24, lejos: 18), Trazo.diagonales(lR, .amarillo, .gis, grosor: 5), [.bola(Lugar.centro(lR), .rosa, r: 7), .letra("O", Lugar.centro(lR), 0, -14, .rosa, 24)]), ve: "Un rectángulo A B C D. Sus diagonales se cruzan en O."), .escribir([Cuenta("BD mide", 12, " cm"), Cuenta("AO mide", 6, " cm")])),
                      guia: "En el rectángulo, las dos miden lo mismo.", casi: "Casi. O parte cada diagonal a la mitad.", bien: "Iguales, y partidas en 6 y 6."),
            Ejercicio(instruccion: "Una puerta: sus diagonales dan 210 y 214 cm", tipo: .elegir(["Está derecha", "Es un rombo", "Se ladeó"], correcta: 2),
                      guia: "En un rectángulo, ¿cómo son las diagonales?", casi: "Casi. Si fuera rectángulo, medirían lo mismo.", bien: "No miden igual: la puerta se ladeó."),
            Ejercicio(instruccion: "Diagonales iguales, pero no a 90°. ¿Qué es?", tipo: .elegir(["Rectángulo", "Rombo", "Cuadrado"], correcta: 0),
                      guia: "¿Cuál las tiene iguales y nada más?", casi: "Casi. En ese sí se cruzan a 90°.", bien: "Iguales, sin cruzarse a 90°: rectángulo."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Rombo de diagonales 10 y 6: del centro a cada punta hay 5.", dibujo: nil, error: "La de 6 se parte en 3 y 3", otras: ["Las dos deben medir 10", "No se cruzan a la mitad"],
                arregla: "¿A cuánto queda el cruce de cada punta?", .escribir([Cuenta("En la de 10:", 5, " cm"), Cuenta("En la de 6:", 3, " cm")]), guia: "Cada diagonal se parte a su propia mitad.")),
                      guia: "Parte cada diagonal a la mitad.", casi: "Casi. En el rombo pueden ser distintas.", bien: "¡Listo! 5 y 5 en una; 3 y 3 en la otra."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aR), Trazo.diagonales(aR, .amarillo, .amarillo, grosor: 4), Trazo.figura(aS), Trazo.diagonales(aS, .rosa, .rosa, grosor: 4), [.cuadrito(Lugar.centro(aS), 11, .gis)], Trazo.figura(aT), Trazo.diagonales(aT, .gis, .gis, grosor: 4), [.texto("iguales", 60, 126, 20, .amarillo), .texto("a 90°", 170, 126, 20, .rosa), .texto("a la mitad", 278, 126, 20)]),
            descripcion: "Las diagonales del rectángulo son iguales, las del rombo se cruzan a 90 grados y las del romboide solo se parten a la mitad.",
            ideas: [.init(titulo: "En todo paralelogramo se parten a la mitad.", detalle: "Rectángulo: iguales. Rombo: a 90°"), .init(titulo: "El cuadrado tiene las dos cosas.", detalle: "Diagonales iguales, que cruzan a 90°")],
            errorComun: "Creer que a 90° siempre es rombo. ¡El papalote no!"),
        sigue: "Sigue: ¿cuánto juntan sus cuatro ángulos?")

    private static let qA = [Lugar(56, 300), Lugar(290, 330), Lugar(244, 110), Lugar(110, 70)], pA = Lugar.paralelogramo(Lugar(44, 310), 190, 210, 70), pO = Lugar.centro(pA)
    private static let rA = [Lugar(86, 184), Lugar(256, 184), Lugar(256, 50), Lugar(86, 50)], rB = Lugar.paralelogramo(Lugar(60, 380), 170, 134, 58)
    private static let puerta = [Lugar(40, 290), Lugar(144, 290), Lugar(144, 70), Lugar(40, 70)], chueca = Lugar.paralelogramo(Lugar(184, 290), 104, 220, 80)
    private static let oA = [Lugar(50, 210), Lugar(171, 330), Lugar(292, 210), Lugar(171, 90)].map { Lugar(171 + ($0.x - 171) * 1, 210 + ($0.y - 210) * 0.78) }
    private static let cA = [Lugar(40, 190), Lugar(170, 190), Lugar(170, 60), Lugar(40, 60)], dA = Lugar.paralelogramo(Lugar(50, 344), 180, 116, 60)
    private static let kA = [Lugar(171, 60), Lugar(91, 140), Lugar(171, 336), Lugar(251, 140)], kO = Lugar(171, 140)
    private static let uA = [Lugar(20, 120), Lugar(95, 180), Lugar(170, 120), Lugar(95, 60)], uB = Lugar.girada([Lugar(196, 270), Lugar(316, 270), Lugar(316, 196), Lugar(196, 196)], 15), uC = Lugar.paralelogramo(Lugar(24, 376), 130, 84, 55)
    private static let lR = [Lugar(92, 122), Lugar(242, 122), Lugar(242, 30), Lugar(92, 30)], aR = [Lugar(14, 98), Lugar(106, 98), Lugar(106, 30), Lugar(14, 30)], aS = [Lugar(124, 64), Lugar(170, 104), Lugar(216, 64), Lugar(170, 24)], aT = Lugar.paralelogramo(Lugar(228, 98), 66, 66, 60).map { Lugar($0.x, $0.y) }

    // MARK: Los cuatro juntan 360°

    static let losCuatroJuntan = Leccion(
        titulo: "Los cuatro juntan 360°",
        saludo: "Lo que ya sabes de triángulos hoy te va a servir doble.",
        promesa: "Vas a sacar el ángulo que falta en cualquier cuadrilátero.",
        idea: "Dos triángulos: 180° y 180° son 360°.",
        pasos: [
            Paso(frases: [
                Frase("Un triángulo junta 180°. ¿Y uno de *cuatro lados*?", juntar(Trazo.figura(fA, grosor: 6), [.texto("¿?", 171, 224, 64, .amarillo, en: 0.9)]), ve: "Una figura de cuatro lados con un signo de interrogación."),
                Frase("Traza una diagonal: ~quedan dos triángulos~.", [.seg(fA[0], fA[2], .rosa, grosor: 7)], ve: "Una diagonal parte la figura en dos triángulos."),
            ]),
            Paso(frases: [
                Frase("Este triángulo junta *180°*…", juntar(Trazo.figura([fA[0], fA[1], fA[2]], .amarillo, grosor: 6), Trazo.esquinas([fA[0], fA[1], fA[2]], 36, [.amarillo, .amarillo, .amarillo], en: 0.7), [.texto("180°", 206, 262, 38, .amarillo, en: 1.4)]).fijos, ve: "El triángulo de abajo, con sus tres ángulos en amarillo: 180 grados."),
                Frase("…y este ~otros 180°~.", juntar(Trazo.figura([fA[0], fA[2], fA[3]], .rosa, grosor: 6), Trazo.esquinas([fA[0], fA[2], fA[3]], 36, [.rosa, .rosa, .rosa], en: 0.7), [.texto("180°", 140, 160, 38, .rosa, en: 1.4)]).fijos, ve: "El triángulo de arriba, con sus tres ángulos en rosa: 180 grados."),
                Frase("Juntos forman las 4 esquinas: *180 + 180 = 360*.", [.texto("180 + 180 = 360", 171, 394, 40, .amarillo)], ve: "180 más 180 es igual a 360."),
            ]),
            Paso(frases: [
                Frase("Compruébalo. En un rectángulo son *cuatro de 90°*.", juntar(Trazo.figura(rR), Trazo.rectos(rR, 20, en: 0.6), [.texto("90 × 4 = 360", 171, 206, 38, .amarillo, en: 1.2)]).fijos, ve: "Un rectángulo con sus cuatro ángulos rectos. 90 por 4 es igual a 360."),
                Frase("Y recortadas, las 4 puntas ~dan la vuelta completa~.", juntas(fA, en: Lugar(171, 312), 82), ve: "Cuatro puntas recortadas y puestas juntas. Llenan toda la vuelta: 360 grados."),
            ]),
            Paso(frases: [
                Frase("¿Falta uno? Primero *suma los tres que sabes*: 285.", juntar(Trazo.figura(gA, grosor: 6), [.mideEsquina("80°", gA, 0, 46, .amarillo, 28, en: 0.7), .mideEsquina("95°", gA, 1, 46, .amarillo, 28, en: 0.8), .mideEsquina("110°", gA, 3, 42, .amarillo, 28, en: 0.9), .mideEsquina("¿?", gA, 2, 48, .rosa, 32, en: 1), .texto("80 + 95 + 110 = 285", 171, 340, 34, .amarillo, en: 1.3)]).fijos, ve: "Una figura con ángulos de 80, 95 y 110 grados. Falta uno. La suma es 285."),
                Frase("A 360 quítale eso: ~faltan 75°~.", [.texto("360 - 285 = 75", 171, 390, 40, .rosa)], ve: "360 menos 285 es igual a 75."),
            ]),
            Paso(frases: [
                Frase("En un paralelogramo, *los ángulos opuestos son iguales*.", juntar(Trazo.figura(pB), Trazo.nombres(pB), [.esquina(pB, 0, 44, .amarillo, en: 0.7), .esquina(pB, 2, 44, .amarillo, en: 0.9), .esquina(pB, 1, 36, .rosa, en: 1.2), .esquina(pB, 3, 36, .rosa, en: 1.4)]).fijos, ve: "Un paralelogramo. A y C están en amarillo; B y D, en rosa."),
                Frase("Con media vuelta, A cae en C y B en D: *la misma abertura*.", juntar([.bola(Lugar.centro(pB), .gis, r: 8)], Trazo.giro(x: Lugar.centro(pB).x, y: Lugar.centro(pB).y, r: 40, de: 200, a: 20, .gis, en: 0.2)), ve: "Una flecha da media vuelta alrededor del centro."),
                Frase("A y B son la mitad de los cuatro: ~juntan 180°~.", [.texto("A + B = 180", 171, 380, 42, .rosa)], ve: "A más B es igual a 180."),
            ]),
            Paso(frases: [
                Frase("Entonces *con uno basta*. A mide 70, y C también.", juntar(Trazo.figura(pB), Trazo.nombres(pB), [.mideEsquina("70°", pB, 0, 44, .amarillo, 32, en: 0.7), .mideEsquina("70°", pB, 2, 44, .amarillo, 32, en: 1)]).fijos, ve: "El paralelogramo con dos ángulos opuestos de 70 grados."),
                Frase("B: 180 menos 70 son ~110. Y D, también 110~.", [.mideEsquina("110°", pB, 1, 40, .rosa, 32), .mideEsquina("110°", pB, 3, 40, .rosa, 32, en: 0.3), .texto("180 - 70 = 110", 171, 380, 42, .rosa, en: 0.6)], ve: "Los otros dos miden 110 grados: 180 menos 70 es igual a 110."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Con dos diagonales salen 4 triángulos. ¡Serían 720°!", juntar(Trazo.figura(fA, .rosa, grosor: 6), Trazo.diagonales(fA, .gis, .gis, grosor: 5, en: 0.7), [.texto("180 × 4 = 720", 171, 394, 38, .rosa, en: 1.2)]), ve: "La figura con sus dos diagonales: cuatro triángulos. 180 por 4 es igual a 720."),
            ], cara: .piensa, pose: .barbilla, boton: "Mira el centro"),
            Paso(frases: [
                Frase("Ahí también contaste *los ángulos del centro*.", juntar(Trazo.figura(fA, grosor: 6), Trazo.diagonales(fA, .gis, .gis, grosor: 5, en: 0.4), centro(fO, fA, 34, 0.8)).fijos, ve: "Los cuatro ángulos de en medio, donde se cruzan las diagonales, pintados."),
                Frase("No son esquinas de la figura, y dan una vuelta: 360.", [.texto("720 - 360 = 360", 171, 394, 38, .rosa)], ve: "720 menos 360 es igual a 360."),
            ]),
            Paso(frases: [
                Frase("Tres miden 90°, 90° y 100°. ¿Y *el otro*? Tócalo.", juntar([.texto("90 + 90 + 100 = 280", 171, 74, 34, .amarillo)], Trazo.opciones(["80°", "100°", "260°"])), ve: "90 más 90 más 100 son 280. Las opciones son 80, 100 y 260 grados."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(90, 154), (90, 244), (90, 334)], correcto: 0, marca: "sí", bien: "¡Eso! 360 menos 280 son 80.", casi: "Casi. Los cuatro deben juntar 360."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánto mide el que falta?", tipo: .mira(Lamina(juntar(Trazo.figura(lA), [.mideEsquina("70°", lA, 0, 34, .gis, 21), .mideEsquina("80°", lA, 1, 34, .gis, 21), .mideEsquina("120°", lA, 3, 30, .gis, 21), .mideEsquina("¿?", lA, 2, 34, .rosa, 26)]), ve: "Una figura de cuatro lados con ángulos de 70, 80 y 120 grados. Falta uno."), .escribir([Cuenta("70 + 80 + 120 =", 270), Cuenta("360 − 270 =", 90)])),
                      guia: "Primero suma los tres que ya sabes.", casi: "Casi. Suma los tres y réstalos de 360.", bien: "Mide 90°: es un ángulo recto."),
            Ejercicio(instruccion: "¿Cuáles pueden ser de un cuadrilátero?", tipo: .elegir(["90°, 90°, 90°, 100°", "60°, 60°, 60°, 60°", "100°, 80°, 100°, 80°"], correcta: 2),
                      guia: "Los cuatro juntos deben hacer 360°.", casi: "Casi. Súmalos: no llegan a 360, o se pasan.", bien: "100 + 80 + 100 + 80 = 360."),
            Ejercicio(instruccion: "Romboide con un ángulo de 65°. ¿Y los otros?", tipo: .mira(Lamina(juntar(Trazo.figura(lB), Trazo.nombres(lB, .gis, 24, lejos: 18), [.mideEsquina("65°", lB, 0, 34, .amarillo, 22), .esquina(lB, 1, 22, .rosa), .esquina(lB, 2, 24, .amarillo)]), ve: "Un romboide A B C D. El ángulo A mide 65 grados."), .escribir([Cuenta("C, su opuesto:", 65, "°"), Cuenta("B, su vecino:", 115, "°")])),
                      guia: "Los opuestos son iguales; los vecinos juntan 180°.", casi: "Casi. Para el vecino, resta 65 de 180.", bien: "65, 115, 65 y 115: juntan 360°."),
            Ejercicio(instruccion: "Resuelve 𝒙 + 100 + 85 + 75 = 360", tipo: .escribir([Cuenta("𝒙 =", 100)]),
                      guia: "Junta primero los números.", casi: "Casi. 100, 85 y 75 son 260.", bien: "100 + 100 + 85 + 75 = 360. ¡Sí da!"),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Mi trapecio tiene ángulos de 110°, 110°, 70° y 80°.", dibujo: nil, error: "Juntan 370°, no 360°", otras: ["Tiene dos ángulos iguales", "Le falta un ángulo recto"],
                arregla: "Los tres primeros están bien. ¿Y el otro?", .escribir([Cuenta("Mide", 70, "°")]), guia: "110 + 110 + 70 son 290. ¿Cuánto falta para 360?")),
                      guia: "Suma los cuatro y mira qué pasa.", casi: "Casi. Eso sí puede pasar. Súmalos.", bien: "¡Listo! 110 + 110 + 70 + 70 = 360."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aA), [.seg(aA[0], aA[2], .tenue), .texto("180°", 98, 90, 21, .amarillo), .texto("180°", 62, 48, 21, .rosa), .texto("180 + 180 = 360", 246, 52, 23, .amarillo), .texto("360 - 285 = 75", 246, 96, 23, .rosa)]),
            descripcion: "Una figura de cuatro lados partida en dos triángulos de 180 grados. Juntos son 360.",
            ideas: [.init(titulo: "Los cuatro ángulos juntan 360°.", detalle: "Suma los que sabes y réstalos de 360°"), .init(titulo: "En un paralelogramo basta con uno.", detalle: "Opuestos iguales; vecinos juntan 180°")],
            errorComun: "Restar de 180°, como en los triángulos."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    private static let fA = [Lugar(40, 300), Lugar(300, 330), Lugar(270, 110), Lugar(90, 70)], fO = Lugar.cruce(fA[0], fA[2], fA[1], fA[3]), rR = [Lugar(76, 156), Lugar(266, 156), Lugar(266, 40), Lugar(76, 40)]
    /// Con ángulos de 80, 95, 75 y 110 grados.
    private static let gA: [Lugar] = {
        let a = Lugar(52, 280), b = Lugar(270, 280), d = a.a(180, 80)
        return [a, b, Lugar.cruce(b, b.a(50, 85), d, d.a(50, 10)), d]
    }()
    private static let pB = Lugar.paralelogramo(Lugar(46, 300), 180, 200, 70)
    /// Con ángulos de 70, 80, 90 y 120 grados.
    private static let lA: [Lugar] = {
        let a = Lugar(70, 134), b = Lugar(270, 134), d = a.a(86, 70)
        return [a, b, Lugar.cruce(b, b.a(50, 100), d, d.a(50, 10)), d]
    }()
    private static let lB = Lugar.paralelogramo(Lugar(78, 120), 150, 96, 65), aA = [Lugar(14, 118), Lugar(150, 124), Lugar(134, 28), Lugar(40, 16)]
    /// Las cuatro puntas recortadas, una junto a otra.
    private static func juntas(_ p: [Lugar], en o: Lugar, _ r: Double) -> [Trazo] {
        var g = 0.0, dibujo: [Trazo] = []
        for i in 0..<4 {
            let abre = Trazo.apertura(p[i], p[(i + 1) % 4], p[(i + 3) % 4]).abre
            dibujo += [.abre(o, r, abre, giro: g, i.isMultiple(of: 2) ? .rosa : .amarillo, en: Double(i) * 0.3), .seg(o, o.a(r, g), .gis, en: Double(i) * 0.3 + 0.1, dura: 0.2)]
            g += abre
        }
        return dibujo
    }
    /// Los cuatro ángulos de en medio.
    private static func centro(_ o: Lugar, _ p: [Lugar], _ r: Double, _ inicio: Double) -> [Trazo] { (0..<4).map { i in .entre(o, p[i], p[(i + 1) % 4], r, i.isMultiple(of: 2) ? .amarillo : .rosa, en: inicio + Double(i) * 0.2) } }
}
