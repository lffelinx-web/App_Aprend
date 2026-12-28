import Foundation

// Fracciones y decimales, clases 1 a 4.
extension Leccion {
    static let queEsUnaFraccion = Leccion(
        titulo: "¿Qué es una fracción?",
        saludo: "¡Hola! Hoy vamos a repartir chocolate de forma justa.",
        promesa: "Vas a aprender qué dice cada número de una fracción.",
        idea: "Abajo, las partes; arriba, las que tomas.",
        pasos: [
            Paso(frases: [
                Frase("Hay *una sola barra* de chocolate.", Trazo.barra(x: 41, y: 70, ancho: 260, alto: 90, partes: 1, llenas: 0).fijos, ve: "Una barra de chocolate."),
                Frase("Y son ~4 amigos~. ¿Cómo la reparten para que sea justo?", (0..<4).flatMap { amigo(x: 66 + Double($0) * 70, y: 280, en: Double($0) * 0.4) }, ve: "Cuatro caritas."),
            ]),
            Paso(frases: [
                Frase("La parto en *4 pedazos iguales*. Si no son iguales, no es justo.", juntar(
                    Trazo.barra(x: 41, y: 150, ancho: 260, alto: 90, partes: 4, llenas: 0),
                    (0..<4).map { .texto("\($0 + 1)", 74 + Double($0) * 65, 206, 38, .amarillo, en: 0.8 + Double($0) * 0.35) }), ve: "La barra partida en 4 partes iguales."),
            ]),
            Paso(frases: [
                Frase("A cada quien le toca *1 de las 4* partes.", Trazo.barra(x: 41, y: 60, ancho: 260, alto: 80, partes: 4, llenas: 1).fijos, ve: "La barra con una de sus cuatro partes pintada."),
                Frase("Se escribe con dos números y *una raya* en medio.", juntar(
                    Trazo.fraccion(1, 4, x: 100, y: 270, 80, .amarillo), [.texto("«un cuarto»", 238, 284, 38, en: 0.9)]), ve: "1/4. Se lee «un cuarto»."),
            ]),
            Paso(frases: [
                Frase("El de ~abajo~ dice en cuántas partes partí.", juntar(
                    [.texto("3", 74, 112, 90, .tenue), Trazo.linea("M36 130H112", dura: 0.2).comoFijo, .texto("4", 74, 203.8, 90, .rosa, en: 0.2),
                     .flecha(202, 180, 118, 180, .rosa, en: 0.6), .texto("partí en 4", 268, 190, 28, .rosa, en: 0.9), .texto("(denominador)", 256, 220, 24, .rosa, en: 1.1)],
                    Trazo.barra(x: 41, y: 290, ancho: 260, alto: 70, partes: 4, llenas: 0, en: 1.4).fijos,
                    (0..<4).map { .texto("\($0 + 1)", 74 + Double($0) * 65, 337, 34, .rosa, en: 2 + Double($0) * 0.25) }), ve: "En 3/4, el 4 es el denominador: partí en 4. Abajo, una barra con 4 partes."),
                Frase("El de *arriba* dice cuántas tomo.", juntar(
                    [.texto("3", 74, 112, 90, .amarillo), .flecha(202, 88, 118, 88, en: 0.4), .texto("tomo 3", 270, 98, 32, .amarillo, en: 0.7), .texto("(numerador)", 256, 128, 24, .amarillo, en: 0.9)],
                    Trazo.barra(x: 41, y: 290, ancho: 260, alto: 70, partes: 4, llenas: 3, en: 0.8)), ve: "El 3 es el numerador: tomo 3. En la barra hay 3 partes pintadas."),
            ]),
            Paso(frases: [
                Frase("¿Cuál barra muestra *2/3*? Tócala.", juntar(
                    Trazo.barra(x: 24, y: 50, ancho: 220, alto: 62, partes: 4, llenas: 2),
                    Trazo.barra(x: 24, y: 172, ancho: 220, alto: 62, partes: 3, llenas: 1, en: 0.3),
                    Trazo.barra(x: 24, y: 294, ancho: 220, alto: 62, partes: 3, llenas: 2, en: 0.6)), ve: "Tres barras: 2 de 4 partes, 1 de 3 partes y 2 de 3 partes."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(296, 81), (296, 203), (296, 325)], correcto: 2, marca: "2/3",
                              bien: "¡Eso! Está partida en 3 y hay 2 pintadas.", casi: "Casi. Primero busca las partidas en 3; luego, 2 pintadas.")),
            Paso(voz: .vale, frases: [
                Frase("Si parto en 4 pedazos distintos y tomo uno, ¿también es un cuarto?",
                      [.linea("M41 150h260v90h-260z"), .linea("M170 150v90M222 150v90M254 150v90", en: 0.6), Trazo(forma: .relleno("M44 153h123v84h-123z"), tinta: .rosa, inicio: 1.2)], ve: "Una barra partida en 4 pedazos de distinto tamaño, con el más grande pintado."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("No, porque estos pedazos ~no son iguales~.",
                      [.linea("M41 80h260v70h-260z"), .linea("M170 80v70M222 80v70M254 80v70", en: 0.3), .linea("M30 68L312 162M312 68L30 162", .rosa, grosor: 6, en: 0.9)], ve: "La barra desigual, tachada."),
                Frase("Para hablar de un cuarto, los 4 deben ser *del mismo tamaño*.", Trazo.barra(x: 41, y: 260, ancho: 260, alto: 70, partes: 4, llenas: 1), ve: "Una barra con 4 partes iguales y una pintada."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 3/4 de la jarra", tipo: .jarra(Jarra(partes: 4, meta: 3)),
                      guia: "Toca las partes de la jarra para llenarlas.", casi: "Casi. El número de arriba dice cuántas partes llenas.", bien: "3/4: partida en 4, con 3 partes llenas."),
            Ejercicio(instruccion: "Parte la jarra y llena 2/5", tipo: .jarra(Jarra(libreDesde: 3, meta: 2, de: 5)),
                      guia: "Primero elige en cuántas partes la partes.", casi: "Casi. El de abajo dice en cuántas partes: 5.", bien: "2/5: partida en 5, con 2 partes llenas."),
            Ejercicio(instruccion: "Comes 3 de 8 rebanadas. ¿Qué fracción es?", tipo: .elegir(["8/3", "3/8", "3/5"], correcta: 1),
                      guia: "Abajo, el total de rebanadas. Arriba, las que comiste.", casi: "Casi. Abajo va el total de rebanadas.", bien: "Comiste 3/8: 3 de 8 rebanadas."),
            Ejercicio(instruccion: "Llena la jarra completa con tercios", tipo: .jarra(Jarra(partes: 3, meta: 3)),
                      guia: "Los tercios son 3 partes iguales. ¿Cuántas la llenan?", casi: "Casi. Todavía queda espacio vacío.", bien: "3/3 = 1. Todas las partes hacen un entero."),
            Ejercicio(instruccion: "Completa la fracción", tipo: .escribir([Cuenta("4 de 7 partes = 4/", 7), Cuenta("5 de 6 partes =", 5, "/6"), Cuenta("1 entero = 9/", 9)]),
                      guia: "Arriba las que tomas, abajo el total de partes.", casi: "Casi. Fíjate si falta el de arriba o el de abajo.", bien: "¡Listo! Ya sabes leer y escribir fracciones."),
        ],
        apunte: Apunte(
            trazos: juntar(
                    Trazo.fraccion(3, 4, x: 40, y: 68, 54),
                    [.texto("tomo 3", 104, 54, 26, .amarillo, ancla: .inicio), .texto("partí en 4", 96, 106, 25, .rosa, ancla: .inicio)],
                    Trazo.barra(x: 214, y: 40, ancho: 106, alto: 58, partes: 4, llenas: 3)),
            descripcion: "Tres cuartos: partí en 4 y tomo 3.",
            ideas: [.init(titulo: "Abajo, las partes; arriba, las que tomas.", detalle: "3/4 se lee «tres cuartos»"), .init(titulo: "Todas las partes hacen un entero.", detalle: "4/4 = 1")],
            errorComun: "Contar partes que no son del mismo tamaño."),
        sigue: "Sigue: ¿qué es más, un tercio o un cuarto?")

    static let cualEsMasGrande = Leccion(
        titulo: "¿Cuál es más grande?",
        saludo: "Hoy vas a descubrir por qué el 4 puede perder contra el 3.",
        promesa: "Vas a comparar fracciones y a encontrar las que valen lo mismo.",
        idea: "Más partes, pedazos más chicos.",
        pasos: [
            Paso(frases: [
                Frase("Del mismo chocolate, ¿prefieres *un tercio* o ~un cuarto~?", juntar(
                    Trazo.fraccion(1, 3, x: 86, y: 200, 100, .amarillo), [.texto("o", 171, 212, 44, en: 0.6)], Trazo.fraccion(1, 4, x: 256, y: 200, 100, .rosa, en: 0.8)), ve: "1/3 o 1/4."),
            ]),
            Paso(frases: [
                Frase("Con *3 partes*, cada pedazo es más grande que con ~4~.", juntar(
                    Trazo.barra(x: 24, y: 50, ancho: 240, alto: 66, partes: 3, llenas: 1), [.texto("1/3", 304, 94, 36, .amarillo, en: 0.9)],
                    Trazo.barra(x: 24, y: 160, ancho: 240, alto: 66, partes: 4, llenas: 1, .rosa, en: 1.3), [.texto("1/4", 304, 204, 36, .rosa, en: 2.2)]).fijos, ve: "Dos barras iguales. El pedazo de 1/3 es más largo que el de 1/4."),
                Frase("Más partes, pedazos más chicos. Por eso gana *un tercio*.", [.texto("1/3 > 1/4", 171, 334, 66)], ve: "1/3 es mayor que 1/4."),
            ]),
            Paso(frases: [
                Frase("Mitades, cuartos y octavos. Fíjate *hasta dónde llegan*.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 66, partes: 2, llenas: 1), [.texto("1/2", 304, 104, 34, en: 0.7)],
                    Trazo.barra(x: 24, y: 170, ancho: 240, alto: 66, partes: 4, llenas: 2, en: 0.9), [.texto("2/4", 304, 214, 34, en: 1.6)],
                    Trazo.barra(x: 24, y: 280, ancho: 240, alto: 66, partes: 8, llenas: 4, en: 1.8), [.texto("4/8", 304, 324, 34, en: 2.5)]).fijos, ve: "Tres barras pintadas a la mitad: 1/2, 2/4 y 4/8."),
                Frase("¡Las tres llegan ~al mismo lugar~! Valen lo mismo.", [.linea("M144 36V372", .rosa, grosor: 6)], ve: "Una línea une el final de las tres."),
            ]),
            Paso(frases: [
                Frase("Si multiplicas ~abajo~ por 4, hay más partes, pero más chicas.", juntar(
                    juntar(Trazo.fraccion(1, 2, x: 76, y: 190, 90), [.texto("=", 171, 204, 50, en: 0.6), .linea("M226 190H302", en: 0.7, dura: 0.2)]).fijos,
                    [.linea("M108 276Q171 326 232 276M236 294l-4-18-14 12", .rosa, en: 1), .texto("× 4", 171, 346, 36, .rosa, en: 1.4), .texto("8", 264, 263.8, 90, .rosa, en: 1.9)]), ve: "1/2 es igual a una fracción con 8 abajo: 2 por 4."),
                Frase("Entonces multiplica *igual arriba* y sigue valiendo lo mismo.",
                      [.linea("M108 116Q171 66 232 116M218 104l14 12 4-18", .amarillo), .texto("× 4", 171, 74, 36, .amarillo, en: 0.4), .texto("4", 264, 172, 90, .amarillo, en: 0.9)], ve: "Arriba, 1 por 4 es 4. 1/2 es igual a 4/8."),
            ]),
            Paso(frases: [
                Frase("¿Cuál barra vale lo mismo que ~1/2~? Tócala.", juntar(
                    Trazo.barra(x: 24, y: 24, ancho: 220, alto: 54, partes: 2, llenas: 1, .rosa), [.texto("1/2", 296, 62, 34, .rosa, en: 0.6)],
                    Trazo.barra(x: 24, y: 122, ancho: 220, alto: 54, partes: 6, llenas: 2, en: 0.4),
                    Trazo.barra(x: 24, y: 214, ancho: 220, alto: 54, partes: 6, llenas: 3, en: 0.6),
                    Trazo.barra(x: 24, y: 306, ancho: 220, alto: 54, partes: 6, llenas: 4, en: 0.8)), ve: "Arriba, 1/2. Abajo, tres barras: 2/6, 3/6 y 4/6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(296, 149), (296, 241), (296, 333)], correcto: 1, marca: "3/6",
                              bien: "¡Eso! Tres sextos llegan justo a la mitad.", casi: "Casi. Busca la que termina donde termina 1/2.")),
            Paso(voz: .vale, frases: [
                Frase("1/8 es mayor que 1/4, ¿no? Porque 8 es más que 4.", juntar(
                    Trazo.fraccion(1, 8, x: 86, y: 200, 100), [.texto("o", 171, 212, 44, en: 0.6)], Trazo.fraccion(1, 4, x: 256, y: 200, 100, en: 0.8)), ve: "1/8 o 1/4."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("Es al revés: entre más pedazos cortas, ~más chicos~ salen.", juntar(
                    Trazo.barra(x: 24, y: 50, ancho: 240, alto: 66, partes: 4, llenas: 1), [.texto("1/4", 304, 94, 36, .amarillo, en: 0.9)],
                    Trazo.barra(x: 24, y: 160, ancho: 240, alto: 66, partes: 8, llenas: 1, .rosa, en: 1.3), [.texto("1/8", 304, 204, 36, .rosa, en: 2.2)]).fijos, ve: "Dos barras iguales. El pedazo de 1/4 es más largo que el de 1/8."),
                Frase("Por eso *un cuarto* es mayor.", [.texto("1/4 > 1/8", 171, 334, 66)], ve: "1/4 es mayor que 1/8."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 1/2 de la jarra", tipo: .jarra(Jarra(partes: 6, meta: 3)),
                      guia: "Está partida en 6. ¿Cuántas partes son la mitad?", casi: "Casi. La mitad de 6 partes son 3.", bien: "3/6 = 1/2. El mismo nivel con otro nombre."),
            Ejercicio(instruccion: "Llena la mitad sin usar 2 partes", tipo: .jarra(Jarra(libreDesde: 3, meta: 1, de: 2, exacta: false, evita: 2)),
                      guia: "Cambia el número de partes hasta que se pueda.", casi: "Casi. ¿Con cuántas partes puedes llenar justo la mitad?", bien: "¡Eso! Es otra fracción que vale 1/2."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(1, entre: 5), .init(1, entre: 2)), Par(.init(3, entre: 4), .init(1, entre: 4)), Par(.init(2, entre: 4), .init(1, entre: 2))]),
                      guia: "Imagina las barras: ¿cuál llega más lejos?", casi: "Casi. Fíjate en el tamaño de cada pedazo.", bien: "¡Muy bien! La última era un empate."),
            Ejercicio(instruccion: "Ordénalas de menor a mayor", tipo: .ordenar([.init(1, entre: 3), .init(1, entre: 10), .init(1, entre: 2), .init(1, entre: 6)]),
                      guia: "Todas toman 1 pedazo. ¿Cuál es el más chico?", casi: "Casi. El pedazo más chico es el que tiene más partes.", bien: "1/10, 1/6, 1/3 y 1/2: menos partes, más grande."),
            Ejercicio(instruccion: "Escribe el número que falta", tipo: .escribir([Cuenta("1/2 =", 4, "/8"), Cuenta("1/3 =", 2, "/6"), Cuenta("3/4 =", 6, "/8")]),
                      guia: "¿Por cuánto se multiplicó abajo? Haz lo mismo arriba.", casi: "Casi. Multiplica arriba por lo mismo que abajo.", bien: "¡Listo! Ya encuentras fracciones iguales."),
        ],
        apunte: Apunte(
            trazos: juntar(
                    Trazo.barra(x: 14, y: 14, ancho: 230, alto: 30, partes: 2, llenas: 1),
                    Trazo.barra(x: 14, y: 54, ancho: 230, alto: 30, partes: 4, llenas: 2),
                    Trazo.barra(x: 14, y: 94, ancho: 230, alto: 30, partes: 8, llenas: 4),
                    [.texto("1/2", 288, 40, 28), .texto("= 2/4", 284, 80, 28), .texto("= 4/8", 284, 120, 28)]),
            descripcion: "Un medio, dos cuartos y cuatro octavos valen lo mismo.",
            ideas: [.init(titulo: "Más partes, pedazos más chicos.", detalle: "1/3 > 1/4"), .init(titulo: "Multiplica igual arriba y abajo.", detalle: "1/2 = 4/8")],
            errorComun: "Pensar que 1/8 es mayor que 1/4 porque 8 es mayor que 4."),
        sigue: "Sigue: ¿por qué 3/4 es lo mismo que 0.75?")

    static let deFraccionADecimal = Leccion(
        titulo: "De fracción a decimal",
        saludo: "Hoy vas a ver qué significa la rayita de las fracciones.",
        promesa: "Vas a convertir cualquier fracción en un número con punto.",
        idea: "La raya de la fracción es una división.",
        pasos: [
            Paso(frases: [
                Frase("La receta pide *3/4 de litro*.", Trazo.fraccion(3, 4, x: 126, y: 210, 80, .amarillo).fijos, ve: "3/4."),
                Frase("Pero la jarra solo trae ~decimales~. ¿Hasta dónde la llenas?",
                      [.linea("M50 60V340Q50 356 66 356H186Q202 356 202 340V60", grosor: 6, dura: 1), .linea("M202 60H222", .rosa, en: 0.8, dura: 0.2), .linea("M202 208H222", .rosa, en: 0.9, dura: 0.2), .linea("M202 356H222", .rosa, en: 1, dura: 0.2),
                       .texto("1", 234, 72, 36, .rosa, ancla: .inicio, en: 1.1), .texto("0.5", 234, 220, 36, .rosa, ancla: .inicio, en: 1.2), .texto("0", 234, 368, 36, .rosa, ancla: .inicio, en: 1.3)], ve: "Una jarra con marcas en 0, 0.5 y 1."),
            ]),
            Paso(frases: [
                Frase("*La raya* de una fracción quiere decir dividir.", juntar(
                    Trazo.fraccion(3, 4, x: 76, y: 210, 100), [.linea("M34 210H118", .amarillo, grosor: 8, en: 0.8, dura: 0.3), .texto("=", 160, 226, 56, en: 1.3), .texto("3 ÷ 4", 254, 228, 64, .amarillo, en: 1.6)]), ve: "3/4 es igual a 3 ÷ 4."),
            ]),
            Paso(frases: [
                Frase("3 no alcanza para 4. Lo cambio por *30 décimos*.",
                      [.texto("3 ÷ 4", 171, 80, 56), .texto("3 = 30 décimos", 171, 150, 40, .amarillo, en: 0.9)], ve: "3 ÷ 4. 3 es igual a 30 décimos."),
                Frase("Ahora sí: tocan *7* a cada quien y ~sobran 2~.",
                      [.texto("30 ÷ 4 = 7", 171, 226, 52, .amarillo), .texto("sobran 2", 171, 272, 34, .rosa, en: 0.9)], ve: "30 ÷ 4 = 7 y sobran 2."),
                Frase("Esos 7 décimos van justo *después del punto*.", [.texto("0.7", 171, 366, 76, .amarillo)], ve: "0.7."),
            ]),
            Paso(frases: [
                Frase("Parto otra vez los ~2 que sobraron~: son 20 centésimos.",
                      [.texto("2 décimos", 171, 80, 40, .rosa), .texto("= 20 centésimos", 171, 134, 40, en: 0.8)], ve: "2 décimos es igual a 20 centésimos."),
                Frase("Tocan *5* a cada quien, y ya no sobra nada.",
                      [.texto("20 ÷ 4 = 5", 171, 216, 52, .amarillo), .texto("sobra 0", 171, 262, 34, en: 0.9)], ve: "20 ÷ 4 = 5 y sobra 0."),
                Frase("El 5 va después del 7. ¡Ya tienes *el decimal*!", [.texto("3/4 = 0.75", 171, 362, 62, .amarillo)], ve: "3/4 = 0.75."),
            ]),
            Paso(frases: [
                Frase("¿Dónde queda *1/2* en esta regla del 0 al 1? Toca el lugar.", juntar(
                    [.linea("M130 40V370")],
                    (0...10).map { .linea("M\($0 % 10 == 0 ? 112 : 120) \(370 - $0 * 33)h\($0 % 10 == 0 ? 36 : 20)", grosor: $0 % 10 == 0 ? 6 : 4, en: 0.3 + Double($0) * 0.05, dura: 0.2) },
                    [.texto("1", 96, 52, 38, .amarillo, ancla: .fin, en: 0.8), .texto("0", 96, 382, 38, .amarillo, ancla: .fin, en: 0.3), .texto("1/2", 260, 200, 60, .amarillo, en: 1.1), .texto("= 1 ÷ 2", 260, 250, 36, en: 1.5)]), ve: "1/2 = 1 ÷ 2. Una regla del 0 al 1 con diez rayas y tres lugares para tocar."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(130, 106), (130, 205), (130, 304)], correcto: 1, marca: "0.5",
                              bien: "¡Eso! 1 entre 2 es 0.5: justo a la mitad.", casi: "Casi. Un medio está a la mitad entre 0 y 1.")),
            Paso(voz: .vale, frases: [
                Frase("Entonces 1/3 es 0.3, ¿verdad? Porque 10 entre 3 da 3.", [.texto("10 ÷ 3 = 3", 171, 150, 56), .texto("1/3 = 0.3", 171, 270, 64, .rosa, en: 0.9)], ve: "10 ÷ 3 = 3. 1/3 = 0.3."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("Casi. Pero ~siempre sobra 1~, y hay que volver a repartir.",
                      [.texto("10 ÷ 3 = 3", 112, 80, 40), .texto("sobra 1", 278, 80, 32, .rosa, en: 0.4), .texto("10 ÷ 3 = 3", 112, 134, 40, en: 1), .texto("sobra 1", 278, 134, 32, .rosa, en: 1.4), .texto("10 ÷ 3 = 3", 112, 188, 40, en: 2), .texto("sobra 1", 278, 188, 32, .rosa, en: 2.4)], ve: "Tres veces: 10 ÷ 3 = 3 y sobra 1."),
                Frase("El 3 se repite y *nunca termina*. Por eso los tres puntos.", [.texto("0.333…", 171, 320, 84, .amarillo)], ve: "0.333…"),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 3/5 y lee la regla", tipo: .jarra(Jarra(partes: 5, meta: 3, regla: true)),
                      guia: "Llena la jarra y fíjate qué decimal marca.", casi: "Casi. Son 3 partes de las 5.", bien: "3/5 = 3 ÷ 5 = 0.6. Es el mismo nivel."),
            Ejercicio(instruccion: "¿Qué división es 5/8?", tipo: .elegir(["8 ÷ 5", "5 × 8", "5 ÷ 8"], correcta: 2),
                      guia: "La raya divide: el de arriba entre el de abajo.", casi: "Casi. Se empieza por el número de arriba.", bien: "5/8 = 5 ÷ 8 = 0.625."),
            Ejercicio(instruccion: "Ordénalos de menor a mayor", tipo: .ordenar([.init(1, entre: 2), .init(decimal: 0.2), .init(3, entre: 4), .init(decimal: 0.6)]),
                      guia: "Pásalos todos a decimal en tu mente.", casi: "Casi. Recuerda: 1/2 es 0.5 y 3/4 es 0.75.", bien: "0.2, 1/2, 0.6 y 3/4."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(1, entre: 4), .init(decimal: 0.4)), Par(.init(1, entre: 3), .init(decimal: 0.3)), Par(.init(1, entre: 2), .init(decimal: 0.5))]),
                      guia: "Convierte la fracción y compara.", casi: "Casi. 1/4 es 0.25 y 1/3 es 0.333…", bien: "¡Muy bien! 1/3 le gana a 0.3 por poquito."),
            Ejercicio(instruccion: "Escribe el decimal", tipo: .escribir([Cuenta("1/4 =", decimal: 0.25), Cuenta("2/5 =", decimal: 0.4), Cuenta("7/10 =", decimal: 0.7)]),
                      guia: "Divide el de arriba entre el de abajo.", casi: "Casi. Cambia el número de arriba por décimos.", bien: "¡Listo! Ya pasas de fracción a decimal."),
        ],
        apunte: Apunte(
            trazos: [.texto("1/2 = 0.5", 88, 44, 32), .texto("1/4 = 0.25", 88, 86, 32), .texto("3/4 = 0.75", 88, 128, 32), .linea("M176 16V128", .rosa), .texto("1/5 = 0.2", 256, 44, 32), .texto("1/10 = 0.1", 256, 86, 32), .texto("1/3 = 0.333…", 256, 128, 28, .amarillo)],
            descripcion: "Tabla: 1/2 es 0.5, 1/4 es 0.25, 3/4 es 0.75, 1/5 es 0.2, 1/10 es 0.1 y 1/3 es 0.333…",
            ideas: [.init(titulo: "La raya de la fracción es una división.", detalle: "3/4 = 3 ÷ 4 = 0.75"), .init(titulo: "Hay decimales que nunca terminan.", detalle: "1/3 = 0.333…")],
            errorComun: "Juntar los números: 1/4 no es 1.4."),
        sigue: "Sigue: el camino de regreso, de decimal a fracción.")

    static let deDecimalAFraccion = Leccion(
        titulo: "De decimal a fracción",
        saludo: "Hoy hacemos el camino de regreso.",
        promesa: "Vas a leer un decimal y a escribirlo como fracción.",
        idea: "El lugar del decimal dice las partes.",
        pasos: [
            Paso(frases: [
                Frase("La báscula marca *0.5 kilos* de queso.",
                      [Trazo.linea("M70 160H272L292 260H50z", grosor: 5, dura: 0.8), .linea("M100 160Q100 90 171 90Q242 90 242 160", en: 0.6), .texto("queso", 171, 142, 32, en: 1), .texto("0.5 kg", 171, 228, 48, .amarillo, en: 1.4)].fijos, ve: "Una báscula con queso marca 0.5 kilos."),
                Frase("Pero la receta usa ~fracciones~. ¿Cuánto es?", [.texto("0.5 =", 128, 354, 56), .linea("M214 338H284", .rosa, en: 0.5, dura: 0.3), .texto("?", 249, 326, 44, .rosa, en: 0.7), .texto("?", 249, 380, 44, .rosa, en: 0.7)], ve: "0.5 es igual a una fracción que falta."),
            ]),
            Paso(frases: [
                Frase("El primer lugar *después del punto* tiene nombre.", [Trazo.texto("0.5", 171, 120, 100).comoFijo, .linea("M184 136H238", .amarillo, grosor: 5, en: 0.8, dura: 0.3), .texto("décimos", 212, 178, 38, .amarillo, en: 1.1)], ve: "En 0.5, el 5 está en el lugar de los décimos."),
                Frase("Es el entero partido en 10. Aquí tomas ~5~.", Trazo.barra(x: 31, y: 260, ancho: 280, alto: 70, partes: 10, llenas: 5, .rosa), ve: "Una barra de 10 partes con 5 pintadas."),
            ]),
            Paso(frases: [
                Frase("0.5 son *5 de 10* partes.", juntar(
                    juntar([.texto("0.5  =", 70, 150, 50)], Trazo.fraccion(5, 10, x: 178, y: 136, 64, .amarillo, en: 0.6)).fijos,
                    Trazo.barra(x: 31, y: 250, ancho: 280, alto: 46, partes: 10, llenas: 5, en: 1.4).fijos), ve: "0.5 = 5/10. Una barra de 10 partes con 5 pintadas."),
                Frase("5 es la mitad de 10. Así que también es ~un medio~.", juntar(
                    [.texto("=", 246, 150, 50)], Trazo.fraccion(1, 2, x: 292, y: 136, 64, .rosa, en: 0.4), Trazo.barra(x: 31, y: 316, ancho: 280, alto: 46, partes: 2, llenas: 1, .rosa, en: 1.2)), ve: "También es 1/2. Otra barra pintada a la mitad llega al mismo lugar."),
            ]),
            Paso(frases: [
                Frase("Con dos lugares son *centésimos*: el entero partido en 100.", juntar(
                    [.texto("0.25  =", 78, 170, 46)], Trazo.fraccion(25, 100, x: 196, y: 156, 56, .amarillo, en: 0.8)).fijos, ve: "0.25 = 25/100."),
                Frase("4 veces 25 hacen 100. Por eso también es ~un cuarto~.", juntar(
                    [.texto("25 + 25 + 25 + 25 = 100", 171, 310, 28), .texto("=", 256, 170, 46, en: 0.9)], Trazo.fraccion(1, 4, x: 304, y: 156, 56, .rosa, en: 1.2)), ve: "25 + 25 + 25 + 25 = 100. 0.25 también es 1/4."),
            ]),
            Paso(frases: [
                Frase("¿Qué cifra está en el lugar de *los décimos*? Toca abajo de ella.",
                      [.texto("0", 80, 200, 130), .texto(".", 128, 200, 130), .texto("4", 182, 200, 130), .texto("7", 270, 200, 130)], ve: "El número 0.47 en grande, con un lugar para tocar debajo de cada cifra."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(80, 262), (182, 262), (270, 262)], correcto: 1, marca: "1/10",
                              bien: "¡Eso! 4 décimos. El 7 está en los centésimos.", casi: "Casi. Los décimos van justo después del punto.")),
            Paso(voz: .vale, frases: [
                Frase("0.25 es mayor que 0.5, porque 25 es mayor que 5, ¿no?", [.texto("0.25", 92, 230, 74), .texto("o", 188, 224, 40, en: 0.5), .texto("0.5", 270, 230, 74, en: 0.7)], ve: "0.25 o 0.5."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("Compara primero los décimos: *0.5* tiene 5 y ~0.25~ solo 2.", juntar(
                    [.texto("0.5", 60, 98, 44, .amarillo)], Trazo.barra(x: 110, y: 64, ancho: 210, alto: 50, partes: 10, llenas: 5, en: 0.3),
                    [.texto("0.25", 56, 198, 44, .rosa, en: 1.3)], Trazo.barra(x: 110, y: 164, ancho: 210, alto: 50, partes: 10, llenas: 0, en: 1.5), [Trazo(forma: .relleno("M112 166h50.5v46h-50.5z"), tinta: .rosa, inicio: 2.2)]).fijos, ve: "Dos barras de 10 partes: 0.5 llega más lejos que 0.25."),
                Frase("Gana *0.5*, aunque tenga menos cifras.", [.texto("0.5 > 0.25", 171, 330, 64)], ve: "0.5 es mayor que 0.25."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿En qué se equivocó Vale?", tipo: .corregir(Correccion(
                dice: "Quise llenar 0.4 de la jarra y llené 1/4.", dibujo: ("fracciones", TemaFracciones.v(1, 4)), error: "Usó el 4 como número de partes", otras: ["Llenó partes de más", "Dividió al revés"],
                arregla: "Ahora arréglalo: llena 0.4", .jarra(Jarra(partes: 10, meta: 4, regla: true)), guia: "¡Eso fue! Está partida en décimos. Llénala bien.")),
                      guia: "Solo hay un error. ¿Qué significa el 4 en 0.4?", casi: "Casi. Fíjate en cuántas partes la partió.", bien: "0.4 = 4/10. También es 2/5."),
            Ejercicio(instruccion: "¿Qué fracción es 0.7?", tipo: .elegir(["7/10", "1/7", "7/100"], correcta: 0),
                      guia: "¿En qué lugar está el 7?", casi: "Casi. Un solo lugar después del punto: décimos.", bien: "0.7 son 7 décimos: 7/10."),
            Ejercicio(instruccion: "Junta 3/4 de litro con vasos de 0.25", tipo: .jarra(Jarra(libreDesde: 1, meta: 3, de: 4)),
                      guia: "Cada parte es un vaso. ¿Cuántos caben en 1 litro?", casi: "Casi. En 1 litro caben 4 vasos de 0.25.", bien: "Con 3 vasos de 0.25 tienes 3/4 de litro."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(decimal: 0.25), .init(decimal: 0.5)), Par(.init(decimal: 0.8), .init(3, entre: 4)), Par(.init(decimal: 0.125), .init(decimal: 0.2))]),
                      guia: "Empieza por comparar los décimos.", casi: "Casi. Tener más cifras no lo hace mayor.", bien: "¡Muy bien! Importa el lugar, no cuántas cifras tiene."),
            Ejercicio(instruccion: "Escribe el número que falta", tipo: .escribir([Cuenta("0.3 =", 3, "/10"), Cuenta("0.25 =", 1, "/4"), Cuenta("0.5 =", 1, "/2")]),
                      guia: "Piensa cuántas partes de ese tamaño son.", casi: "Casi. Ayúdate con tu apunte de la clase anterior.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.texto("0.47", 84, 84, 74), .linea("M84 98v16", .amarillo), .texto("4 décimos", 226, 50, 30, .amarillo), .texto("7 centésimos", 236, 100, 30, .rosa), .linea("M114 98v16", .rosa)],
            descripcion: "En 0.47 hay 4 décimos y 7 centésimos.",
            ideas: [.init(titulo: "El lugar del decimal dice las partes.", detalle: "0.7 = 7/10 y 0.25 = 25/100"), .init(titulo: "Compara primero los décimos.", detalle: "0.5 > 0.25")],
            errorComun: "Pensar que gana el que tiene más cifras."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    private static func amigo(x: Double, y: Double, en inicio: Double) -> [Trazo] {
        [.linea("M\(x - 26) \(y)Q\(x - 26) \(y - 26) \(x) \(y - 26)Q\(x + 26) \(y - 26) \(x + 26) \(y)Q\(x + 26) \(y + 26) \(x) \(y + 26)Q\(x - 26) \(y + 26) \(x - 26) \(y)", .rosa, en: inicio, dura: 0.5),
         .linea("M\(x - 9) \(y - 6)v1M\(x + 9) \(y - 6)v1M\(x - 11) \(y + 8)Q\(x) \(y + 18) \(x + 11) \(y + 8)", .rosa, en: inicio + 0.4, dura: 0.3)]
    }
}
