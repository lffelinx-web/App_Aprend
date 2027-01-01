import Foundation

// Ángulos y trazos: sacar un ángulo a partir de otro.
extension Leccion {
    // MARK: Los que se completan

    static let losQueSeCompletan = Leccion(
        titulo: "Los que se completan",
        saludo: "Hoy vas a sacar un ángulo sin medirlo.",
        promesa: "Con un solo pedazo vas a saber cuánto mide el otro.",
        idea: "Juntos hacen 90° o 180°: resta lo que ya sabes.",
        pasos: [
            Paso(frases: [
                Frase("Una esquina mide *90°*. La partimos en dos.", juntar(Trazo.angulo(vE, 210, 90), [.cuadrito(vE, 22, .gis, en: 0.6), .seg(vE, vE.a(210, 60), .amarillo, en: 0.9)]).fijos, ve: "Un ángulo recto partido en dos por una raya."),
                Frase("Un pedazo mide ~60°~. ¿Y el otro?", [.abre(vE, 62, 60, .rosa), .grados("60°", vE, 108, 28, .rosa, 38, en: 0.3), .grados("¿?", vE, 142, 75, .amarillo, 36, en: 0.7)], ve: "El pedazo de abajo mide 60 grados. Del otro no se sabe."),
            ]),
            Paso(frases: [
                Frase("Entre los dos juntan 90. Quita los 60: *quedan 30*.", juntar([.texto("90 − 60 = 30", 171, 70, 50, .amarillo)], Trazo.angulo(vE, 210, 90, en: 0.4), [.seg(vE, vE.a(210, 60), en: 0.8), .grados("60°", vE, 108, 28, .rosa, 38, en: 1), .grados("30°", vE, 158, 76, .amarillo, 34, en: 1.3)]), ve: "90 menos 60 son 30. El otro pedazo mide 30 grados."),
            ]),
            Paso(frases: [
                Frase("Si dos ángulos juntan 90°, son *complementarios*.", [.texto("30° + 60° = 90°", 171, 130, 44), .texto("complementarios", 171, 220, 40, .amarillo, en: 0.5)], ve: "30 más 60 son 90. Complementarios."),
                Frase("30° es ~el complemento~ de 60°.", [.texto("60° → 30°", 171, 320, 48, .rosa)], ve: "Del 60 sale el 30."),
            ]),
            Paso(frases: [
                Frase("Ahora partimos una línea: juntos hacen *180°*.", [.seg(Lugar(26, 230), Lugar(316, 230)), .seg(vL, vL.a(160, 120), .amarillo, en: 0.5), .bola(vL, en: 0.8), .texto("180°", 171, 290, 40, .amarillo, en: 1)].fijos, ve: "Una línea derecha con una raya que la parte en dos ángulos."),
                Frase("Si uno mide ~120°~, al otro le tocan 60°.", [.abre(vL, 52, 120, .rosa), .grados("120°", vL, 98, 50, .rosa, 36, en: 0.3), .grados("60°", vL, 92, 151, .amarillo, 36, en: 0.7), .texto("180 − 120 = 60", 171, 364, 42, .amarillo, en: 1)], ve: "180 menos 120 son 60."),
            ]),
            Paso(frases: [
                Frase("Si dos ángulos juntan 180°, son *suplementarios*.", [.texto("120° + 60° = 180°", 171, 130, 40), .texto("suplementarios", 171, 220, 42, .amarillo, en: 0.5)], ve: "120 más 60 son 180. Suplementarios."),
                Frase("60° es ~el suplemento~ de 120°.", [.texto("120° → 60°", 171, 320, 48, .rosa)], ve: "Del 120 sale el 60."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Suenan casi igual. ¿Cómo no los confundo?", [.texto("complementarios", 171, 160, 38), .texto("suplementarios", 171, 270, 38, .rosa, en: 0.5)], ve: "Complementarios y suplementarios."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("*C* de cuadrito: complementarios, 90°.", juntar([.texto("C", 70, 156, 100, .amarillo)], Trazo.angulo(Lugar(170, 160), 110, 90, en: 0.3), [.cuadrito(Lugar(170, 160), 40, en: 0.9), .texto("90°", 266, 110, 40, .amarillo, en: 1)]), ve: "La letra C y una esquina con su cuadrito."),
                Frase("~S~ de sigue derecho: suplementarios, 180°.", [.texto("S", 70, 334, 100, .rosa), .seg(Lugar(136, 320), Lugar(312, 320), .rosa, grosor: 6, en: 0.3), .bola(Lugar(224, 320), en: 0.6), .texto("180°", 224, 290, 40, .rosa, en: 0.7)], ve: "La letra S y una línea derecha."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es el *complemento* de 70°? Tócalo.", [.texto("70° + ▢ = 90°", 171, 70, 40, .amarillo), .texto("20°", 206, 170, 50), .texto("30°", 206, 260, 50), .texto("110°", 206, 350, 50)], ve: "70 más cuánto es 90. Las opciones son 20, 30 y 110."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(110, 154), (110, 244), (110, 334)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 90 − 70 = 20.", casi: "Casi. C de cuadrito: juntos hacen 90°."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Los dos hacen una esquina. ¿Y el otro?", tipo: .mira(.partida(35, de: 90), .escribir([Cuenta("El otro mide", 55, "°")])),
                      guia: "La esquina completa mide 90°.", casi: "Casi. Al 90 quítale lo que ya sabes.", bien: "90 − 35 = 55."),
            Ejercicio(instruccion: "Los dos hacen una línea. ¿Y el otro?", tipo: .mira(.partida(110, de: 180), .escribir([Cuenta("El otro mide", 70, "°")])),
                      guia: "La línea completa mide 180°.", casi: "Casi. Al 180 quítale lo que ya sabes.", bien: "180 − 110 = 70."),
            Ejercicio(instruccion: "55° y 35° son…", tipo: .elegir(["Complementarios", "Suplementarios", "Ninguno de los dos"], correcta: 0),
                      guia: "Súmalos y mira cuánto juntan.", casi: "Casi. Suma 55 + 35.", bien: "55 + 35 = 90: C de cuadrito."),
            Ejercicio(instruccion: "Escribe el complemento y el suplemento de 40°", tipo: .escribir([Cuenta("Complemento =", 50, "°"), Cuenta("Suplemento =", 140, "°")]),
                      guia: "C de cuadrito, S de sigue derecho.", casi: "Casi. ¿Tienen que juntar 90 o 180?", bien: "90 − 40 = 50 y 180 − 40 = 140."),
            Ejercicio(instruccion: "¿Cuánto mide el otro?", tipo: .mira(.partida(47, de: 180), .escribir([Cuenta("Mide", 133, "°")])),
                      guia: "Primero mira: ¿es esquina o es línea?", casi: "Casi. Es una línea: juntos hacen 180°.", bien: "¡Listo! 180 − 47 = 133."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.angulo(Lugar(36, 98), 86, 90), [.cuadrito(Lugar(36, 98), 16, .gis), .seg(Lugar(36, 98), Lugar(36, 98).a(86, 60), .amarillo), .grados("60°", Lugar(36, 98), 54, 30, .rosa, 20), .grados("30°", Lugar(36, 98), 68, 75, .amarillo, 18), .texto("juntan 90°", 80, 128, 22),
                                                                       .seg(Lugar(158, 98), Lugar(318, 98)), .seg(Lugar(238, 98), Lugar(238, 98).a(80, 120), .amarillo), .grados("120°", Lugar(238, 98), 44, 50, .rosa, 20), .grados("60°", Lugar(238, 98), 46, 154, .amarillo, 20), .texto("juntan 180°", 238, 128, 22)]),
            descripcion: "Una esquina partida en 60 y 30, y una línea partida en 120 y 60.",
            ideas: [.init(titulo: "Complementarios: juntan 90°.", detalle: "El complemento de 60° es 30°"), .init(titulo: "Suplementarios: juntan 180°.", detalle: "El suplemento de 120° es 60°")],
            errorComun: "Restar de 90 cuando es una línea: ahí son 180."),
        sigue: "Sigue: dos rectas que se cruzan.")

    private static let vE = Lugar(76, 370), vL = Lugar(171, 230)

    // MARK: Rectas que se cruzan

    static let rectasQueSeCruzan = Leccion(
        titulo: "Rectas que se cruzan",
        saludo: "Cuatro ángulos y solo te digo uno. ¿Le entras?",
        promesa: "Con un ángulo del cruce vas a sacar los otros tres.",
        idea: "Enfrente, iguales; junto, completan 180°.",
        pasos: [
            Paso(frases: [
                Frase("Dos calles se cruzan y forman *cuatro ángulos*.", juntar(Trazo.cruce(vX, 150, 40), [.bola(vX, .amarillo, r: 9, en: 0.9)]).fijos, ve: "Dos rectas que se cruzan."),
                Frase("Solo sé que este mide ~40°~. ¿Y los demás?", [.abre(vX, 50, 40, .rosa), .grados("40°", vX, 92, 20, .rosa, 34, en: 0.3), .grados("¿?", vX, 62, 110, .gis, 34, en: 0.6), .grados("¿?", vX, 88, 200, .gis, 34, en: 0.8), .grados("¿?", vX, 62, 290, .gis, 34, en: 1)], ve: "Un ángulo mide 40 grados. En los otros tres hay signos de pregunta."),
            ]),
            Paso(frases: [
                Frase("El de junto completa *una línea*: juntan 180°.", juntar(Trazo.cruce(vX, 150, 40), [.abre(vX, 50, 40, .rosa, en: 0.7), .grados("40°", vX, 92, 20, .rosa, 34, en: 0.8), .abre(vX, 40, 140, giro: 40, .amarillo, en: 1.1)]).fijos, ve: "El ángulo de junto, pintado de amarillo, llega hasta el otro lado de la línea."),
                Frase("180 − 40: *mide 140°*.", [.grados("140°", vX, 72, 110, .amarillo, 34), .texto("180 − 40 = 140", 171, 366, 42, .amarillo, en: 0.4)], ve: "180 menos 40 son 140."),
            ]),
            Paso(frases: [
                Frase("El que sigue completa otra línea: *180 − 140 = 40*.", juntar(Trazo.cruce(vX, 150, 40), [.abre(vX, 40, 140, giro: 40, .amarillo, en: 0.7), .grados("140°", vX, 72, 110, .amarillo, 34, en: 0.8), .abre(vX, 50, 40, giro: 180, .rosa, en: 1.1), .grados("40°", vX, 92, 200, .rosa, 34, en: 1.3), .texto("180 − 140 = 40", 171, 366, 42, .rosa, en: 1.6)]).fijos, ve: "El siguiente ángulo mide 40 grados."),
                Frase("¡Mide igual que ~el de enfrente~!", [.abre(vX, 50, 40, .rosa), .grados("40°", vX, 92, 20, .rosa, 34, en: 0.3)], ve: "Los dos ángulos de enfrente miden 40 grados."),
            ]),
            Paso(frases: [
                Frase("Siempre pasa: *los de enfrente miden igual*.", juntar(Trazo.cruce(vX, 150, 40), [.abre(vX, 50, 40, .rosa, en: 0.7), .abre(vX, 50, 40, giro: 180, .rosa, en: 0.7), .abre(vX, 40, 140, giro: 40, .amarillo, en: 1.1), .abre(vX, 40, 140, giro: 220, .amarillo, en: 1.1)]).fijos, ve: "Los ángulos de enfrente tienen el mismo color: dos rosas y dos amarillos."),
                Frase("Se llaman ~opuestos por el vértice~.", [.texto("opuestos por", 171, 340, 40, .rosa), .texto("el vértice", 171, 386, 40, .rosa, en: 0.2)], ve: "Opuestos por el vértice."),
            ]),
            Paso(frases: [
                Frase("¿Por qué? A los dos ~les falta lo mismo~…", juntar(Trazo.cruce(vX, 150, 40), [.abre(vX, 50, 40, .rosa, en: 0.7), .abre(vX, 50, 40, giro: 180, .rosa, en: 0.9)]).fijos, ve: "Los dos ángulos de enfrente, en rosa."),
                Frase("…para hacer una línea con *el de en medio*.", [.abre(vX, 40, 140, giro: 40, .amarillo), .grados("140°", vX, 72, 110, .amarillo, 34, en: 0.3), .texto("? + 140 = 180", 171, 366, 42, en: 0.6)], ve: "El ángulo de en medio mide 140. Lo que falta para 180 es lo mismo de los dos lados."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Entonces, ¿con un solo ángulo saco los otros tres?", juntar(Trazo.cruce(vX, 150, 65), [.abre(vX, 44, 65, .rosa, en: 0.8), .grados("65°", vX, 84, 32, .rosa, 34, en: 1)]), ve: "Otro cruce. Un ángulo mide 65 grados."),
            ], cara: .sorpresa, pose: .baja, boton: "¡Buena idea!", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Sí! El de enfrente es ~igual~: 65°.", juntar(Trazo.cruce(vX, 150, 65), [.abre(vX, 44, 65, .rosa), .grados("65°", vX, 84, 32, .rosa, 34), .abre(vX, 44, 65, giro: 180, .rosa, en: 0.7), .grados("65°", vX, 84, 212, .rosa, 34, en: 0.9)]).fijos, ve: "El de enfrente también mide 65 grados."),
                Frase("Y los de junto *completan 180°*: 115° cada uno.", [.abre(vX, 38, 115, giro: 65, .amarillo), .abre(vX, 38, 115, giro: 245, .amarillo, en: 0.2), .grados("115°", vX, 76, 122, .amarillo, 34, en: 0.4), .grados("115°", vX, 76, 302, .amarillo, 34, en: 0.6)], ve: "Los otros dos miden 115 grados."),
            ]),
            Paso(frases: [
                Frase("Este mide 50°. ¿Cuál mide *lo mismo*? Tócalo.", juntar(Trazo.cruce(Lugar(171, 200), 160, 50, giro: 65), [.abre(Lugar(171, 200), 50, 50, giro: 65, .amarillo, en: 0.7), .grados("50°", Lugar(171, 200), 88, 90, .amarillo, 36, en: 0.9)]), ve: "Dos rectas que se cruzan. El ángulo de arriba mide 50 grados."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(96, 200), (246, 200), (171, 290)], correcto: 2, marca: "50°",
                              bien: "¡Eso! El de enfrente siempre mide igual.", casi: "Casi. Ese está junto: completa 180°."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánto mide el de enfrente?", tipo: .mira(.cruce(40, ["", "¿?"]), .escribir([Cuenta("Mide", 40, "°")])),
                      guia: "Son como unas tijeras: se abren de los dos lados.", casi: "Casi. Los de enfrente miden igual.", bien: "Opuestos por el vértice: iguales."),
            Ejercicio(instruccion: "¿Cuánto mide el de junto?", tipo: .mira(.cruce(65, ["¿?"]), .escribir([Cuenta("Mide", 115, "°")])),
                      guia: "Los dos completan una línea.", casi: "Casi. Juntos hacen 180°.", bien: "180 − 65 = 115."),
            Ejercicio(instruccion: "Saca los otros tres", tipo: .mira(.cruce(130, ["a", "b", "c"]), .escribir([Cuenta("a =", 50, "°"), Cuenta("b =", 130, "°"), Cuenta("c =", 50, "°")])),
                      guia: "¿Está enfrente o está junto?", casi: "Casi. Enfrente es igual; junto completa 180°.", bien: "50, 130 y 50."),
            Ejercicio(instruccion: "Si uno mide 90°, ¿y los otros tres?", tipo: .elegir(["También 90°", "45° cada uno", "No se puede saber"], correcta: 0),
                      guia: "Saca primero el de junto.", casi: "Casi. 180 − 90, ¿cuánto es?", bien: "Los cuatro miden 90°."),
            Ejercicio(instruccion: "Saca a, b y c", tipo: .mira(.cruce(28, ["a", "b", "c"]), .escribir([Cuenta("a =", 152, "°"), Cuenta("b =", 28, "°"), Cuenta("c =", 152, "°")])),
                      guia: "Empieza por el que esté más fácil.", casi: "Casi. Enfrente es igual; junto completa 180°.", bien: "¡Listo! Con uno sacaste los tres."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.cruce(Lugar(104, 70), 84, 40), [.abre(Lugar(104, 70), 28, 40, .rosa), .abre(Lugar(104, 70), 28, 40, giro: 180, .rosa), .grados("40°", Lugar(104, 70), 56, 19, .rosa, 21), .grados("40°", Lugar(104, 70), 56, 199, .rosa, 21), .grados("140°", Lugar(104, 70), 38, 110, .amarillo, 21), .grados("140°", Lugar(104, 70), 38, 290, .amarillo, 21), .texto("enfrente: iguales", 256, 60, 20, .rosa), .texto("junto: 180°", 256, 96, 22, .amarillo)]),
            descripcion: "Dos rectas que se cruzan. Los ángulos de enfrente miden 40 y los otros dos, 140.",
            ideas: [.init(titulo: "Los de enfrente miden igual.", detalle: "Son opuestos por el vértice"), .init(titulo: "Los de junto completan 180°.", detalle: "Si uno mide 40°, el otro mide 140°")],
            errorComun: "Creer que los cuatro miden lo mismo."),
        sigue: "Sigue: el compás, para trazar sin medir.")

    private static let vX = Lugar(171, 190)
}
