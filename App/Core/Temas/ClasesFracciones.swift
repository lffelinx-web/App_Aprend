import Foundation

// Fracciones y decimales, clases 1 y 2. Las conversiones están en ClasesConversiones.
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

    // MARK: Dibujos

    private static func amigo(x: Double, y: Double, en inicio: Double) -> [Trazo] {
        [.linea("M\(x - 26) \(y)Q\(x - 26) \(y - 26) \(x) \(y - 26)Q\(x + 26) \(y - 26) \(x + 26) \(y)Q\(x + 26) \(y + 26) \(x) \(y + 26)Q\(x - 26) \(y + 26) \(x - 26) \(y)", .rosa, en: inicio, dura: 0.5),
         .linea("M\(x - 9) \(y - 6)v1M\(x + 9) \(y - 6)v1M\(x - 11) \(y + 8)Q\(x) \(y + 18) \(x + 11) \(y + 8)", .rosa, en: inicio + 0.4, dura: 0.3)]
    }
}
