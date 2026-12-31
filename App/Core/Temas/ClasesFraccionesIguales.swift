import Foundation

// Fracciones que valen lo mismo, y comparar igualando los pedazos: primero cambiando una y luego las dos.
extension Leccion {
    static let valenLoMismo = Leccion(
        titulo: "Valen lo mismo",
        saludo: "¿Qué es más: media pizza o 2 de 4 rebanadas? ¡Sorpresa!",
        promesa: "Vas a encontrar fracciones distintas que valen lo mismo.",
        idea: "Multiplica por lo mismo, arriba y abajo.",
        pasos: [
            Paso(frases: [
                Frase("Me como *media barra*: 1 de 2 partes.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 66, partes: 2, llenas: 1), [.texto("1/2", 304, 104, 36, .amarillo, en: 0.8)]).fijos, ve: "Una barra en 2 partes, con una pintada: 1/2."),
                Frase("Tú cortas cada mitad *en 2* y te comes ~2 de 4~.", juntar(
                    Trazo.barra(x: 24, y: 180, ancho: 240, alto: 66, partes: 4, llenas: 2, .rosa), [.texto("2/4", 304, 224, 36, .rosa, en: 1)]).fijos, ve: "La misma barra en 4 partes, con 2 pintadas: 2/4."),
                Frase("Llegan *al mismo lugar*: comimos igual.", [.linea("M144 36V270", grosor: 6), .texto("1/2 = 2/4", 171, 350, 60, .amarillo, en: 0.7)], ve: "Una línea une el final de las dos. 1/2 = 2/4."),
            ]),
            Paso(frases: [
                Frase("¿Por qué? Al cortar en 2, abajo hay *el doble de partes*…", juntar(
                    juntar(Trazo.fraccion(1, 2, x: 76, y: 190, 90), [.texto("=", 171, 204, 50, en: 0.6), .linea("M226 190H302", en: 0.7, dura: 0.2)]).fijos,
                    [.linea("M108 276Q171 326 232 276M236 294l-4-18-14 12", .rosa, en: 1), .texto("× 2", 171, 346, 36, .rosa, en: 1.4), .texto("4", 264, 263.8, 90, .rosa, en: 1.9)]), ve: "1/2 es igual a una fracción con 4 abajo: 2 por 2."),
                Frase("…y arriba tomas ~el doble de pedazos~. Los dos, por lo mismo.",
                      [.linea("M108 116Q171 66 232 116M218 104l14 12 4-18", .amarillo), .texto("× 2", 171, 74, 36, .amarillo, en: 0.4), .texto("2", 264, 172, 90, .amarillo, en: 0.9)], ve: "Arriba, 1 por 2 es 2. Queda 2/4."),
            ]),
            Paso(frases: [
                Frase("Sirve con cualquier número. Corto cada mitad *en 4*.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 60, partes: 2, llenas: 1), [.texto("1/2", 304, 102, 34, .amarillo, en: 0.6)],
                    Trazo.barra(x: 24, y: 150, ancho: 240, alto: 60, partes: 8, llenas: 4, .rosa, en: 0.9), [.texto("4/8", 304, 192, 34, .rosa, en: 1.9)]).fijos, ve: "Una barra en 2 con una parte pintada y otra en 8 con 4 pintadas. Llegan igual."),
                Frase("1 por 4 son 4, y 2 por 4 son 8: ~4/8~. Sigue siendo la mitad.", [.texto("1/2 = 4/8", 171, 330, 62, .rosa)], ve: "1/2 = 4/8."),
            ]),
            Paso(frases: [
                Frase("Y con cualquier fracción. En 2/3, corto cada tercio *en 2*.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 60, partes: 3, llenas: 2), [.texto("2/3", 304, 102, 34, .amarillo, en: 0.6)],
                    Trazo.barra(x: 24, y: 150, ancho: 240, alto: 60, partes: 6, llenas: 4, .rosa, en: 0.9), [.texto("4/6", 304, 192, 34, .rosa, en: 1.9)]).fijos, ve: "Una barra en 3 con 2 partes pintadas y otra en 6 con 4. Llegan igual."),
                Frase("Se llaman *equivalentes*: se ven distintas, pero valen igual.", [.texto("2/3 = 4/6", 171, 316, 62, .rosa), .texto("equivalentes", 171, 374, 34, .amarillo, en: 0.6)], ve: "2/3 = 4/6. Son equivalentes."),
            ]),
            Paso(frases: [
                Frase("¿Cuál barra vale lo mismo que ~1/2~? Tócala.", juntar(
                    Trazo.barra(x: 24, y: 24, ancho: 220, alto: 54, partes: 2, llenas: 1, .rosa), [.texto("1/2", 296, 62, 34, .rosa, en: 0.6)],
                    Trazo.barra(x: 24, y: 122, ancho: 220, alto: 54, partes: 6, llenas: 2, en: 0.4),
                    Trazo.barra(x: 24, y: 214, ancho: 220, alto: 54, partes: 6, llenas: 3, en: 0.6),
                    Trazo.barra(x: 24, y: 306, ancho: 220, alto: 54, partes: 6, llenas: 4, en: 0.8)), ve: "Arriba, 1/2. Abajo, tres barras: 2/6, 3/6 y 4/6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(296, 149), (296, 241), (296, 333)], correcto: 1, marca: "3/6",
                              bien: "¡Eso! Los dos números por 3: 1/2 es 3/6.", casi: "Casi. Busca la que termina donde termina 1/2.")),
            Paso(voz: .estela, frases: [
                Frase("A 1/2 le sumé 2 arriba y 2 abajo: 3/4. ¿También vale lo mismo?", [.texto("1/2 = 3/4", 171, 220, 78, .rosa)], ve: "1/2 = 3/4."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Mira las barras: ~3/4 llega más lejos~.", juntar(
                    Trazo.barra(x: 24, y: 50, ancho: 240, alto: 60, partes: 2, llenas: 1), [.texto("1/2", 304, 92, 34, .amarillo, en: 0.6)],
                    Trazo.barra(x: 24, y: 140, ancho: 240, alto: 60, partes: 4, llenas: 3, .rosa, en: 0.9), [.texto("3/4", 304, 182, 34, .rosa, en: 1.6)]).fijos, ve: "La barra de 3/4 llega más lejos que la de 1/2."),
                Frase("Cortar pedazos es *multiplicar*, no sumar. Por 2 queda 2/4.", [.texto("1/2 = 2/4", 171, 330, 66, .amarillo)], ve: "1/2 = 2/4."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 1/2 de la jarra", tipo: .jarra(Jarra(partes: 6, meta: 3)),
                      guia: "Está partida en 6. ¿Cuántas partes son la mitad?", casi: "Casi. La mitad de 6 partes son 3.", bien: "3/6 = 1/2. El mismo nivel con otro nombre."),
            Ejercicio(instruccion: "Llena la mitad sin usar 2 partes", tipo: .jarra(Jarra(libreDesde: 3, meta: 1, de: 2, exacta: false, evita: 2)),
                      guia: "Cambia el número de partes hasta que se pueda.", casi: "Casi. ¿Con cuántas partes puedes llenar justo la mitad?", bien: "¡Eso! Es otra fracción que vale 1/2."),
            Ejercicio(instruccion: "1/3 = 4/12. ¿Por cuánto se multiplicó?", tipo: .elegir(["Por 12", "Por 4", "Por 9"], correcta: 1),
                      guia: "Arriba el 1 se volvió 4. ¿Y abajo?", casi: "Casi. Debe ser el mismo número arriba y abajo.", bien: "1 × 4 = 4 y 3 × 4 = 12."),
            Ejercicio(instruccion: "¿Cuál vale lo mismo que 2/3?", tipo: .elegir(["3/4", "4/3", "4/6"], correcta: 2),
                      guia: "Multiplica los dos por el mismo número.", casi: "Casi. Se multiplica igual arriba y abajo; no se suma.", bien: "2 × 2 = 4 y 3 × 2 = 6: 4/6."),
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
            ideas: [.init(titulo: "Multiplica por lo mismo, arriba y abajo.", detalle: "1/2 = 4/8: los dos por 4"), .init(titulo: "Se llaman equivalentes.", detalle: "Hay más pedazos, pero más chicos")],
            errorComun: "Sumar en vez de multiplicar: 1/2 no es 3/4."),
        sigue: "Sigue: comparar cuando los pedazos no son iguales.")

    static let igualaLosPedazos = Leccion(
        titulo: "Iguala los pedazos",
        saludo: "¿1/2 o 3/4? Con un solo corte se sabe.",
        promesa: "Vas a comparar dos fracciones cambiando solo una.",
        idea: "Con pedazos iguales, gana la que tiene más.",
        pasos: [
            Paso(frases: [
                Frase("Si abajo es igual, *los pedazos miden lo mismo*.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 60, partes: 5, llenas: 4), [.texto("4/5", 304, 102, 36, .amarillo, en: 0.9)],
                    Trazo.barra(x: 24, y: 160, ancho: 240, alto: 60, partes: 5, llenas: 2, .rosa, en: 1.1), [.texto("2/5", 304, 202, 36, .rosa, en: 1.9)]).fijos, ve: "Dos barras partidas en 5: una con 4 partes y otra con 2."),
                Frase("Entonces solo cuentas. Gana la que tiene más: ~4/5~.", [.texto("4/5 > 2/5", 171, 330, 66, .rosa)], ve: "4/5 es mayor que 2/5."),
            ]),
            Paso(frases: [
                Frase("¿Y *1/2* contra ~3/4~? Mira sus pedazos.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 60, partes: 2, llenas: 1), [.texto("1/2", 304, 102, 36, .amarillo, en: 0.7)],
                    Trazo.barra(x: 24, y: 160, ancho: 240, alto: 60, partes: 4, llenas: 3, .rosa, en: 0.9), [.texto("3/4", 304, 202, 36, .rosa, en: 1.7)]).fijos, ve: "Una barra en 2 con una parte pintada y otra en 4 con 3."),
                Frase("Unos son mitades y otros, cuartos. ~No puedo contarlos juntos~.", [.texto("¿1 contra 3?", 171, 330, 50, .rosa)], ve: "¿1 contra 3?"),
            ]),
            Paso(frases: [
                Frase("¿Y si convierto las mitades *en cuartos*? Corto cada una en 2.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 70, partes: 2, llenas: 1), cortes(x: 24, y: 60, ancho: 240, alto: 70, partes: 2, cada: 2, en: 0.8)).fijos, ve: "La barra de 1/2, con un corte nuevo en cada mitad."),
                Frase("La mitad pintada quedó en *2 cuartos*.", [.texto("1/2 = 2/4", 171, 220, 60, .amarillo)], ve: "1/2 = 2/4."),
                Frase("Es lo que ya sabes: *por 2* arriba y abajo.", [.texto("1 × 2 = 2", 171, 306, 40), .texto("2 × 2 = 4", 171, 360, 40, en: 0.5)], ve: "1 × 2 = 2. 2 × 2 = 4."),
            ]),
            Paso(frases: [
                Frase("Ahora las dos están en cuartos. Ya puedo contar: *2* contra ~3~.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 60, partes: 4, llenas: 2), [.texto("2/4", 304, 102, 36, .amarillo, en: 0.7)],
                    Trazo.barra(x: 24, y: 160, ancho: 240, alto: 60, partes: 4, llenas: 3, .rosa, en: 0.9), [.texto("3/4", 304, 202, 36, .rosa, en: 1.7)]).fijos, ve: "Dos barras en 4: una con 2 partes y otra con 3."),
                Frase("Gana ~3/4~.", [.texto("1/2 < 3/4", 171, 330, 66, .rosa)], ve: "1/2 es menor que 3/4."),
            ]),
            Paso(frases: [
                Frase("¿Por qué bastó con cambiar una? Porque *el 2 cabe justo en el 4*.", [Trazo.texto("2 × 2 = 4", 171, 110, 60, .amarillo).comoFijo], ve: "2 × 2 = 4."),
                Frase("Pasa igual con 3 y 6, o con 5 y 10. Cambias ~la de menos partes~.", [.texto("3 × 2 = 6", 171, 220, 52), .texto("5 × 2 = 10", 171, 300, 52, en: 0.6)], ve: "3 × 2 = 6. 5 × 2 = 10."),
            ]),
            Paso(frases: [
                Frase("Para comparar *1/3 y 5/6*, ¿cuál cambias? Tócala.", juntar(
                    Trazo.fraccion(1, 3, x: 110, y: 110, 60), Trazo.fraccion(5, 6, x: 110, y: 230, 60, en: 0.3), [.texto("las dos", 110, 352, 42, en: 0.6)]), ve: "1/3, 5/6 y las dos, con un lugar para tocar en cada una."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(250, 116), (250, 236), (250, 340)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 1/3 son 2/6. Ya puedes contar: 2 contra 5.", casi: "Casi. El 3 cabe justo en el 6: basta con una.")),
            Paso(voz: .estela, frases: [
                Frase("Entre 1/2 y 3/8 gana 3/8, porque 3 es más que 1. ¿Sí?", juntar(
                    Trazo.fraccion(1, 2, x: 86, y: 200, 100), [.texto("<", 171, 220, 60, .rosa, en: 0.6)], Trazo.fraccion(3, 8, x: 256, y: 200, 100, en: 0.8)), ve: "1/2 < 3/8."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Todavía no puedes contar: 1/2 no está *en octavos*.", juntar(
                    Trazo.barra(x: 24, y: 50, ancho: 240, alto: 60, partes: 8, llenas: 4), [.texto("4/8", 304, 92, 34, .amarillo, en: 1)],
                    Trazo.barra(x: 24, y: 140, ancho: 240, alto: 60, partes: 8, llenas: 3, .rosa, en: 1.2), [.texto("3/8", 304, 182, 34, .rosa, en: 2.2)]).fijos, ve: "Dos barras en 8: una con 4 partes y otra con 3."),
                Frase("Por 4 son 4/8. Y 4 le gana a 3: *gana 1/2*.", [.texto("1/2 > 3/8", 171, 330, 66, .amarillo)], ve: "1/2 es mayor que 3/8."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Mismo tamaño: ¿qué signo va?", tipo: .comparar([Par(.init(3, entre: 5), .init(4, entre: 5)), Par(.init(5, entre: 8), .init(3, entre: 8)), Par(.init(1, entre: 4), .init(3, entre: 4))]),
                      guia: "Abajo son iguales: compara los de arriba.", casi: "Casi. Con pedazos iguales, gana la que tiene más.", bien: "Mismo tamaño: gana la que tiene más."),
            Ejercicio(instruccion: "Comparas 2/5 y 7/10. ¿Cuál cambias?", tipo: .elegir(["7/10", "2/5", "Ninguna"], correcta: 1),
                      guia: "¿Cuál se puede cortar para que tenga 10 partes?", casi: "Casi. Se cambia la que tiene menos partes.", bien: "2/5 por 2 son 4/10. Contra 7/10, gana 7/10."),
            Ejercicio(instruccion: "Escribe el número que falta", tipo: .escribir([Cuenta("1/2 =", 3, "/6"), Cuenta("2/3 =", 4, "/6"), Cuenta("3/5 =", 6, "/10")]),
                      guia: "¿Por cuánto se multiplicó abajo? Lo mismo arriba.", casi: "Casi. Mira cuántas veces cabe el de abajo.", bien: "Así cambias el tamaño de los pedazos."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(1, entre: 2), .init(3, entre: 8)), Par(.init(2, entre: 3), .init(5, entre: 6)), Par(.init(7, entre: 10), .init(3, entre: 5))]),
                      guia: "Primero iguala los pedazos. Cambia la de menos partes.", casi: "Casi. Iguala los pedazos y luego cuenta.", bien: "4/8 y 3/8; 4/6 y 5/6; 7/10 y 6/10."),
            Ejercicio(instruccion: "Ordénalas de menor a mayor", tipo: .ordenar([.init(5, entre: 8), .init(1, entre: 2), .init(3, entre: 4), .init(3, entre: 8)]),
                      guia: "Pásalas todas a octavos: que abajo quede 8.", casi: "Casi. Son 5, 4, 6 y 3 octavos.", bien: "3/8, 1/2, 5/8 y 3/4."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(1, 2, x: 50, y: 66, 42, .amarillo), [.texto("=", 96, 78, 32)], Trazo.fraccion(2, 4, x: 144, y: 66, 42, .amarillo), [.texto("<", 206, 80, 42)], Trazo.fraccion(3, 4, x: 268, y: 66, 42, .rosa)),
            descripcion: "1/2 = 2/4, que es menor que 3/4.",
            ideas: [.init(titulo: "Primero iguala los pedazos; luego cuenta.", detalle: "1/2 = 2/4, y 2/4 < 3/4"), .init(titulo: "Cambia la de menos partes, si cabe justo.", detalle: "El 2 cabe justo en el 4")],
            errorComun: "Comparar los de arriba sin igualar: 1/2 le gana a 3/8."),
        sigue: "Sigue: ¿y si hay que cambiar las dos?")

    static let comparaCualquiera = Leccion(
        titulo: "Compara cualquier par",
        saludo: "¿2/3 o 3/4 de pizza? Hoy vas a saber cuál conviene.",
        promesa: "Vas a comparar fracciones cambiando las dos.",
        idea: "Busca un número común para los de abajo.",
        pasos: [
            Paso(frases: [
                Frase("¿*2/3* o ~3/4~? Los pedazos miden distinto.", juntar(
                    Trazo.barra(x: 24, y: 50, ancho: 230, alto: 60, partes: 3, llenas: 2), Trazo.fraccion(2, 3, x: 300, y: 82, 40, .amarillo, en: 0.7),
                    Trazo.barra(x: 24, y: 160, ancho: 230, alto: 60, partes: 4, llenas: 3, .rosa, en: 0.9), Trazo.fraccion(3, 4, x: 300, y: 192, 40, .rosa, en: 1.7)).fijos, ve: "Una barra en 3 con 2 partes: 2/3. Otra en 4 con 3 partes: 3/4."),
                Frase("Mira los *denominadores*, los de abajo: 3 y 4.", [ruedita(300, 105, ancho: 19, alto: 17).comoFijo, ruedita(300, 215, ancho: 19, alto: 17, en: 0.4).comoFijo, Trazo.texto("3", 96, 320, 66, .amarillo).comoFijo, Trazo.texto("y", 171, 316, 40, en: 0.3).comoFijo, Trazo.texto("4", 246, 320, 66, .rosa, en: 0.5).comoFijo], ve: "Los denominadores: 3 y 4."),
                Frase("El 3 ~no cabe justo~ en el 4. No basta con cambiar una.", [.texto("cabe 1 vez y sobra 1", 171, 374, 30)], ve: "El 3 cabe 1 vez en el 4 y sobra 1."),
            ]),
            Paso(frases: [
                Frase("Quiero partir las dos *en el mismo número*. ¿En cuál se puede?", [Trazo.texto("¿qué número sale", 171, 90, 36).comoFijo, Trazo.texto("del 3 y del 4?", 171, 134, 36, en: 0.4).comoFijo], ve: "¿Qué número sale del 3 y del 4?"),
                Frase("Cortando tercios salen *3, 6, 9, 12*… Es la tabla del 3.", lista([3, 6, 9, 12], y: 214, .amarillo).fijos, ve: "3, 6, 9, 12."),
                Frase("Cortando cuartos, *4, 8, 12*… El 12 está en las dos: ~es común~.", juntar(lista([4, 8, 12], y: 290, .rosa).fijos, [ruedita(276, 201, en: 1.4), ruedita(276, 277, en: 1.7), .texto("denominador común: 12", 171, 368, 29, en: 2.1)]), ve: "4, 8, 12. El 12 está en las dos listas: es el denominador común."),
            ]),
            Paso(frases: [
                Frase("Quiero 12 pedazos. 3 × 4 = 12: corto cada tercio *en 4*.", juntar(
                    Trazo.barra(x: 24, y: 40, ancho: 230, alto: 60, partes: 3, llenas: 2), cortes(x: 24, y: 40, ancho: 230, alto: 60, partes: 3, cada: 4, en: 0.7), Trazo.fraccion(8, 12, x: 300, y: 72, 38, .amarillo, en: 1.6), [.texto("3 × 4 = 12", 138, 146, 32, .amarillo, en: 1.2)]).fijos, ve: "Cada tercio, cortado en 4: 8 de 12 pedazos."),
                Frase("4 × 3 = 12: corto cada cuarto ~en 3~.", juntar(
                    Trazo.barra(x: 24, y: 190, ancho: 230, alto: 60, partes: 4, llenas: 3, .rosa), cortes(x: 24, y: 190, ancho: 230, alto: 60, partes: 4, cada: 3, en: 0.7), Trazo.fraccion(9, 12, x: 300, y: 222, 38, .rosa, en: 1.6), [.texto("4 × 3 = 12", 138, 296, 32, .rosa, en: 1.2)]).fijos, ve: "Cada cuarto, cortado en 3: 9 de 12 pedazos."),
                Frase("Ahora todos los pedazos *miden lo mismo*.", [.texto("todos, doceavos", 171, 366, 38)], ve: "Todos son doceavos."),
            ]),
            Paso(frases: [
                Frase("Sin dibujar: 2/3 va *por 4*, arriba y abajo.", juntar(Trazo.fraccion(2, 3, x: 64, y: 110, 56, .amarillo), [.texto("× 4", 142, 98, 38, .rosa, en: 0.6), .texto("× 4", 142, 156, 38, .rosa, en: 0.8), .texto("=", 200, 124, 36, en: 1)], Trazo.fraccion(8, 12, x: 268, y: 110, 56, .amarillo, en: 1.2)).fijos, ve: "2/3, por 4 arriba y por 4 abajo, es 8/12."),
                Frase("Y 3/4 va ~por 3~, arriba y abajo.", juntar(Trazo.fraccion(3, 4, x: 64, y: 290, 56, .rosa), [.texto("× 3", 142, 278, 38, .amarillo, en: 0.6), .texto("× 3", 142, 336, 38, .amarillo, en: 0.8), .texto("=", 200, 304, 36, en: 1)], Trazo.fraccion(9, 12, x: 268, y: 290, 56, .rosa, en: 1.2)).fijos, ve: "3/4, por 3 arriba y por 3 abajo, es 9/12."),
            ]),
            Paso(frases: [
                Frase("Ya puedo contar: *8* contra ~9~.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 230, alto: 60, partes: 12, llenas: 8), [.texto("8/12", 300, 102, 32, .amarillo, en: 0.9)],
                    Trazo.barra(x: 24, y: 160, ancho: 230, alto: 60, partes: 12, llenas: 9, .rosa, en: 1.1), [.texto("9/12", 300, 202, 32, .rosa, en: 1.9)]).fijos, ve: "Dos barras en 12: una con 8 partes y otra con 9."),
                Frase("Por un pedacito, ~gana 3/4~.", [.texto("2/3 < 3/4", 171, 330, 66, .rosa)], ve: "2/3 es menor que 3/4."),
            ]),
            Paso(frases: [
                Frase("¿Y sin hacer las listas? *Multiplica los de abajo*: 3 × 4.", [Trazo.texto("3 × 4 = 12", 171, 120, 60, .amarillo).comoFijo], ve: "3 × 4 = 12."),
                Frase("Siempre sirve: el 15 está ~en la tabla del 3 y en la del 5~.", [.texto("2/3 y 1/5", 171, 230, 46), .texto("3 × 5 = 15", 171, 306, 54, .rosa, en: 0.5)], ve: "Para 2/3 y 1/5: 3 × 5 = 15."),
            ]),
            Paso(frases: [
                Frase("¿Qué número común sirve para *1/2 y 2/5*? Tócalo.", juntar(
                    [.texto("1/2 y 2/5", 171, 76, 50, .amarillo)],
                    zip(["5", "10", "7"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 54, en: 0.5 + Double($1) * 0.2) }), ve: "1/2 y 2/5. Abajo, 5, 10 y 7."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(240, 162), (240, 246), (240, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! 2 × 5 = 10. Quedan 5/10 y 4/10: gana 1/2.", casi: "Casi. Debe estar en la tabla del 2 y en la del 5.")),
            Paso(voz: .estela, frases: [
                Frase("Ya les puse 12 abajo: 2/12 y 3/12. ¿Así está bien?", juntar(
                    Trazo.fraccion(2, 12, x: 90, y: 190, 74, .rosa), [.texto("y", 171, 202, 38, en: 0.5)], Trazo.fraccion(3, 12, x: 252, y: 190, 74, .rosa, en: 0.7)), ve: "2/12 y 3/12."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Cortaste más, pero tomaste los mismos: ~ahora es menos~.", juntar(
                    Trazo.barra(x: 24, y: 50, ancho: 230, alto: 60, partes: 3, llenas: 2), [.texto("2/3", 300, 92, 34, .amarillo, en: 0.6)],
                    Trazo.barra(x: 24, y: 140, ancho: 230, alto: 60, partes: 12, llenas: 2, .rosa, en: 0.9), [.texto("2/12", 300, 182, 30, .rosa, en: 1.6)]).fijos, ve: "La barra de 2/12 es mucho más corta que la de 2/3."),
                Frase("Arriba va *por lo mismo*: son 8/12 y 9/12. Gana 3/4.", [.texto("8/12 < 9/12", 171, 330, 58, .amarillo)], ve: "8/12 es menor que 9/12."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué número común sirve para 2/3 y 4/5?", tipo: .elegir(["8", "10", "15"], correcta: 2),
                      guia: "Debe estar en la tabla del 3 y en la del 5.", casi: "Casi. Prueba multiplicando los de abajo: 3 × 5.", bien: "15: sale del 3 y también del 5."),
            Ejercicio(instruccion: "Quieres 15 abajo. ¿Por cuánto va cada una?", tipo: .escribir([Cuenta("2/3 va por", 5), Cuenta("4/5 va por", 3)]),
                      guia: "¿3 por cuánto da 15? ¿Y 5 por cuánto?", casi: "Casi. Mira el de abajo: ¿por cuánto llega a 15?", bien: "3 × 5 = 15 y 5 × 3 = 15."),
            Ejercicio(instruccion: "Escribe 2/3 y 4/5 con 15 abajo", tipo: .escribir([Cuenta("2/3 =", 10, "/15"), Cuenta("4/5 =", 12, "/15")]),
                      guia: "2/3 va por 5 y 4/5 va por 3, arriba y abajo.", casi: "Casi. Multiplica arriba por lo mismo que abajo.", bien: "10 contra 12: gana 4/5."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(2, entre: 3), .init(3, entre: 4)), Par(.init(1, entre: 2), .init(2, entre: 5)), Par(.init(3, entre: 5), .init(2, entre: 3))]),
                      guia: "Busca un número común para los de abajo.", casi: "Casi. Multiplica los de abajo: ese es el común.", bien: "8/12 y 9/12; 5/10 y 4/10; 9/15 y 10/15."),
            Ejercicio(instruccion: "Ordénalas de menor a mayor", tipo: .ordenar([.init(3, entre: 4), .init(1, entre: 2), .init(2, entre: 3), .init(1, entre: 4)]),
                      guia: "El 12 sirve para todas: que abajo quede 12.", casi: "Casi. Son 9, 6, 8 y 3 doceavos.", bien: "¡Listo! 1/4, 1/2, 2/3 y 3/4."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(2, 3, x: 40, y: 66, 38, .amarillo), [.texto("=", 78, 76, 30)], Trazo.fraccion(8, 12, x: 122, y: 66, 38, .amarillo), [.texto("<", 167, 78, 38)], Trazo.fraccion(9, 12, x: 212, y: 66, 38, .rosa), [.texto("=", 256, 76, 30)], Trazo.fraccion(3, 4, x: 294, y: 66, 38, .rosa)),
            descripcion: "2/3 = 8/12, que es menor que 9/12 = 3/4.",
            ideas: [.init(titulo: "Busca un número común para los de abajo.", detalle: "Para 3 y 4: 3 × 4 = 12"), .init(titulo: "Con pedazos iguales, compara arriba.", detalle: "8 < 9, entonces 2/3 < 3/4")],
            errorComun: "Cambiar solo el de abajo: 2/3 no es 2/12."),
        sigue: "Sigue: ¿y si te comes más de un entero?")

    // MARK: Dibujos

    /// Cortes nuevos en cada parte de una barra. Sobresalen un poco para que se note que se acaban de hacer.
    private static func cortes(x: Double, y: Double, ancho: Double, alto: Double, partes: Int, cada: Int, en inicio: Double) -> [Trazo] {
        let paso = ancho / Double(partes * cada)
        let rayas = (1..<partes * cada).filter { !$0.isMultiple(of: cada) }.map { "M\(x + Double($0) * paso) \(y - 7)v\(alto + 14)" }
        return [.linea(rayas.joined(), grosor: 2.5, en: inicio, dura: 0.6)]
    }

    /// Los números de una tabla en renglón, hasta el 12, que siempre queda en el mismo lugar.
    private static func lista(_ numeros: [Int], y: Double, _ tinta: Trazo.Tinta) -> [Trazo] {
        let paso = 210.0 / Double(numeros.count - 1)
        return numeros.enumerated().map { .texto("\($1)", 66 + Double($0) * paso, y, 44, $1 == 12 ? .gis : tinta, en: Double($0) * 0.25) }
    }

    private static func ruedita(_ x: Double, _ y: Double, ancho a: Double = 34, alto h: Double = 30, en inicio: Double = 0) -> Trazo {
        .linea("M\(x - a) \(y)Q\(x - a) \(y - h) \(x) \(y - h)Q\(x + a) \(y - h) \(x + a) \(y)Q\(x + a) \(y + h) \(x) \(y + h)Q\(x - a) \(y + h) \(x - a) \(y)", .gis, en: inicio, dura: 0.4)
    }
}
