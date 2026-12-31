import Foundation

// Ángulos y trazos: qué es un ángulo, cómo se mide y cómo se nombra. Las demás están en ClasesAngulosNuevas.swift y ClasesTrazos.swift.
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

    // MARK: ¿Cuántos grados?

    static let cuantosGrados = Leccion(
        titulo: "¿Cuántos grados?",
        saludo: "Ya sabes qué es un ángulo. Ahora le ponemos número.",
        promesa: "Vas a decir cuánto se abre un ángulo y cómo se llama.",
        idea: "Media vuelta son 180°; un cuarto, 90°.",
        pasos: [
            Paso(frases: [
                Frase("¿Cuánto se abre? Decir «mucho» *no alcanza*.", juntar(Trazo.acordeon(x: 72, y: 240, lado: 190, grados: 45), [.texto("¿cuánto?", 171, 332, 46, .amarillo, en: 1.2)]), ve: "El acordeón abierto y la pregunta: ¿cuánto?"),
                Frase("Los ángulos se miden en ~grados~, con esta bolita: °.", [.texto("45°", 262, 104, 60, .rosa)], ve: "45 grados, con una bolita arriba."),
            ]),
            Paso(frases: [
                Frase("Una vuelta completa se parte en *360 pedacitos*.", juntar([Trazo.arco(Lugar(171, 172), 130, 0, 360, .amarillo, dura: 1)], [.linea(stride(from: 0.0, to: 360, by: 5).map { g in
                    let p = Lugar(171, 172).a(130, g), q = Lugar(171, 172).a(118, g)
                    return "M\(Int(p.x)) \(Int(p.y))L\(Int(q.x)) \(Int(q.y))"
                }.joined(), .amarillo, grosor: 2, en: 0.8, dura: 0.8)]).fijos, ve: "Un círculo con rayitas en toda la orilla."),
                Frase("Cada pedacito es ~un grado~: 1°.", [.abre(Lugar(171, 172), 130, 2.4, .rosa), .texto("1 grado: 1°", 171, 374, 46, .rosa, en: 0.3)], ve: "Uno de los pedacitos, muy delgado. Dice: 1 grado."),
            ]),
            Paso(frases: [
                Frase("Media vuelta es la mitad: *180°*.", [.seg(Lugar(61, 130), Lugar(281, 130)), .bola(Lugar(171, 130)), .arco(Lugar(171, 130), 92, 0, 180, .amarillo, en: 0.5), .texto("360 ÷ 2 = 180", 171, 186, 36, .amarillo, en: 1)], ve: "Medio círculo. 360 entre 2 son 180."),
                Frase("Un cuarto de vuelta es la mitad de eso: ~90°~.", juntar(Trazo.angulo(Lugar(50, 376), 130, 90), [.arco(Lugar(50, 376), 100, 0, 90, .rosa, en: 0.7), .texto("360 ÷ 4", 250, 300, 36, .rosa, en: 1), .texto("= 90", 250, 344, 36, .rosa, en: 1.2)]), ve: "Un cuarto de círculo. 360 entre 4 son 90."),
            ]),
            Paso(frases: [
                Frase("El de 90° se llama *recto*. Se marca con un cuadrito.", juntar(Trazo.angulo(Lugar(90, 290), 190, 90), [.cuadrito(Lugar(90, 290), 34, en: 0.7), .texto("recto", 171, 370, 56, .amarillo, en: 1)]).fijos, ve: "Un ángulo recto con un cuadrito en la esquina."),
                Frase("Es la esquina de ~una hoja~ o de una puerta.", [.linea("M90 290H226V110H90Z", .rosa, grosor: 5, dura: 1)], ve: "Una hoja que cabe justo en la esquina."),
            ]),
            Paso(frases: [
                Frase("Si se abre menos de 90°, es *agudo*.", juntar([Trazo.seg(Lugar(50, 164), Lugar(50, 34), .tenue, grosor: 4)], Trazo.angulo(Lugar(50, 164), 140, 45), [.abre(Lugar(50, 164), 50, 45, .amarillo, en: 0.7), .texto("agudo", 256, 100, 46, .amarillo, en: 1)]), ve: "Un ángulo más cerrado que una esquina."),
                Frase("Si se abre más de 90°, es ~obtuso~.", juntar([Trazo.seg(Lugar(130, 366), Lugar(130, 236), .tenue, grosor: 4)], Trazo.angulo(Lugar(130, 366), 140, 130), [.abre(Lugar(130, 366), 42, 130, .rosa, en: 0.7), .texto("obtuso", 246, 312, 46, .rosa, en: 1)]), ve: "Un ángulo más abierto que una esquina."),
            ]),
            Paso(frases: [
                Frase("Si se abre media vuelta, 180°, es *llano*.", [.seg(Lugar(31, 200), Lugar(311, 200)), .bola(Lugar(171, 200), .rosa, r: 10, en: 0.4).comoFijo, .arco(Lugar(171, 200), 70, 0, 180, .amarillo, en: 0.6), .texto("180°", 171, 108, 44, .amarillo, en: 1)].fijos, ve: "Una línea derecha con el vértice en medio."),
                Frase("Parece una línea, pero ~tiene su vértice~ y sus dos lados.", [.texto("llano", 171, 300, 56, .rosa)], ve: "Llano."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y por qué 360? ¿No era más fácil con 100?", [.texto("360", 171, 170, 90), .texto("¿100?", 171, 300, 70, .rosa, en: 0.5)], ve: "360 y, abajo, 100 con signos de pregunta."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Porque 360 *se reparte fácil*: entre 2, 3, 4, 5, 6…", juntar(rebanadas(Lugar(66, 100), 3), rebanadas(Lugar(171, 100), 4, en: 0.5), rebanadas(Lugar(276, 100), 6, en: 1), [.texto("360 ÷ 3 = 120", 171, 210, 38, .amarillo, en: 1.6)]), ve: "Tres círculos partidos en 3, en 4 y en 6. 360 entre 3 son 120."),
                Frase("Con 100, un tercio de vuelta ~no sale exacto~.", [.texto("100 ÷ 3 =", 171, 300, 38, .rosa), .texto("33.333…", 171, 352, 38, .rosa, en: 0.3)], ve: "100 entre 3 son 33 punto 333 y sigue."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *obtuso*? Tócalo.", juntar(Trazo.angulo(Lugar(200, 98), 100, 125), Trazo.angulo(Lugar(86, 250), 92, 90), Trazo.angulo(Lugar(176, 372), 130, 38)), ve: "Tres ángulos: uno muy abierto, uno como una esquina y uno cerrado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(200, 130), (50, 250), (140, 372)], correcto: 0, marca: "sí",
                              bien: "¡Eso! Se abre más que una esquina.", casi: "Casi. Obtuso es más abierto que una esquina."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Ábrelo a 90°", tipo: .abrir(Abertura(inicio: 20, meta: 90, ayuda: .lectura)),
                      guia: "Mira los grados mientras lo abres.", casi: "Casi. Muévelo hasta que diga 90°.", bien: "90°: un ángulo recto, como una esquina."),
            Ejercicio(instruccion: "Toca el ángulo recto", tipo: .angulos(Angulos(figuras: [.init(grados: 90, lado: 0.38, giro: 45), .init(grados: 60, lado: 0.44), .init(grados: 125, lado: 0.4, giro: 20)], toques: [0])),
                      guia: "Es el que se abre como la esquina de una hoja.", casi: "Casi. Imagina una hoja: ¿en cuál cabe justo?", bien: "Está volteado, pero es una esquina: 90°."),
            Ejercicio(instruccion: "Un ángulo de 130° es…", tipo: .elegir(["Agudo", "Recto", "Obtuso"], correcta: 2),
                      guia: "Compáralo con 90°.", casi: "Casi. ¿130 es más o menos que 90?", bien: "Se abre más de 90°: es obtuso."),
            Ejercicio(instruccion: "Ábrelo a 45°, sin ver los grados", tipo: .abrir(Abertura(inicio: 100, meta: 45, ayuda: .nada)),
                      guia: "45 es la mitad de 90: media esquina.", casi: "Casi. Primero piensa en una esquina y luego en su mitad.", bien: "¡Qué buen ojo! La mitad de una esquina."),
            Ejercicio(instruccion: "¿Cuántos grados son?", tipo: .escribir([Cuenta("Media vuelta =", 180, "°"), Cuenta("Un cuarto de vuelta =", 90, "°"), Cuenta("La vuelta completa =", 360, "°")]),
                      guia: "La vuelta completa se parte en 360.", casi: "Casi. Parte 360 entre 2 o entre 4.", bien: "¡Listo! 360, 180 y 90."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.angulo(Lugar(26, 96), 72, 45), [.texto("agudo", 60, 128, 23, .amarillo)], Trazo.angulo(Lugar(140, 96), 68, 90), [.cuadrito(Lugar(140, 96), 16), .texto("recto: 90°", 174, 128, 21, .amarillo)], Trazo.angulo(Lugar(262, 96), 62, 130), [.texto("obtuso", 282, 128, 23, .amarillo)]),
            descripcion: "Un ángulo agudo, uno recto de 90 grados y uno obtuso.",
            ideas: [.init(titulo: "Una vuelta: 360°. Media: 180°. Un cuarto: 90°.", detalle: "El de 180° se llama llano"), .init(titulo: "Agudo, menos de 90°. Obtuso, más de 90°.", detalle: "El de 90° justos es recto")],
            errorComun: "Pensar que un ángulo recto siempre está acostado."),
        sigue: "Sigue: medir cualquier ángulo con el transportador.")

    /// Un círculo partido en rebanadas iguales.
    private static func rebanadas(_ c: Lugar, _ cuantas: Int, en inicio: Double = 0) -> [Trazo] {
        [Trazo.arco(c, 44, 0, 360, .gis, en: inicio, dura: 0.4)] + (0..<cuantas).map { .seg(c, c.a(44, 90 + 360 / Double(cuantas) * Double($0)), grosor: 3, en: inicio + 0.3, dura: 0.2) }
    }

    // MARK: El transportador

    static let elTransportador = Leccion(
        titulo: "El transportador",
        saludo: "A ojo casi le atinas. Con esto le atinas siempre.",
        promesa: "Vas a medir cualquier ángulo, sin confundirte de números.",
        idea: "Se lee la fila que empieza en cero en un lado.",
        pasos: [
            Paso(frases: [
                Frase("¿Cuánto mide? A ojo *no es seguro*.", juntar(Trazo.angulo(Lugar(90, 260), 190, 60), [.texto("¿50? ¿60? ¿70?", 171, 350, 38, .amarillo, en: 0.8)]), ve: "Un ángulo y tres medidas con duda: 50, 60 y 70."),
                Frase("Para medir ángulos se usa el ~transportador~.", [.texto("transportador", 171, 62, 46, .rosa)], ve: "La palabra transportador."),
            ]),
            Paso(frases: [
                Frase("Su centro va *en el vértice*.", juntar(Trazo.angulo(centro, 145, 60, grosor: 6).fijos, Trazo.transportador(centro, 128, amarilla: false, rosa: false, en: 0.6), [.bola(centro, .amarillo, r: 12, en: 1.7)]).fijos, ve: "El transportador sobre el ángulo. Su centro está en el vértice."),
                Frase("Y la línea de abajo, ~sobre un lado~.", [.seg(centro, centro.a(145, 0), .rosa, grosor: 9)], ve: "La línea de abajo del transportador queda sobre un lado del ángulo."),
            ]),
            Paso(frases: [
                Frase("Cada rayita son *10 grados*.", juntar(Trazo.transportador(centro, 128, rosa: false)).fijos, ve: "El transportador con una fila de números que empieza a la derecha."),
                Frase("Hay dos filas: una empieza a la derecha y ~otra a la izquierda~.", Trazo.transportador(centro, 128, amarilla: false).filter { $0.tinta == .rosa }.desdeCero, ve: "Aparece la segunda fila, que empieza a la izquierda."),
            ]),
            Paso(frases: [
                Frase("Este lado está en el *0 amarillo*: sigue esa fila.", juntar(Trazo.transportador(centro, 128), Trazo.mide(centro, 128, 0, en: 1.5), Trazo.mide(centro, 128, 60, en: 1.8)).fijos, ve: "Un lado está en el cero de la derecha."),
                Frase("0, 30, 60. El ángulo *mide 60°*.", juntar(Trazo.giro(x: 171, y: 270, r: 62, de: 5, a: 52), [.texto("60°", 171, 356, 66, .amarillo, en: 0.8)]), ve: "Una flecha va del cero al 60. Mide 60 grados."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Ahí también dice 120. ¿Por qué no mide 120°?", [.texto("60", 171, 160, 90, .amarillo), .texto("120", 171, 290, 90, .rosa, en: 0.5)], ve: "60 en amarillo y 120 en rosa."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("El 120 es de ~la otra fila~: cuenta desde la izquierda.", juntar(Trazo.transportador(centro, 128), Trazo.mide(centro, 128, 0), Trazo.mide(centro, 128, 60), Trazo.giro(x: 171, y: 270, r: 62, de: 175, a: 68, .rosa, en: 2)).fijos, ve: "Una flecha rosa va del cero de la izquierda al 120."),
                Frase("Además se ve *agudo*: tiene que medir menos de 90°.", [.texto("agudo", 171, 356, 60, .amarillo)], ve: "Agudo."),
            ]),
            Paso(frases: [
                Frase("Este empieza del otro lado: usa ~la fila rosa~.", juntar(Trazo.transportador(centro, 128), Trazo.mide(centro, 128, 180, en: 1.5), Trazo.mide(centro, 128, 150, en: 1.8)).fijos, ve: "Un ángulo que se abre hacia la izquierda."),
                Frase("Del 0 rosa al 30: ~mide 30°~.", [.texto("30°", 171, 356, 66, .rosa)], ve: "Mide 30 grados."),
            ]),
            Paso(frases: [
                Frase("¿Dónde va el *centro* del transportador? Tócalo.", Trazo.angulo(Lugar(110, 330), 200, 50, giro: 20), ve: "Un ángulo con tres lugares para tocar: su vértice y la punta de cada lado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(178, 142), (298, 262), (110, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! El centro siempre va en el vértice.", casi: "Casi. Busca la punta donde se juntan los dos lados."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál está bien puesto?", tipo: .angulos(Angulos(figuras: [.init(grados: 50, aspecto: .medido(centro: true, cero: true)), .init(grados: 50, aspecto: .medido(centro: false, cero: true)), .init(grados: 50, aspecto: .medido(centro: true, cero: false))], toques: [0])),
                      guia: "Revisa dos cosas: el centro y la línea de abajo.", casi: "Casi. Centro en el vértice y línea sobre un lado.", bien: "Centro en el vértice y línea sobre un lado."),
            Ejercicio(instruccion: "¿Cuánto mide?", tipo: .mira(.medir(60), .escribir([Cuenta("Mide", 60, "°")])),
                      guia: "Un lado está en el 0 amarillo: sigue esa fila.", casi: "Casi. Empieza en el 0 amarillo.", bien: "De la fila amarilla: 60°."),
            Ejercicio(instruccion: "Este es obtuso. ¿Cuánto mide?", tipo: .mira(.medir(130), .escribir([Cuenta("Mide", 130, "°")])),
                      guia: "Llega al 120 y cuenta una rayita más.", casi: "Casi. Es obtuso: mide más de 90°.", bien: "120 y una rayita de 10: 130°."),
            Ejercicio(instruccion: "¿Y este?", tipo: .mira(.medir(40, desdeIzquierda: true), .escribir([Cuenta("Mide", 40, "°")])),
                      guia: "¿En cuál 0 está su lado de abajo?", casi: "Casi. Empieza a la izquierda, en el 0 rosa.", bien: "Fila rosa: 30 y una rayita más, 40°."),
            Ejercicio(instruccion: "Ábrelo a 110°", tipo: .abrir(Abertura(inicio: 30, meta: 110, ayuda: .transportador)),
                      guia: "Cada rayita son 10 grados.", casi: "Casi. Pasa del 90 y cuenta dos rayitas.", bien: "¡Listo! 110°: un poco más que una esquina."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.transportador(Lugar(124, 124), 94), Trazo.mide(Lugar(124, 124), 94, 0), Trazo.mide(Lugar(124, 124), 94, 60), [.bola(Lugar(124, 124), .amarillo), .texto("60°", 288, 88, 48, .amarillo)]),
            descripcion: "Un transportador sobre un ángulo de 60 grados.",
            ideas: [.init(titulo: "El centro en el vértice.", detalle: "Y la línea de abajo sobre un lado"), .init(titulo: "Lee la fila que tiene el 0 en ese lado.", detalle: "De derecha a izquierda, o al revés")],
            errorComun: "Leer 120° en un ángulo agudo: es de la otra fila."),
        sigue: "Sigue: cómo decir de cuál ángulo hablas.")

    private static let centro = Lugar(171, 270)

    // MARK: Puntos, rectas y nombres

    static let puntosYNombres = Leccion(
        titulo: "Puntos, rectas y nombres",
        saludo: "Si digo «ese ángulo», ¿cómo sabes cuál?",
        promesa: "Vas a nombrar puntos, rectas y ángulos, como en los libros.",
        idea: "En ∠ABC, el vértice es la letra de en medio.",
        pasos: [
            Paso(frases: [
                Frase("¿Cuánto mide el ángulo? Aquí hay *más de uno*.", juntar([Trazo.seg(Lugar(46, 330), Lugar(296, 330)), .seg(Lugar(46, 330), Lugar(46, 330).a(250, 35), en: 0.3), .seg(Lugar(46, 330), Lugar(46, 330).a(250, 72), en: 0.6), .abre(Lugar(46, 330), 76, 35, .amarillo, en: 1), .abre(Lugar(46, 330), 58, 37, giro: 35, .rosa, en: 1.3)]), ve: "Tres rayas salen del mismo punto y forman varios ángulos."),
                Frase("Para saber cuál, ~hay que ponerles nombre~.", [.texto("¿cuál?", 236, 84, 54, .rosa)], ve: "¿Cuál?"),
            ]),
            Paso(frases: [
                Frase("Un *punto* se nombra con una letra mayúscula.", [.bola(Lugar(80, 150), .amarillo, r: 10), .letra("A", Lugar(80, 150), 0, -26, .amarillo, 44, en: 0.2), .bola(Lugar(262, 150), .amarillo, r: 10, en: 0.5), .letra("B", Lugar(262, 150), 0, -26, .amarillo, 44, en: 0.7)].fijos, ve: "Un punto A y un punto B."),
                Frase("De A a B, con principio y fin: es un ~segmento~.", [.seg(Lugar(92, 150), Lugar(250, 150), .rosa, grosor: 6), .texto("segmento", 171, 260, 54, .rosa, en: 0.5)], ve: "Una raya une A con B. Es un segmento."),
            ]),
            Paso(frases: [
                Frase("Si sigue sin fin hacia los dos lados, es una *recta*.", juntar(Trazo.sinFin(Lugar(30, 90), Lugar(312, 90), dosLados: true, .amarillo), [.texto("recta", 171, 156, 50, .amarillo, en: 0.6)]), ve: "Una raya con flechas en las dos puntas."),
                Frase("Si empieza en un punto y no termina, es una ~semirrecta~.", juntar([Trazo.bola(Lugar(40, 270), .rosa, r: 10)], Trazo.sinFin(Lugar(40, 270), Lugar(312, 270), .rosa, en: 0.2), [.texto("semirrecta", 171, 340, 50, .rosa, en: 0.8)]), ve: "Una raya que empieza en un punto y termina en flecha."),
            ]),
            Paso(frases: [
                Frase("Los lados de un ángulo son *semirrectas*.", juntar(Trazo.sinFin(Lugar(80, 300), Lugar(290, 300), .amarillo), Trazo.sinFin(Lugar(80, 300), Lugar(80, 300).a(210, 52), .amarillo, en: 0.5), [.bola(Lugar(80, 300), r: 10, en: 1)]), ve: "Un ángulo con flechas en la punta de cada lado."),
                Frase("Por eso no importa qué tan largos los dibujes: ~no terminan~.", [.texto("sin fin", 210, 370, 46, .rosa)], ve: "Sin fin."),
            ]),
            Paso(frases: [
                Frase("Ponle una letra al vértice y *una a cada lado*.", juntar(Trazo.angulo(vB, 200, 53).fijos, [.letra("B", vB, -14, 42, .rosa, 42, en: 0.8), .bola(vA, r: 8, en: 1), .letra("A", vA, -30, 4, .amarillo, 42, en: 1), .bola(vC, r: 8, en: 1.3), .letra("C", vC, 0, 42, .amarillo, 42, en: 1.3)]).fijos, ve: "Un ángulo con B en el vértice, A en un lado y C en el otro."),
                Frase("Se llama *∠ABC*: el vértice va ~en medio~.", [.texto("∠A", 122, 384, 50, .amarillo), .texto("B", 176, 384, 50, .rosa, en: 0.2), .texto("C", 212, 384, 50, .amarillo, en: 0.4)], ve: "Ángulo A B C. La B está en medio."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("¿Y si lo leo al revés? ¿∠CBA es otro ángulo?", [.texto("∠ABC", 171, 160, 72), .texto("∠CBA", 171, 280, 72, .rosa, en: 0.5)], ve: "Ángulo A B C y ángulo C B A."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Es *el mismo*: la B sigue en medio.", juntar(Trazo.angulo(vB, 200, 53), [.abre(vB, 56, 53, .amarillo, en: 0.6), .letra("B", vB, -14, 42), .letra("A", vA, -30, 4), .letra("C", vC, 0, 42)]).fijos, ve: "El ángulo con vértice en B, pintado de amarillo."),
                Frase("Pero en ~∠BAC~ el vértice es la A: ese sí es otro.", [.seg(vA, vC), .abre(vA, 50, 63.5, giro: 233, .rosa, en: 0.4)], ve: "Una raya une A con C. El ángulo con vértice en A, pintado de rosa."),
            ]),
            Paso(frases: [
                Frase("¿Te acuerdas de las tres rayas? Les ponemos letras: *O, el vértice*.", juntar([Trazo.seg(Lugar(60, 320), Lugar(290, 320)), .seg(Lugar(60, 320), Lugar(60, 320).a(230, 35)), .seg(Lugar(60, 320), Lugar(60, 320).a(230, 72))], [.letra("O", Lugar(60, 320), -22, 38, .amarillo, 38, en: 0.4), .letra("A", Lugar(290, 320), 14, 40, .gis, 36, en: 0.6), .letra("B", Lugar(60, 320).a(230, 35), 26, 8, .gis, 36, en: 0.8), .letra("C", Lugar(60, 320).a(230, 72), 26, 0, .gis, 36, en: 1)]).fijos, ve: "Tres rayas salen del punto O y llegan a A, B y C."),
                Frase("El amarillo es *∠AOB* y el rosa, ~∠BOC~.", [Trazo.abre(Lugar(60, 320), 76, 35, .amarillo), .abre(Lugar(60, 320), 58, 37, giro: 35, .rosa, en: 0.4), .texto("∠AOB", 258, 70, 38, .amarillo, en: 0.6), .texto("∠BOC", 258, 116, 38, .rosa, en: 0.8)].fijos, ve: "Entre A y B, el ángulo A O B. Entre B y C, el ángulo B O C."),
                Frase("Los dos juntos hacen el grande: *∠AOC*. ¡Ya sabes de cuál hablo!", [.arco(Lugar(60, 320), 104, 0, 72, .gis, grosor: 5), .texto("∠AOC", 258, 396, 38, en: 0.3)], ve: "Un arco va de A hasta C: es el ángulo A O C."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es el vértice de *∠PQR*? Tócalo.", [.seg(Lugar(76, 210), Lugar(250, 90)), .seg(Lugar(76, 210), Lugar(264, 320), en: 0.3), .letra("P", Lugar(250, 90), 46, 12), .letra("Q", Lugar(76, 210), 0, 62), .letra("R", Lugar(264, 320), 46, 16)], ve: "Un ángulo con las letras P, Q y R."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(250, 90), (76, 210), (264, 320)], correcto: 1, marca: "sí",
                              bien: "¡Eso! La Q está en medio del nombre.", casi: "Casi. El vértice es la letra de en medio."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cómo se llama este ángulo?", tipo: .mira(Lamina(juntar(Trazo.angulo(Lugar(100, 112), 130, 48), [.abre(Lugar(100, 112), 34, 48, .amarillo), .letra("E", Lugar(100, 112), -26, 12), .letra("D", Lugar(100, 112).a(130, 48), 26, 16), .letra("F", Lugar(230, 112), 22, 12)]), ve: "Un ángulo con vértice en E. En los lados están D y F."), .elegir(["∠DEF", "∠EDF", "∠DFE"], correcta: 0)),
                      guia: "Primero busca la letra del vértice.", casi: "Casi. La letra del vértice va en medio.", bien: "La E es el vértice: va en medio."),
            Ejercicio(instruccion: "¿Qué es esto?", tipo: .mira(Lamina(juntar([Trazo.bola(Lugar(60, 84), .amarillo, r: 9), .letra("A", Lugar(60, 84), 0, -20)], Trazo.sinFin(Lugar(60, 84), Lugar(290, 84))), ve: "Una raya que empieza en el punto A y termina en flecha."), .elegir(["Segmento", "Semirrecta", "Recta"], correcta: 1)),
                      guia: "Fíjate: ¿tiene principio?, ¿tiene fin?", casi: "Casi. Tiene principio, pero no tiene fin.", bien: "Empieza en A y no termina: semirrecta."),
            Ejercicio(instruccion: "¿Cuál es el ángulo rosa?", tipo: .mira(Lamina(juntar([Trazo.seg(Lugar(80, 126), Lugar(236, 126)), .seg(Lugar(80, 126), Lugar(80, 126).a(150, 28)), .seg(Lugar(80, 126), Lugar(80, 126).a(112, 74)), .abre(Lugar(80, 126), 44, 46, giro: 28, .rosa), .letra("B", Lugar(80, 126), -24, 10), .letra("C", Lugar(236, 126), 24, 10), .letra("D", Lugar(80, 126).a(150, 28), 22, 10), .letra("A", Lugar(80, 126).a(112, 74), 26, 16)]), ve: "Tres rayas salen de B y llegan a A, D y C. El ángulo entre A y D está en rosa."), .elegir(["∠ABD", "∠DBC", "∠ABC"], correcta: 0)),
                      guia: "¿Qué letras hay en sus dos lados?", casi: "Casi. Lee un lado, el vértice y el otro lado.", bien: "De la A a la D, con la B en medio."),
            Ejercicio(instruccion: "¿Cuál es el mismo que ∠RST?", tipo: .elegir(["∠TSR", "∠SRT", "∠RTS"], correcta: 0),
                      guia: "Se puede leer al revés.", casi: "Casi. El vértice tiene que seguir en medio.", bien: "Al revés, con la S en medio: es el mismo."),
            Ejercicio(instruccion: "¿Qué letra es el vértice de ∠MNP?", tipo: .mira(Lamina([.linea("M70 118H262L200 30Z"), .letra("M", Lugar(70, 118), -26, 12), .letra("P", Lugar(262, 118), 24, 12), .letra("N", Lugar(200, 30), 28, 14)], ve: "Un triángulo con las letras M, N y P."), .elegir(["M", "N", "P"], correcta: 1)),
                      guia: "Lee el nombre despacio: M, N, P.", casi: "Casi. Es la letra que va en medio.", bien: "¡Listo! La N va en medio."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.angulo(Lugar(48, 104), 120, 45), [.abre(Lugar(48, 104), 32, 45, .amarillo), .letra("B", Lugar(48, 104), -22, 14, .rosa, 28), .letra("A", Lugar(48, 104).a(120, 45), 22, 16, .gis, 28), .letra("C", Lugar(168, 104), 18, 12, .gis, 28), .texto("∠A", 230, 82, 44), .texto("B", 276, 82, 44, .rosa), .texto("C", 308, 82, 44)]),
            descripcion: "Un ángulo con vértice en B. Se llama ángulo A B C.",
            ideas: [.init(titulo: "En ∠ABC, el vértice es la B.", detalle: "∠CBA es el mismo ángulo"), .init(titulo: "Segmento: con fin. Recta: sin fin.", detalle: "Semirrecta: empieza y no termina")],
            errorComun: "Poner el vértice al principio: va en medio."),
        sigue: "Sigue: ángulos que se completan.")

    private static let vB = Lugar(80, 290), vA = Lugar(80, 290).a(200, 53), vC = Lugar(280, 290)
}
