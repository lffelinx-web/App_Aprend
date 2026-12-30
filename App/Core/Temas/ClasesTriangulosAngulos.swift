import Foundation

// Triángulos y cuadriláteros: los nombres por sus ángulos y lo que juntan.
extension Leccion {
    // MARK: Por sus ángulos

    static let porSusAngulos = Leccion(
        titulo: "Por sus ángulos",
        saludo: "Los triángulos tienen dos apellidos. Hoy va el segundo.",
        promesa: "Vas a decir qué tipo de triángulo es viendo sus ángulos.",
        idea: "Manda su ángulo más abierto.",
        pasos: [
            Paso(frases: [
                Frase("¿Te acuerdas? *Agudo* se abre menos que una esquina…", juntar(Trazo.angulo(Lugar(40, 120), 120, 45), [.abre(Lugar(40, 120), 36, 45, .amarillo, en: 0.6), .texto("agudo", 246, 96, 38, .amarillo, en: 0.8)]).fijos, ve: "Un ángulo agudo."),
                Frase("…*recto* es una esquina, y ~obtuso~ se abre más.", juntar(Trazo.angulo(Lugar(40, 240), 90, 90), [.cuadrito(Lugar(40, 240), 24, en: 0.6), .texto("recto", 246, 216, 38, .amarillo, en: 0.7)], Trazo.angulo(Lugar(76, 360), 90, 130, en: 0.9), [.abre(Lugar(76, 360), 30, 130, .rosa, en: 1.5), .texto("obtuso", 252, 340, 38, .rosa, en: 1.6)]), ve: "Un ángulo recto y uno obtuso."),
            ]),
            Paso(frases: [
                Frase("Si tiene un ángulo recto, es *rectángulo*.", juntar(Trazo.figura(rA, .amarillo, grosor: 7), [.cuadrito(rA[0], 30, .gis, en: 0.8), .texto("rectángulo", 171, 384, 50, .amarillo, en: 1)]).fijos, ve: "Un triángulo con una esquina de 90 grados. Rectángulo."),
                Frase("Ojo: se llama ~triángulo rectángulo~. No es el de 4 lados.", juntar([.texto("triángulo", 171, 328, 46, .rosa)], [.linea("M250 40h60v40h-60z", .tenue, grosor: 4, en: 0.4), .linea("M244 88L316 32", .rosa, grosor: 5, en: 0.8, dura: 0.3)]), ve: "Triángulo rectángulo. Al lado, un rectángulo de 4 lados, tachado."),
            ]),
            Paso(frases: [
                Frase("Si tiene uno obtuso, es *obtusángulo*.", juntar(Trazo.figura(rB, .amarillo, grosor: 7), [.entre(rB[0], rB[1], rB[2], 34, .gis, en: 0.8), .texto("obtusángulo", 171, 330, 48, .amarillo, en: 1)]).fijos, ve: "Un triángulo con un ángulo de más de 90 grados. Obtusángulo."),
                Frase("Los otros dos ~siempre son agudos~.", [.entre(rB[1], rB[0], rB[2], 44, .rosa), .entre(rB[2], rB[0], rB[1], 44, .rosa, en: 0.3)], ve: "Los otros dos ángulos son agudos."),
            ]),
            Paso(frases: [
                Frase("Si los tres son agudos, es *acutángulo*.", juntar(Trazo.figura(rC, .amarillo, grosor: 7), Trazo.esquinas(rC, 34, [.gis, .gis, .gis], en: 0.8), [.texto("acutángulo", 171, 330, 48, .amarillo, en: 1.4)]).fijos, ve: "Un triángulo con sus tres ángulos agudos. Acutángulo."),
                Frase("Aquí sí cuentan ~los tres~: no basta con uno.", [.texto("los 3 agudos", 171, 384, 38, .rosa)], ve: "Los tres agudos."),
            ]),
            Paso(frases: [
                Frase("Para no confundirte, busca *el más abierto*: ese manda.", juntar(Trazo.figura(rD, grosor: 6), [.mideEntre("110°", rD[2], rD[0], rD[1], 40, .amarillo, 28, en: 0.7), .mideEntre("40°", rD[0], rD[1], rD[2], 66, .gis, 24, en: 0.9), .mideEntre("30°", rD[1], rD[0], rD[2], 76, .gis, 24, en: 0.9)]).fijos, ve: "Un triángulo con ángulos de 110, 40 y 30 grados."),
                Frase("110° es más que 90°: ~obtusángulo~.", [.texto("110° > 90°", 171, 290, 48, .rosa), .texto("obtusángulo", 171, 350, 44, .rosa, en: 0.4)], ve: "110 es mayor que 90: obtusángulo."),
            ]),
            Paso(frases: [
                Frase("Cada triángulo lleva *dos nombres*: por lados y por ángulos.", juntar(Trazo.figura(rE, grosor: 6), Trazo.rayitas(rE[0], rE[1], en: 0.7), Trazo.rayitas(rE[0], rE[2], en: 0.9), [.cuadrito(rE[0], 26, .rosa, en: 1.1)]).fijos, ve: "Un triángulo con dos lados iguales y un ángulo recto."),
                Frase("Este es *isósceles* y ~rectángulo~.", [.texto("isósceles", 171, 330, 44, .amarillo), .texto("y rectángulo", 171, 382, 44, .rosa, en: 0.4)], ve: "Isósceles y rectángulo."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *obtusángulo*? Tócalo.", juntar(Trazo.figura(rF), Trazo.figura(rG, en: 0.2), Trazo.figura(rH, en: 0.4)), ve: "Tres triángulos: uno con una esquina recta, uno con todos sus ángulos agudos y uno con un ángulo muy abierto."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(54, 90), (54, 215), (54, 340)], correcto: 2, marca: "sí", bien: "¡Eso! Tiene un ángulo que se abre más de 90°.", casi: "Casi. Busca uno que se abra más que una esquina.")),
            Paso(voz: .estela, frases: [
                Frase("¿Puede tener dos ángulos rectos?", [.seg(Lugar(90, 320), Lugar(252, 320)), .seg(Lugar(90, 320), Lugar(90, 120), .rosa, en: 0.4), .seg(Lugar(252, 320), Lugar(252, 120), .rosa, en: 0.6), .cuadrito(Lugar(90, 320), en: 0.9), .cuadrito(Lugar(252, 320), giro: 90, en: 0.9)], ve: "Una base con dos lados que suben derecho, uno en cada punta."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No: los dos lados salen *paralelos*. Nunca se juntan.", juntar([.seg(Lugar(90, 360), Lugar(252, 360))], Trazo.sinFin(Lugar(90, 360), Lugar(90, 60), .amarillo, en: 0.3), Trazo.sinFin(Lugar(252, 360), Lugar(252, 60), .amarillo, en: 0.6), [.cuadrito(Lugar(90, 360), 26, .gis), .cuadrito(Lugar(252, 360), giro: 90, 26, .gis)]).fijos, ve: "Los dos lados siguen hacia arriba y nunca se tocan."),
                Frase("Por eso cabe ~uno solo~: un recto o un obtuso.", [.texto("¡no cierra!", 171, 210, 30, .rosa)], ve: "No cierra."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál es rectángulo?", tipo: .angulos(Angulos(figuras: [
                .figura(Poligono(puntos: [Lugar(0, 86), Lugar(100, 86), Lugar(50, 0)], ve: "Un triángulo con tres ángulos agudos")),
                .figura(Poligono(puntos: [Lugar(60, 0), Lugar(0, 45), Lugar(146.25, 115)], ve: "Un triángulo inclinado con una esquina recta")),
                .figura(Poligono(puntos: [Lugar(0, 0), Lugar(120, 60), Lugar(50, 60)], ve: "Un triángulo con un ángulo muy abierto")),
            ], toques: [1])),
                      guia: "Busca una esquina de hoja, aunque esté inclinada.", casi: "Casi. Compara cada ángulo con la esquina de una hoja.", bien: "Está inclinado, pero tiene una esquina de 90°."),
            Ejercicio(instruccion: "Sus ángulos miden 50°, 60° y 70°. ¿Qué es?", tipo: .elegir(["Acutángulo", "Rectángulo", "Obtusángulo"], correcta: 0),
                      guia: "Busca el más abierto y compáralo con 90°.", casi: "Casi. El más abierto mide 70°: ¿es más o menos que 90°?", bien: "Hasta el más abierto es agudo: acutángulo."),
            Ejercicio(instruccion: "Sus ángulos miden 20°, 125° y 35°. ¿Qué es?", tipo: .elegir(["Acutángulo", "Rectángulo", "Obtusángulo"], correcta: 2),
                      guia: "Dos son agudos, pero ¿cuál manda?", casi: "Casi. Manda el más abierto: 125°.", bien: "125° es más que 90°: obtusángulo."),
            Ejercicio(instruccion: "¿Cuáles son sus dos nombres?", tipo: .mira(Lamina(juntar(Trazo.figura(lC), Trazo.rayitas(lC[0], lC[2]), Trazo.rayitas(lC[1], lC[2]), [.mideEntre("110°", lC[2], lC[0], lC[1], 34, .rosa, 23)]), ve: "Un triángulo con dos lados iguales y un ángulo de 110 grados."), .elegir(["Isósceles y rectángulo", "Isósceles y obtusángulo", "Equilátero y obtusángulo"], correcta: 1)),
                      guia: "Cuenta las rayitas y mira los grados.", casi: "Casi. Dos lados iguales, y 110° es más que 90°.", bien: "Por sus lados, isósceles. Por sus ángulos, obtusángulo."),
            Ejercicio(instruccion: "¿Cuál triángulo no puede existir?", tipo: .elegir(["Con 3 ángulos agudos", "Con 2 ángulos rectos", "Isósceles y rectángulo"], correcta: 1),
                      guia: "Imagina los lados. ¿Se juntan?", casi: "Casi. Ese sí lo vimos en la clase.", bien: "¡Listo! Sus lados serían paralelos: no cierra."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aD), Trazo.esquinas(aD, 18, [.amarillo, .amarillo, .amarillo]), Trazo.figura(aE), [.cuadrito(aE[0], 16)], Trazo.figura(aF), [.entre(aF[0], aF[1], aF[2], 18, .rosa), .texto("acutángulo", 60, 128, 19, .amarillo), .texto("rectángulo", 166, 128, 19, .amarillo), .texto("obtusángulo", 274, 128, 19, .rosa)]),
            descripcion: "Un triángulo acutángulo, uno rectángulo y uno obtusángulo.",
            ideas: [.init(titulo: "Uno recto, rectángulo. Uno obtuso, obtusángulo.", detalle: "Si los tres son agudos: acutángulo"), .init(titulo: "Lleva dos nombres: por lados y por ángulos.", detalle: "Por ejemplo, isósceles y rectángulo")],
            errorComun: "Decir acutángulo porque tiene un ángulo agudo."),
        sigue: "Sigue: un secreto de los tres ángulos.")

    private static let rA = [Lugar(60, 266), Lugar(290, 266), Lugar(60, 110)], rB = [Lugar(110, 266), Lugar(310, 266), Lugar(40, 140)], rC = Trazo.tres(66, 266, base: 210, izquierdo: 200, derecho: 190)
    private static let rD = Trazo.conAngulos(Lugar(30, 220), base: 282, 40, 30), rE = [Lugar(96, 270), Lugar(266, 270), Lugar(96, 100)]
    private static let rF = [Lugar(130, 130), Lugar(290, 130), Lugar(130, 50)], rG = Trazo.tres(160, 258, base: 96, izquierdo: 100, derecho: 104), rH = [Lugar(180, 374), Lugar(310, 374), Lugar(116, 306)]
    private static let lC = Trazo.conAngulos(Lugar(62, 118), base: 210, 35, 35)
    private static let aD = Trazo.tres(22, 100, base: 76, izquierdo: 80, derecho: 76), aE = [Lugar(126, 100), Lugar(212, 100), Lugar(126, 34)], aF = [Lugar(262, 100), Lugar(324, 100), Lugar(230, 40)]

    // MARK: Los tres juntan 180°

    static let losTresJuntan = Leccion(
        titulo: "Los tres juntan 180°",
        saludo: "Busca una hoja y unas tijeras: hoy hay truco.",
        promesa: "Vas a descubrir algo que cumplen todos los triángulos.",
        idea: "Los tres ángulos juntos hacen 180°.",
        pasos: [
            Paso(frases: [
                Frase("Recorta un triángulo de papel y *pinta sus tres puntas*.", juntar(Trazo.figura(pA, grosor: 6), Trazo.esquinas(pA, 54, en: 0.8)).fijos, ve: "Un triángulo con sus tres puntas pintadas."),
                Frase("Ahora ~córtalas~.", [.arco(pA[0], 66, -8, 72, .rosa, grosor: 3), .arco(pA[1], 66, 118, 188, .rosa, grosor: 3, en: 0.3), .arco(pA[2], 66, 232, 314, .rosa, grosor: 3, en: 0.6)], ve: "Una línea de corte en cada punta."),
            ]),
            Paso(frases: [
                Frase("Ponlas juntas, *punta con punta*.", Trazo.juntas(pA, en: Lugar(171, 230), 110).fijos, ve: "Las tres puntas, juntas en un mismo lugar."),
                Frase("¡Hacen una línea! Y una línea mide ~180°~.", [.seg(Lugar(31, 230), Lugar(311, 230), .rosa, grosor: 7), .texto("180°", 171, 310, 60, .rosa, en: 0.4)], ve: "Abajo queda una línea recta: 180 grados."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("¿Será casualidad? Hazlo con *otro muy distinto*.", juntar(Trazo.figura(pB, grosor: 6), Trazo.esquinas(pB, 40, en: 0.8)).fijos, ve: "Un triángulo flaco, con sus puntas pintadas."),
                Frase("También ~hacen una línea~.", juntar(Trazo.juntas(pB, en: Lugar(171, 330), 90), [.seg(Lugar(51, 330), Lugar(291, 330), .rosa, grosor: 6, en: 0.9), .texto("180°", 171, 386, 44, .rosa, en: 1.1)]), ve: "Sus tres puntas juntas también hacen 180 grados."),
            ]),
            Paso(frases: [
                Frase("¿Por qué siempre? Pon *un lápiz* sobre el lado de abajo.", juntar(triLapiz, Trazo.lapiz(pC[0], 0, 130, .amarillo, en: 0.6)).fijos, ve: "Un triángulo A B C con un lápiz sobre el lado B C. Apunta a la derecha."),
                Frase("Gíralo en B: gira ~lo que mide el ángulo B~.", juntar(Trazo.lapiz(pC[0], pC[0].rumbo(a: pC[2]), 130, .rosa, en: 0.5), Trazo.giro(x: pC[0].x, y: pC[0].y, r: 84, de: 8, a: 56, .rosa)), ve: "El lápiz giró en B y ahora está sobre el lado B A."),
            ]),
            Paso(frases: [
                Frase("Llévalo hasta A y gíralo ahí. *Ya giró dos ángulos*.", juntar(triLapiz, Trazo.lapiz(pC[2].a(130, pC[2].rumbo(a: pC[1])), pC[1].rumbo(a: pC[2]), 130, .amarillo, en: 0.5), Trazo.giro(x: pC[2].x, y: pC[2].y, r: 70, de: pC[2].rumbo(a: pC[0]) + 368, a: pC[2].rumbo(a: pC[1]) + 354)).fijos, ve: "El lápiz giró en A y ahora está sobre el lado C A."),
                Frase("Bájalo a C y gíralo: ~el tercero~.", juntar(Trazo.lapiz(pC[1], 180, 130, .rosa, en: 0.5), Trazo.giro(x: pC[1].x, y: pC[1].y, r: 84, de: pC[1].rumbo(a: pC[2]) + 6, a: 172, .rosa)), ve: "El lápiz giró en C y volvió al lado de abajo. Ahora apunta a la izquierda."),
            ]),
            Paso(frases: [
                Frase("Salió mirando a la derecha y *terminó mirando a la izquierda*.", juntar(Trazo.lapiz(Lugar(100, 120), 0, 150, .amarillo), Trazo.lapiz(Lugar(250, 200), 180, 150, .rosa, en: 0.6)).fijos, ve: "Un lápiz que apunta a la derecha y otro que apunta a la izquierda."),
                Frase("Eso es *media vuelta*. Los tres giros juntan ~180°~.", [.texto("media vuelta:", 171, 290, 42, .amarillo), .texto("180°", 171, 360, 64, .rosa, en: 0.4)], ve: "Media vuelta: 180 grados."),
            ]),
            Paso(frases: [
                Frase("¿Cuáles *sí son* los ángulos de un triángulo? Tócalos.", Trazo.opciones(["80°, 80°, 80°", "50°, 60°, 70°", "90°, 60°, 40°"], x: 212, 36), ve: "Tres opciones: 80, 80 y 80; 50, 60 y 70; 90, 60 y 40 grados."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(60, 158), (60, 248), (60, 338)], correcto: 1, marca: "sí", bien: "¡Eso! 50 + 60 + 70 = 180.", casi: "Casi. Súmalos: deben juntar 180.")),
            Paso(voz: .estela, frases: [
                Frase("Un triángulo gigante, ¿junta más grados?", juntar(Trazo.figura(Trazo.conAngulos(Lugar(30, 130), base: 90, 60, 50)), Trazo.figura(Trazo.conAngulos(Lugar(50, 366), base: 250, 60, 50), .rosa, grosor: 7, en: 0.5)), ve: "Un triángulo chico y otro con la misma forma, mucho más grande."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("No. Crecen *los lados*, pero se abre igual.", juntar(conGrados(Trazo.conAngulos(Lugar(30, 130), base: 100, 60, 50), 0, 24), conGrados(Trazo.conAngulos(Lugar(50, 366), base: 250, 60, 50), 0.5, 40)).fijos, ve: "Los dos triángulos tienen los mismos ángulos: 60, 50 y 70 grados."),
                Frase("Grande, chico, flaco o de cabeza: ~siempre 180°~.", [.texto("180°", 250, 100, 60, .rosa)], ve: "Siempre 180 grados."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Suma los tres ángulos", tipo: .escribir([Cuenta("80° + 60° + 40° =", 180, "°"), Cuenta("90° + 45° + 45° =", 180, "°")]),
                      guia: "¿Qué crees que va a salir?", casi: "Casi. Suma dos y luego el otro.", bien: "Son distintos, y los dos juntan 180°."),
            Ejercicio(instruccion: "¿Cuáles pueden ser de un triángulo?", tipo: .elegir(["100°, 60°, 30°", "90°, 90°, 10°", "100°, 50°, 30°"], correcta: 2),
                      guia: "Los tres juntos deben hacer 180°.", casi: "Casi. Esos juntan 190°.", bien: "100 + 50 + 30 = 180."),
            Ejercicio(instruccion: "Un triángulo crece al doble. Sus ángulos…", tipo: .elegir(["Juntan 180°", "Juntan 360°", "Juntan 90°"], correcta: 0),
                      guia: "Crecen los lados. ¿Se abre más?", casi: "Casi. Más grande no es más abierto.", bien: "Los lados crecen; los ángulos no."),
            Ejercicio(instruccion: "En un equilátero, los tres miden igual", tipo: .escribir([Cuenta("Cada uno mide", 60, "°")]),
                      guia: "Reparte los 180° entre los tres.", casi: "Casi. Es 180 ÷ 3.", bien: "180 ÷ 3 = 60. ¡Siempre miden 60°!"),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Mi triángulo tiene ángulos de 70°, 70° y 50°.", dibujo: nil, error: "Juntan 190°, no 180°", otras: ["Tiene dos ángulos iguales", "Le falta un ángulo recto"],
                arregla: "Los de 70° están bien. ¿Y el otro?", .escribir([Cuenta("Mide", 40, "°")]), guia: "70 y 70 son 140. ¿Cuánto falta para 180?")),
                      guia: "Suma los tres y mira qué pasa.", casi: "Casi. Eso sí puede pasar. Súmalos.", bien: "¡Listo! 70 + 70 + 40 = 180."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aG), Trazo.esquinas(aG, 24), [.flecha(150, 70, 184, 70, .gis)], Trazo.juntas(aG, en: Lugar(260, 96), 46), [.seg(Lugar(200, 96), Lugar(320, 96)), .texto("180°", 260, 128, 26, .amarillo)]),
            descripcion: "Las tres puntas de un triángulo, juntas, hacen una línea de 180 grados.",
            ideas: [.init(titulo: "Los tres ángulos juntan 180°.", detalle: "50° + 60° + 70° = 180°"), .init(titulo: "Pasa en todos, grandes o chicos.", detalle: "En el equilátero, cada uno mide 60°")],
            errorComun: "Creer que uno más grande junta más grados."),
        sigue: "Sigue: con dos ángulos sacas el que falta.")

    private static let pA = Trazo.conAngulos(Lugar(40, 300), base: 262, 64, 55), pB = Trazo.conAngulos(Lugar(36, 170), base: 280, 25, 40), pC = Trazo.conAngulos(Lugar(46, 320), base: 250, 60, 50), aG = Trazo.conAngulos(Lugar(16, 104), base: 116, 64, 55)
    private static var triLapiz: [Trazo] { juntar(Trazo.figura(pC), [.letra("B", pC[0], -8, 44), .letra("C", pC[1], 8, 44), .letra("A", pC[2], 0, -18)]) }
    /// Un triángulo con sus grados adentro: 60, 50 y 70.
    private static func conGrados(_ t: [Lugar], _ inicio: Double, _ tam: Double) -> [Trazo] {
        let r = tam * 1.5
        return juntar(Trazo.figura(t, .amarillo, en: inicio), [.mideEntre("60°", t[0], t[1], t[2], r, .gis, tam * 0.7, en: inicio + 0.7), .mideEntre("50°", t[1], t[0], t[2], r * 1.15, .gis, tam * 0.7, en: inicio + 0.7), .mideEntre("70°", t[2], t[0], t[1], r, .gis, tam * 0.7, en: inicio + 0.7)])
    }

    // MARK: El ángulo que falta

    static let elAnguloQueFalta = Leccion(
        titulo: "El ángulo que falta",
        saludo: "Hoy eres detective: hay un ángulo desaparecido.",
        promesa: "Vas a sacar un ángulo sin medirlo, con los otros dos.",
        idea: "Suma los que sabes y réstalos de 180°.",
        pasos: [
            Paso(frases: [
                Frase("De este triángulo sabes dos ángulos: *70° y 60°*.", juntar(Trazo.figura(fA, grosor: 6), [.mideEntre("70°", fA[0], fA[1], fA[2], 54, .amarillo, 32, en: 0.8), .mideEntre("60°", fA[1], fA[0], fA[2], 68, .amarillo, 32, en: 1)]).fijos, ve: "Un triángulo con ángulos de 70 y 60 grados."),
                Frase("¿Cuánto mide ~el otro~?", [.mideEntre("¿?", fA[2], fA[0], fA[1], 70, .rosa, 38)], ve: "El tercer ángulo, con un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Uno: *suma los que ya sabes*. Son 130.", [Trazo.texto("70 + 60 = 130", 171, 130, 52, .amarillo)].fijos, ve: "70 más 60 es igual a 130."),
                Frase("Dos: los tres juntan 180. ~¿Cuánto falta?~ 50.", [.texto("180 - 130 = 50", 171, 230, 50, .rosa)], ve: "180 menos 130 es igual a 50."),
                Frase("El ángulo que faltaba *mide 50°*.", [.texto("50°", 171, 340, 76, .amarillo)], ve: "50 grados."),
            ]),
            Paso(frases: [
                Frase("Comprueba: *70 + 60 + 50* son 180. ¡Sí da!", juntar(Trazo.figura(fA, grosor: 6), [.mideEntre("70°", fA[0], fA[1], fA[2], 54, .gis, 32), .mideEntre("60°", fA[1], fA[0], fA[2], 68, .gis, 32), .mideEntre("50°", fA[2], fA[0], fA[1], 80, .rosa, 32, en: 0.3), .texto("70 + 60 + 50 = 180", 171, 374, 34, .amarillo, en: 0.7)]), ve: "El triángulo con sus tres ángulos. 70 más 60 más 50 es igual a 180."),
            ]),
            Paso(frases: [
                Frase("En un triángulo rectángulo ya sabes uno: *90°*.", juntar(Trazo.figura(fB, grosor: 6), [.cuadrito(fB[0], 28, en: 0.7), .texto("90°", 108, 206, 30, .amarillo, en: 0.9), .mideEntre("35°", fB[1], fB[0], fB[2], 82, .gis, 28, en: 0.9)]).fijos, ve: "Un triángulo rectángulo con otro ángulo de 35 grados."),
                Frase("Los otros dos ~juntan los otros 90~: son complementarios.", [.texto("90 - 35 = 55", 171, 320, 46, .rosa), .mideEntre("55°", fB[2], fB[0], fB[1], 62, .rosa, 28, en: 0.5)], ve: "90 menos 35 es igual a 55. El otro mide 55 grados."),
            ]),
            Paso(frases: [
                Frase("En un isósceles, *los dos de la base* miden igual.", juntar(Trazo.figura(fC, grosor: 6), Trazo.rayitas(fC[0], fC[2], 1, .gis, en: 0.7), Trazo.rayitas(fC[1], fC[2], 1, .gis, en: 0.7), [.mideEntre("40°", fC[2], fC[0], fC[1], 80, .gis, 28, en: 0.8), .entre(fC[0], fC[1], fC[2], 32, .amarillo, en: 1), .entre(fC[1], fC[0], fC[2], 32, .amarillo, en: 1)]).fijos, ve: "Un triángulo isósceles. El ángulo de arriba mide 40 grados."),
                Frase("180 menos 40 son 140. ~Entre los dos~: 70 cada uno.", [.texto("180 - 40 = 140", 171, 340, 38, .rosa), .texto("140 ÷ 2 = 70", 171, 388, 38, .rosa, en: 0.4)], ve: "180 menos 40 son 140. 140 entre 2 son 70."),
            ]),
            Paso(frases: [
                Frase("Si te lo piden con 𝒙, *es una ecuación*.", juntar(Trazo.figura(fD), [.mideEntre("80°", fD[0], fD[1], fD[2], 44, .gis, 26, en: 0.6), .mideEntre("30°", fD[1], fD[0], fD[2], 84, .gis, 26, en: 0.6), .mideEntre("𝒙", fD[2], fD[0], fD[1], 44, .amarillo, 34, en: 0.8), .texto("𝒙 + 80 + 30 = 180", 171, 270, 38, .amarillo, en: 1)]).fijos, ve: "Un triángulo con ángulos de x, 80 y 30 grados. x más 80 más 30 es igual a 180."),
                Frase("80 y 30 son 110. Los quitas de los dos lados: ~𝒙 = 70~.", [.texto("𝒙 + 110 = 180", 171, 322, 38, .gis), .texto("𝒙 = 70", 171, 380, 46, .rosa, en: 0.4)], ve: "x más 110 es igual a 180. x es igual a 70."),
            ]),
            Paso(frases: [
                Frase("Dos miden 100° y 30°. ¿Y *el otro*? Tócalo.", juntar([.texto("100 + 30 + ▢ = 180", 171, 74, 36, .amarillo)], Trazo.opciones(["130°", "70°", "50°"])), ve: "100 más 30 más cuánto es 180. Las opciones son 130, 70 y 50 grados."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(90, 154), (90, 244), (90, 334)], correcto: 2, marca: "sí", bien: "¡Eso! 100 + 30 = 130, y faltan 50.", casi: "Casi. Suma los dos y réstalos de 180.")),
            Paso(voz: .estela, frases: [
                Frase("De este isósceles solo sé uno de abajo: 50°. ¿Ya con eso?", juntar(Trazo.figura(fE, grosor: 6), Trazo.rayitas(fE[0], fE[2], 1, .gis, en: 0.6), Trazo.rayitas(fE[1], fE[2], 1, .gis, en: 0.6), [.mideEntre("50°", fE[0], fE[1], fE[2], 66, .rosa, 32, en: 0.8)]), ve: "Un triángulo isósceles. Un ángulo de la base mide 50 grados."),
            ], cara: .piensa, pose: .barbilla, boton: "¡Sí se puede!"),
            Paso(frases: [
                Frase("¡Sí! El otro de la base *también mide 50°*.", juntar(Trazo.figura(fE, grosor: 6), Trazo.rayitas(fE[0], fE[2], 1, .gis), Trazo.rayitas(fE[1], fE[2], 1, .gis), [.mideEntre("50°", fE[0], fE[1], fE[2], 66, .gis, 32), .mideEntre("50°", fE[1], fE[0], fE[2], 72, .amarillo, 32, en: 0.4)]).fijos, ve: "El otro ángulo de la base también mide 50 grados."),
                Frase("Y arriba queda lo que falta: ~180 menos 100, 80°~.", [.mideEntre("80°", fE[2], fE[0], fE[1], 52, .rosa, 32), .texto("180 - 100 = 80", 171, 360, 42, .rosa, en: 0.4)], ve: "180 menos 100 es igual a 80 grados."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánto mide el que falta?", tipo: .mira(falta(Trazo.conAngulos(Lugar(80, 138), base: 164, 50, 65), "50°", "65°", "¿?", ve: "Un triángulo con ángulos de 50 y 65 grados. Falta el de arriba."), .escribir([Cuenta("50 + 65 =", 115), Cuenta("180 − 115 =", 65)])),
                      guia: "Primero suma los dos que ya sabes.", casi: "Casi. Suma los dos y luego réstalos de 180.", bien: "Mide 65°. ¡Hay dos iguales: es isósceles!"),
            Ejercicio(instruccion: "Este es rectángulo. ¿Cuánto mide el otro?", tipo: .mira(Lamina(juntar(Trazo.figura(lD), [.cuadrito(lD[0], 18), .mideEntre("28°", lD[1], lD[0], lD[2], 70, .gis, 22), .mideEntre("¿?", lD[2], lD[0], lD[1], 34, .rosa, 26)]), ve: "Un triángulo rectángulo con un ángulo de 28 grados. Falta el otro."), .escribir([Cuenta("Mide", 62, "°")])),
                      guia: "El cuadrito también es un ángulo: 90°.", casi: "Casi. Entre los dos que no son rectos juntan 90°.", bien: "90 − 28 = 62."),
            Ejercicio(instruccion: "El de arriba mide 36°. ¿Y los de la base?", tipo: .mira(Lamina(juntar(Trazo.figura(lE), Trazo.rayitas(lE[0], lE[2]), Trazo.rayitas(lE[1], lE[2]), [.mideEntre("36°", lE[2], lE[0], lE[1], 86, .gis, 21), .entre(lE[0], lE[1], lE[2], 20, .rosa), .entre(lE[1], lE[0], lE[2], 20, .rosa)]), ve: "Un triángulo isósceles. El ángulo de arriba mide 36 grados."), .escribir([Cuenta("Cada uno mide", 72, "°")])),
                      guia: "Quita los 36 y reparte lo que queda.", casi: "Casi. 180 − 36 = 144, y eso va entre dos.", bien: "144 ÷ 2 = 72 cada uno."),
            Ejercicio(instruccion: "Resuelve 𝒙 + 45 + 75 = 180", tipo: .escribir([Cuenta("𝒙 =", 60)]),
                      guia: "Junta primero los números.", casi: "Casi. 45 y 75 son 120.", bien: "60 + 45 + 75 = 180. ¡Sí da!"),
            Ejercicio(instruccion: "Isósceles: uno de la base mide 40°", tipo: .escribir([Cuenta("El otro de la base:", 40, "°"), Cuenta("El de arriba:", 100, "°")]),
                      guia: "Los dos de la base miden igual.", casi: "Casi. Suma los de la base y réstalos de 180.", bien: "¡Listo! 40 + 40 + 100 = 180. Y es obtusángulo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(aH), [.mideEntre("70°", aH[0], aH[1], aH[2], 29, .gis, 17), .mideEntre("60°", aH[1], aH[0], aH[2], 34, .gis, 17), .mideEntre("¿?", aH[2], aH[0], aH[1], 38, .rosa, 22), .texto("70 + 60 = 130", 244, 52, 25, .amarillo), .texto("180 - 130 = 50", 244, 96, 25, .rosa)]),
            descripcion: "Un triángulo con ángulos de 70 y 60 grados. El que falta mide 50.",
            ideas: [.init(titulo: "Suma los que sabes y réstalos de 180°.", detalle: "70 + 60 = 130, y 180 − 130 = 50"), .init(titulo: "En el isósceles basta con uno.", detalle: "Los dos de la base miden igual")],
            errorComun: "Quedarte en la suma: 130 es lo que ya sabías."),
        sigue: "Sigue: trazarlo con regla y compás.")

    private static let fA = Trazo.conAngulos(Lugar(50, 310), base: 240, 70, 60), fB = [Lugar(60, 240), Lugar(300, 240), Lugar(60, 72)], fC = Trazo.conAngulos(Lugar(96, 290), base: 150, 70, 70), fD = Trazo.conAngulos(Lugar(50, 210), base: 250, 80, 30), fE = Trazo.conAngulos(Lugar(46, 290), base: 250, 50, 50)
    private static let lD = [Lugar(70, 128), Lugar(270, 128), Lugar(70, 21.7)], lE = Trazo.conAngulos(Lugar(126, 138), base: 80, 72, 72), aH = Trazo.conAngulos(Lugar(20, 122), base: 108, 70, 60)
    /// Un triángulo con lo que se sabe de cada ángulo: izquierdo, derecho y el de arriba.
    private static func falta(_ t: [Lugar], _ izquierdo: String, _ derecho: String, _ arriba: String, ve: String) -> Lamina {
        Lamina(juntar(Trazo.figura(t), [.mideEntre(izquierdo, t[0], t[1], t[2], 42, .gis, 24), .mideEntre(derecho, t[1], t[0], t[2], 42, .gis, 24), .mideEntre(arriba, t[2], t[0], t[1], 40, .rosa, 28)]), ve: ve)
    }
}
