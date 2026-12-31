import Foundation

// Fracciones y decimales, clases 4 a 12. Cada una agrega un solo paso a la anterior.
extension Leccion {
    static let masDeUnEntero = Leccion(
        titulo: "Más de un entero",
        saludo: "¿Y si pides dos pizzas? Eso ya es más de un entero.",
        promesa: "Vas a escribir 7/4 de dos formas: como impropia y como número mixto.",
        idea: "Si arriba hay más que abajo, pasa de un entero.",
        pasos: [
            Paso(frases: [
                Frase("Cada barra es *un entero* partido en 4.", dosBarras(0, 0).fijos, ve: "Dos barras, cada una partida en 4 partes."),
                Frase("Tomo ~7 pedazos~: toda la primera y 3 de la segunda.", [relleno(26, 70, 136, 46, .rosa), relleno(180, 70, 102, 46, .rosa, en: 0.4)] + rayas(en: 0.8), ve: "La primera barra completa y 3 partes de la segunda."),
                Frase("Cada pedazo es un cuarto. Son *7 cuartos*.", Trazo.fraccion(7, 4, x: 171, y: 270, 90, .amarillo), ve: "7/4."),
            ]),
            Paso(frases: [
                Frase("¡Arriba hay más que abajo! Se llama fracción *impropia*.", (Trazo.fraccion(7, 4, x: 80, y: 120, 70) + [.texto("impropia", 226, 134, 46, .amarillo, en: 0.8)]).fijos, ve: "7/4, impropia."),
                Frase("Si arriba hay menos, como en 3/4, es ~propia~.", Trazo.fraccion(3, 4, x: 80, y: 290, 70) + [.texto("propia", 226, 304, 46, .rosa, en: 0.8)], ve: "3/4, propia."),
            ]),
            Paso(frases: [
                Frase("Hay otra forma de decirlo: *1 entero*…", juntar(dosBarras(0, 0), [relleno(26, 70, 136, 46, .amarillo, en: 0.6)] + rayas(en: 0.9), [.texto("1", 118, 290, 96, .amarillo, en: 1.2)]).fijos, ve: "La primera barra completa. Un 1."),
                Frase("…y ~3 cuartos~. Se llama número *mixto*.", juntar([relleno(180, 70, 102, 46, .rosa)] + rayas(en: 0.3), Trazo.fraccion(3, 4, x: 190, y: 262, 66, .rosa, en: 0.6), [.texto("mixto", 171, 384, 46, .amarillo, en: 1.6)]), ve: "3 partes de la segunda. Se lee 1 entero y 3/4: mixto."),
            ]),
            Paso(frases: [
                Frase("7/4 y 1 entero con 3/4 *valen lo mismo*.", juntar(Trazo.fraccion(7, 4, x: 70, y: 150, 70), [.texto("=", 150, 166, 56, en: 0.5)], mixto(1, 3, 4, x: 250, y: 150, 72, .amarillo, en: 0.8)).fijos, ve: "7/4 es igual a 1 entero y 3/4."),
                Frase("Solo cambia ~cómo se escriben~.", [.texto("impropia", 80, 270, 32, .rosa), .texto("mixto", 254, 270, 32, .rosa, en: 0.3)], ve: "Una es impropia y la otra, mixto."),
            ]),
            Paso(frases: [
                Frase("¿Y 3/4 se puede hacer mixto? ~No llega a un entero~.", juntar(Trazo.barra(x: 41, y: 80, ancho: 260, alto: 64, partes: 4, llenas: 3, .rosa), Trazo.fraccion(3, 4, x: 171, y: 230, 64, .rosa, en: 1)).fijos, ve: "Una barra con 3 de 4 partes. No está completa."),
                Frase("No hay enteros que sacar: *una propia se queda igual*.", [.texto("se queda en 3/4", 171, 354, 42, .amarillo)], ve: "Se queda en 3/4."),
            ]),
            Paso(frases: [
                Frase("¿Cuál se puede escribir como *número mixto*? Tócala.", juntar(Trazo.fraccion(2, 5, x: 100, y: 86, 54), Trazo.fraccion(4, 9, x: 100, y: 206, 54, .gis, en: 0.3), Trazo.fraccion(8, 5, x: 100, y: 326, 54, .gis, en: 0.6)), ve: "2/5, 4/9 y 8/5, con un lugar para tocar en cada una."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 90), (236, 210), (236, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! 8 quintos pasan de un entero.", casi: "Casi. Esa no llega a un entero: es propia.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y 4/4? Tiene 4 arriba y 4 abajo. ¿Pasa de un entero?", juntar(Trazo.fraccion(4, 4, x: 171, y: 170, 90), [.texto("¿?", 171, 344, 72, .rosa, en: 0.7)]), ve: "4/4 y un signo de interrogación."),
            ], cara: .sorpresa, pose: .baja, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Son las 4 partes de 4: *justo un entero*.", juntar(Trazo.barra(x: 41, y: 90, ancho: 260, alto: 70, partes: 4, llenas: 4), [.texto("4/4 = 1", 171, 246, 66, .amarillo, en: 1.2)]), ve: "Una barra completa. 4/4 = 1."),
                Frase("Pasa igual con ~2/2, 5/5 o 10/10~.", [.texto("2/2 = 5/5 = 1", 171, 340, 50, .rosa)], ve: "2/2 = 5/5 = 1."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 7/4", tipo: .barras(Barras(partes: 4, meta: 7)),
                      guia: "Cada barra es un entero partido en 4.", casi: "Casi. Cuenta los pedazos: deben ser 7.", bien: "Una barra completa y 3 pedazos más."),
            Ejercicio(instruccion: "¿Cuál pasa de un entero?", tipo: .elegir(["3/5", "5/3", "3/3"], correcta: 1),
                      guia: "Compara el de arriba con el de abajo.", casi: "Casi. Busca la que tiene más arriba que abajo.", bien: "5 tercios: 1 entero y sobran 2 tercios."),
            Ejercicio(instruccion: "Llena 1 entero y 2/3", tipo: .barras(Barras(partes: 3, meta: 5)),
                      guia: "¿Cuántos tercios hay en 1 entero?", casi: "Casi. 1 entero son 3 tercios, más 2.", bien: "3 tercios y 2 más: 5/3."),
            Ejercicio(instruccion: "¿Cuál no se puede hacer mixto?", tipo: .elegir(["9/4", "5/8", "7/2"], correcta: 1),
                      guia: "Busca la que no llega a un entero.", casi: "Casi. Esa sí pasa de un entero.", bien: "5/8 es propia: no tiene enteros que sacar."),
            Ejercicio(instruccion: "Ordénalas de menor a mayor", tipo: .ordenar([.init(5, entre: 4), .init(3, entre: 4), .init(7, entre: 4), .init(4, entre: 4)]),
                      guia: "¿Cuál no llega a un entero? ¿Cuál es justo uno?", casi: "Casi. Todas son cuartos: compara los de arriba.", bien: "¡Listo! 4/4 es justo un entero."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(7, 4, x: 46, y: 64, 48), [.texto("=", 98, 74, 38)], mixto(1, 3, 4, x: 152, y: 64, 48, .amarillo), [.linea("M214 24V112", .tenue, grosor: 3)], Trazo.fraccion(3, 4, x: 274, y: 64, 48, .rosa), [.texto("impropia", 52, 130, 21), .texto("mixto", 154, 130, 21, .amarillo), .texto("propia", 274, 130, 21, .rosa)]),
            descripcion: "7/4 es impropia, y como número mixto es 1 entero y 3/4. 3/4 es propia.",
            ideas: [.init(titulo: "Impropia: arriba hay más que abajo.", detalle: "7/4 pasa de un entero"), .init(titulo: "Mixto: enteros y un pedazo.", detalle: "7/4 = 1 3/4")],
            errorComun: "Querer hacer mixta una propia: 3/4 se queda así."),
        sigue: "Sigue: pasar de mixto a impropia.")

    static let deMixtoAImpropia = Leccion(
        titulo: "De mixto a impropia",
        saludo: "Tengo 2 pizzas y 1/3 de otra. ¿Cuántos tercios son?",
        promesa: "Vas a pasar cualquier número mixto a fracción, sin dibujar.",
        idea: "Enteros por el de abajo, más el de arriba.",
        pasos: [
            Paso(frases: [
                Frase("Hay *2 enteros* y ~1/3~. ¿Cuántos tercios son en total?", juntar(tresBarras(2, 1), [.texto("2", 134, 307, 122, .amarillo, en: 1.6)], Trazo.fraccion(1, 3, x: 208, y: 270, 80, .rosa, en: 1.8)).fijos, ve: "Tres barras partidas en 3: dos completas y una con 1 parte. 2 enteros y 1/3."),
            ]),
            Paso(frases: [
                Frase("En cada entero hay *3 tercios*.", juntar(tresBarras(2, 0), [.texto("3", 69, 172, 40, .amarillo, en: 1.2), .texto("3", 173, 172, 40, .amarillo, en: 1.5)]).fijos, ve: "Dos barras completas, cada una con 3 tercios."),
                Frase("En 2 enteros hay 2 veces 3: *2 × 3 = 6*.", [.texto("2 × 3 = 6", 171, 290, 66, .amarillo)], ve: "2 por 3 son 6."),
            ]),
            Paso(frases: [
                Frase("Más ~el que ya había~: 6 + 1 = 7.", juntar(tresBarras(2, 1), [.texto("6 + 1 = 7", 171, 226, 60, .rosa, en: 1.6)]).fijos, ve: "6 más 1 son 7."),
                Frase("Son *7/3*. Abajo sigue el 3: los pedazos no cambiaron.", Trazo.fraccion(7, 3, x: 171, y: 316, 70, .amarillo), ve: "7/3."),
            ]),
            Paso(frases: [
                Frase("Sin dibujar: *el entero por el de abajo*…", juntar(mixto(2, 1, 3, x: 82, y: 150, 70), [.linea("M92 214Q68 236 53 202", .amarillo, grosor: 5, en: 0.7), .linea("M44 216L52 200L67 210", .amarillo, grosor: 5, en: 1.2, dura: 0.2), .texto("×", 34, 250, 40, .amarillo, en: 1.2), .texto("2 × 3", 240, 140, 36, .amarillo, en: 1.5)]).fijos, ve: "2 enteros y 1/3. Una flecha va del 3 al 2, con un por."),
                Frase("…~más el de arriba~. Y abajo, el mismo.", [.linea("M58 98Q70 56 96 82", .rosa, grosor: 5), .linea("M80 84L97 84L98 67", .rosa, grosor: 5, en: 0.5, dura: 0.2), .texto("+", 60, 58, 40, .rosa, en: 0.5), .texto("+ 1", 308, 140, 36, .rosa, en: 0.7), .texto("=", 170, 166, 40, en: 0.8), .linea("M200 156H334", en: 0.9, dura: 0.2), .texto("3", 266, 202, 44, en: 1), .texto("=", 170, 316, 44, en: 1.4)] + Trazo.fraccion(7, 3, x: 266, y: 302, 64, en: 1.6), ve: "Otra flecha va del 2 al 1, con un más. 2 por 3 más 1, sobre 3, es 7/3."),
            ]),
            Paso(frases: [
                Frase("Otro: 3 enteros y 2/5. *3 × 5 = 15*…", juntar(mixto(3, 2, 5, x: 171, y: 90, 66), [.texto("3 × 5 = 15", 171, 216, 52, .amarillo, en: 0.8)]).fijos, ve: "3 enteros y 2/5. 3 por 5 son 15."),
                Frase("…~más 2, 17~. Queda 17/5.", juntar([.texto("15 + 2 = 17", 171, 276, 48, .rosa)], Trazo.fraccion(17, 5, x: 171, y: 346, 50, en: 0.7)), ve: "15 más 2 son 17. 17/5."),
            ]),
            Paso(frases: [
                Frase("Hay 2 1/3 litros y vasos de *1/3 de litro*. ¿Cuántos llenas?", juntar(mixto(2, 1, 3, x: 80, y: 90, 60), [.texto("litros", 80, 172, 30, en: 0.4)], vaso(x: 224, y: 60, lleno: true, .amarillo, en: 0.7), [.texto("1/3 de litro", 244, 172, 30, .amarillo, en: 1)]).fijos, ve: "2 enteros y 1/3 de litros. Al lado, un vaso de 1/3 de litro."),
                Frase("Cada vaso es un tercio. Hay 7 tercios: ~7 vasos~.", juntar(sieteVasos, [.texto("2 × 3 + 1 = 7", 171, 366, 46, .rosa, en: 1.8)]), ve: "Siete vasos: tres de cada entero y uno más. 2 por 3 más 1 son 7."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto es *2 enteros y 3/4*? Tócalo.", juntar(mixto(2, 3, 4, x: 171, y: 54, 52, .amarillo), Trazo.fraccion(11, 4, x: 100, y: 164, 46, en: 0.5), Trazo.fraccion(9, 4, x: 100, y: 258, 46, en: 0.7), Trazo.fraccion(5, 4, x: 100, y: 352, 46, en: 0.9)), ve: "2 enteros y 3/4. Abajo: 11/4, 9/4 y 5/4."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 168), (236, 262), (236, 350)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 2 × 4 = 8, más 3 son 11.", casi: "Casi. Primero 2 × 4. Luego suma los 3.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si en 2 1/3 nomás sumo? 2 más 1 son 3: queda 3/3.", juntar([.texto("2 + 1 = 3", 171, 150, 60)], Trazo.fraccion(3, 3, x: 171, y: 280, 76, .rosa, en: 0.6)), ve: "2 más 1 son 3. 3/3."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("3/3 es ~un solo entero~, y aquí hay más de 2.", juntar([.texto("3/3 = 1", 171, 100, 62, .rosa)], tresBarras(2, 1, y: 160, en: 0.6)).fijos, ve: "3/3 es 1. Arriba había dos barras completas y un pedazo."),
                Frase("Cada entero trae 3 tercios. *Por eso se multiplica*.", [.texto("2 × 3 + 1 = 7", 171, 304, 54, .amarillo)], ve: "2 por 3 más 1 son 7."),
                Frase("Son 7 tercios: ~7/3~, no 3/3.", [.texto("7/3", 171, 380, 66, .rosa)], ve: "7/3."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 2 enteros y 1/4", tipo: .barras(Barras(partes: 4, cuantas: 3, meta: 9)),
                      guia: "En cada entero hay 4 cuartos.", casi: "Casi. 2 enteros son 8 cuartos, más 1.", bien: "2 × 4 + 1 = 9: son 9/4."),
            Ejercicio(instruccion: "Pasa 2 2/5 a quintos, por partes", tipo: .escribir([Cuenta("2 × 5 =", 10), Cuenta("10 + 2 =", 12), Cuenta("2 2/5 =", 12, "/5")]),
                      guia: "Enteros por el de abajo, más el de arriba.", casi: "Casi. Hazlo en orden: multiplica y luego suma.", bien: "2 enteros y 2/5 son 12/5."),
            Ejercicio(instruccion: "Pasa a fracción impropia", tipo: .escribir([Cuenta("1 3/5 =", 8, "/5"), Cuenta("2 1/3 =", 7, "/3"), Cuenta("3 1/2 =", 7, "/2")]),
                      guia: "Enteros por el de abajo, más el de arriba.", casi: "Casi. Multiplica los enteros por el de abajo y suma.", bien: "8/5, 7/3 y 7/2: abajo nunca cambió."),
            Ejercicio(instruccion: "¿Cuál es igual a 4 1/3?", tipo: .elegir(["13/3", "5/3", "8/3"], correcta: 0),
                      guia: "4 × 3, ¿y luego?", casi: "Casi. 4 × 3 = 12, más 1.", bien: "4 × 3 + 1 = 13."),
            Ejercicio(instruccion: "¿Cuántos vasos de 1/4 salen de 3 1/4 litros?", tipo: .escribir([Cuenta("Salen", 13, " vasos")]),
                      guia: "Cada vaso es un cuarto. ¿Cuántos cuartos hay?", casi: "Casi. 3 litros son 12 cuartos, más 1.", bien: "¡Listo! 3 × 4 + 1 = 13."),
        ],
        apunte: Apunte(
            trazos: juntar(mixto(2, 1, 3, x: 60, y: 68, 50, .amarillo), [.texto("=", 124, 80, 38), .texto("2 × 3 + 1", 200, 56, 27), .linea("M144 68H256"), .texto("3", 200, 98, 30), .texto("=", 276, 80, 34)], Trazo.fraccion(7, 3, x: 308, y: 68, 40, .rosa)),
            descripcion: "2 enteros y 1/3 es 2 por 3 más 1, sobre 3: 7/3.",
            ideas: [.init(titulo: "Enteros por el de abajo, más el de arriba.", detalle: "2 1/3: 2 × 3 + 1 = 7"), .init(titulo: "Abajo se queda el mismo número.", detalle: "2 1/3 = 7/3")],
            errorComun: "Sumar el entero sin multiplicarlo."),
        sigue: "Sigue: el camino de regreso, dividiendo.")

    static let deImpropiaAMixto = Leccion(
        titulo: "De impropia a mixto",
        saludo: "Ahora al revés: hay 7/3. ¿Cuántos enteros salen?",
        promesa: "Vas a sacar los enteros de cualquier fracción impropia.",
        idea: "Divide: lo que cabe y lo que sobra.",
        pasos: [
            Paso(frases: [
                Frase("Son *7 tercios* sueltos. Con 3 se arma un entero.", juntar(Trazo.barra(x: 31, y: 70, ancho: 280, alto: 54, partes: 7, llenas: 7), [.texto("7/3", 171, 190, 54, .amarillo, en: 1.2)]).fijos, ve: "Siete pedazos iguales en fila. 7/3."),
                Frase("Salen *2 enteros* y ~sobra 1 pedazo~.", juntar(tresBarras(2, 1, y: 236), [.texto("2 enteros", 120, 344, 32, .amarillo, en: 1.6), .texto("sobra 1", 276, 344, 30, .rosa, en: 1.8)]), ve: "Con los 7 pedazos se llenan dos barras y sobra 1."),
            ]),
            Paso(frases: [
                Frase("Sin dibujar: ¿cuántas veces *cabe el 3 en el 7*?", [Trazo.texto("7 ÷ 3", 171, 90, 70).comoFijo], ve: "7 ÷ 3."),
                Frase("Cabe *2 veces*: esos son los enteros.", [Trazo.texto("cabe 2", 92, 180, 46, .amarillo).comoFijo, Trazo.texto("2", 116, 334, 100, .amarillo, en: 0.7).comoFijo], ve: "Cabe 2. Un 2."),
                Frase("Y ~sobra 1~: es el de arriba. Abajo sigue el 3.", juntar([.texto("sobra 1", 252, 180, 44, .rosa)], Trazo.fraccion(1, 3, x: 194, y: 304, 70, .rosa, en: 0.7)), ve: "Sobra 1. Al lado del 2 va 1/3."),
            ]),
            Paso(frases: [
                Frase("Otro: *17/5*. El 5 cabe 3 veces en 17, y son 15.", [.texto("17 ÷ 5", 171, 90, 62), .texto("cabe 3", 171, 166, 48, .amarillo, en: 0.6), .texto("3 × 5 = 15", 171, 230, 44, .amarillo, en: 1)].fijos, ve: "17 entre 5: cabe 3, porque 3 por 5 son 15."),
                Frase("De 15 a 17 ~sobran 2~. Son 3 enteros y 2/5.", juntar([.texto("sobran 2", 92, 330, 40, .rosa)], mixto(3, 2, 5, x: 250, y: 318, 58, en: 0.6)), ve: "Sobran 2. 3 enteros y 2/5."),
            ]),
            Paso(frases: [
                Frase("¿Quedó bien? Regrésalo: *2 × 3 + 1 = 7*.", juntar(mixto(2, 1, 3, x: 171, y: 100, 76), [.texto("2 × 3 + 1 = 7", 171, 236, 50, .amarillo, en: 0.8)]).fijos, ve: "2 enteros y 1/3. 2 por 3 más 1 son 7."),
                Frase("¡Otra vez ~7/3~! Entonces está bien.", juntar(Trazo.fraccion(7, 3, x: 130, y: 326, 60, .rosa), [.palomita(238, 326, .rosa, en: 0.6)]), ve: "7/3, con una palomita."),
            ]),
            Paso(frases: [
                Frase("Si no sobra nada, *quedan puros enteros*: 8/4 = 2.", juntar(Trazo.barra(x: 26, y: 90, ancho: 136, alto: 54, partes: 4, llenas: 4), Trazo.barra(x: 180, y: 90, ancho: 136, alto: 54, partes: 4, llenas: 4, en: 0.4), [.texto("8/4 = 2", 171, 260, 72, .amarillo, en: 1.5)]), ve: "Dos barras completas. 8/4 es 2."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto es *5/2* en número mixto? Tócalo.", juntar(
                    [.texto("5/2", 171, 72, 56, .amarillo)],
                    mixto(5, 1, 2, x: 90, y: 150, 46, en: 0.5), mixto(2, 1, 2, x: 90, y: 236, 46, en: 0.7), mixto(1, 2, 5, x: 90, y: 322, 46, en: 0.9)), ve: "5/2. Abajo: 5 enteros y 1/2, 2 enteros y 1/2, 1 entero y 2/5."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 150), (236, 236), (236, 322)], correcto: 1, marca: "sí",
                              bien: "¡Eso! El 2 cabe 2 veces en 5, y sobra 1.", casi: "Casi. ¿Cuántas veces cabe el 2 en 5? ¿Y cuánto sobra?")),
            Paso(voz: .estela, frases: [
                Frase("Si el 3 cabe 2 veces en 7, digo que 7/3 es 2 y ya, ¿no?", [.texto("7/3 = 2", 171, 220, 80, .rosa)], ve: "7/3 = 2."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Con 2 enteros solo juntas *6 tercios*.", juntar(tresBarras(2, 0), [.texto("2 = 6/3", 171, 212, 58, .amarillo, en: 1.2)]).fijos, ve: "Dos barras completas: 6/3."),
                Frase("Te falta ~el pedacito que sobró~: 2 enteros y 1/3.", mixto(2, 1, 3, x: 171, y: 316, 76, .rosa), ve: "2 enteros y 1/3."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 7/3 y mira cuántos enteros salen", tipo: .barras(Barras(partes: 3, cuantas: 3, meta: 7)),
                      guia: "Cuenta 7 pedazos.", casi: "Casi. Deben ser 7 pedazos en total.", bien: "2 enteros y sobra 1/3."),
            Ejercicio(instruccion: "Pasa 11/4 a mixto, por partes", tipo: .escribir([Cuenta("El 4 en 11 cabe", 2, " veces"), Cuenta("11 − 8 =", 3), Cuenta("11/4 = 2", 3, "/4")]),
                      guia: "4, 8, 12… ¿Cuál no se pasa de 11?", casi: "Casi. 2 veces 4 son 8. ¿Cuánto sobra?", bien: "Cabe 2 y sobran 3."),
            Ejercicio(instruccion: "¿Cuántos pedazos sobran?", tipo: .escribir([Cuenta("7/3 = 2", 1, "/3"), Cuenta("9/4 = 2", 1, "/4"), Cuenta("8/5 = 1", 3, "/5")]),
                      guia: "El entero ya está. Quita lo que ocupa.", casi: "Casi. Quita los enteros y cuenta lo que queda.", bien: "Sobraban 1, 1 y 3."),
            Ejercicio(instruccion: "¿Cuál es igual a 13/4?", tipo: .elegir(["3 1/4", "1 3/4", "4 1/3"], correcta: 0),
                      guia: "¿Cuántas veces cabe el 4 en 13?", casi: "Casi. Cabe 3 veces, son 12, y sobra 1.", bien: "3 × 4 + 1 = 13."),
            Ejercicio(instruccion: "Una película dura 9/4 de hora", tipo: .escribir([Cuenta("Horas completas:", 2), Cuenta("Y sobra", 1, "/4 de hora")]),
                      guia: "En una hora hay 4 cuartos.", casi: "Casi. ¿Cuántas veces cabe el 4 en 9?", bien: "¡Listo! 2 horas y cuarto."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(7, 3, x: 46, y: 64, 48), [.texto("=", 96, 74, 38)], mixto(2, 1, 3, x: 154, y: 64, 50, .amarillo), [.texto("7 ÷ 3", 270, 46, 32), .texto("cabe 2", 270, 84, 26, .amarillo), .texto("sobra 1", 270, 118, 26, .rosa)]),
            descripcion: "7/3 es 2 enteros y 1/3: el 3 cabe 2 veces en 7 y sobra 1.",
            ideas: [.init(titulo: "Divide: cuántas veces cabe es el entero.", detalle: "7 ÷ 3 cabe 2 veces"), .init(titulo: "Lo que sobra va arriba.", detalle: "Sobra 1: 7/3 = 2 1/3")],
            errorComun: "Olvidar lo que sobra: 7/3 no es 2."),
        sigue: "Sigue: la misma fracción con números más chicos.")

    static let hazlaMasSimple = Leccion(
        titulo: "Hazla más simple",
        saludo: "¿6/8 o 3/4? Hoy vas a ver que son lo mismo.",
        promesa: "Vas a escribir una fracción con los números más chicos posibles.",
        idea: "Divide arriba y abajo entre el mismo número.",
        pasos: [
            Paso(frases: [
                Frase("De 8 rebanadas comí *6*: son 6/8.", juntar(Trazo.barra(x: 26, y: 70, ancho: 220, alto: 60, partes: 8, llenas: 6), Trazo.fraccion(6, 8, x: 296, y: 104, 48, .amarillo, en: 1)).fijos, ve: "Una barra de 8 partes con 6 pintadas: 6/8."),
                Frase("Si junto las rebanadas de dos en dos, son ~3 de 4~.", juntar(Trazo.barra(x: 26, y: 230, ancho: 220, alto: 60, partes: 4, llenas: 3, .rosa), Trazo.fraccion(3, 4, x: 296, y: 264, 48, .rosa, en: 1)), ve: "La misma barra en 4 partes con 3 pintadas: 3/4. Llega al mismo lugar."),
            ]),
            Paso(frases: [
                Frase("¿Cómo se hace sin dibujar? Divido *arriba entre 2*.", juntar(Trazo.fraccion(6, 8, x: 66, y: 210, 80).fijos, [Trazo.linea("M218 210H292", en: 0.5, dura: 0.2).comoFijo, .linea("M96 150Q170 92 236 146M236 146l-4-20M236 146l-20-2", .amarillo, en: 0.8), .texto("÷ 2", 166, 90, 40, .amarillo, en: 1.1), .texto("3", 255, 196, 80, .amarillo, en: 1.5)]), ve: "6/8. Arriba, 6 ÷ 2 = 3."),
                Frase("Y ~abajo entre 2~ también. ¡Es 3/4!", [.linea("M96 290Q170 346 236 292M236 292l-20 2M236 292l-4 20", .rosa), .texto("÷ 2", 166, 378, 40, .rosa, en: 0.4), .texto("4", 255, 276, 80, .rosa, en: 0.8)], ve: "Abajo, 8 ÷ 2 = 4. Queda 3/4."),
            ]),
            Paso(frases: [
                Frase("Siempre se divide entre *el mismo número*.", juntar(Trazo.fraccion(6, 8, x: 76, y: 100, 56), [.texto("=", 156, 112, 44)], Trazo.fraccion(3, 4, x: 236, y: 100, 56, .amarillo, en: 0.6)), ve: "6/8 = 3/4."),
                Frase("Si solo divides arriba, ~ya es otra cantidad~.", juntar(Trazo.fraccion(6, 8, x: 76, y: 280, 56), [.texto("=", 156, 292, 44)], Trazo.fraccion(3, 8, x: 236, y: 280, 56, .rosa, en: 0.5), [.tacha(196, 280, y: 280, .gis, en: 1.4)]), ve: "6/8 = 3/8, tachado."),
            ]),
            Paso(frases: [
                Frase("¿Entre cuáles se reparte el 6 *sin que sobre*? 1, 2, 3 y 6.", [.texto("6:  1, 2, 3, 6", 171, 90, 50, .amarillo)].fijos, ve: "El 6 se divide entre 1, 2, 3 y 6."),
                Frase("Entre 4 no se puede: ~sobran 2~.", [.texto("6 ÷ 4: sobran 2", 171, 160, 36, .rosa)], ve: "6 entre 4: sobran 2."),
                Frase("El 8, entre 1, 2, 4 y 8. *El 2 sirve para los dos*.", [.texto("8:  1, 2, 4, 8", 171, 250, 50, .amarillo), .texto("entre 2", 171, 350, 60, en: 0.8)], ve: "El 8 se divide entre 1, 2, 4 y 8. El 2 está en las dos listas."),
            ]),
            Paso(frases: [
                Frase("Más rápido: prueba en orden. ¿Los dos son pares? *Entre 2*.", [.texto("÷ 2", 66, 100, 54, .amarillo), .texto("6 y 8: pares", 226, 98, 34, en: 0.5)].fijos, ve: "Entre 2, si los dos son pares, como 6 y 8."),
                Frase("¿Sus cifras suman un número de la tabla del 3? ~Entre 3~.", [.texto("÷ 3", 66, 210, 54, .rosa), .texto("12: 1 + 2 = 3", 226, 190, 32, en: 0.5), .texto("18: 1 + 8 = 9", 226, 232, 32, en: 1)].fijos, ve: "Entre 3: en el 12, 1 más 2 son 3. En el 18, 1 más 8 son 9."),
                Frase("¿Los dos terminan en 0 o en 5? *Entre 5*.", [.texto("÷ 5", 66, 330, 54, .amarillo), .texto("10 y 15", 226, 328, 34, en: 0.5)], ve: "Entre 5, si terminan en 0 o en 5, como 10 y 15."),
            ]),
            Paso(frases: [
                Frase("En 12/18 los dos son pares. *Entre 2* queda 6/9.", juntar(Trazo.fraccion(12, 18, x: 60, y: 140, 54).fijos, [Trazo.flecha(110, 140, 140, 140, .gis, en: 0.5).comoFijo], Trazo.fraccion(6, 9, x: 180, y: 140, 54, .amarillo, en: 0.8).fijos, [.texto("÷ 2", 122, 72, 32, .amarillo, en: 1.4)]), ve: "12/18, entre 2, 6/9."),
                Frase("Prueba otra vez: ~entre 3~ es 2/3. Ya no se puede más.", juntar([.flecha(212, 140, 242, 140, .gis)], Trazo.fraccion(2, 3, x: 284, y: 140, 54, .rosa, en: 0.4), [.texto("÷ 3", 230, 72, 32, .rosa, en: 1)]).fijos, ve: "Entre 3, 2/3."),
                Frase("2, 3, 5, 7, 11… son *primos*. En 2.º verás por qué bastan.", [.texto("primos", 171, 290, 50, .amarillo), .texto("2, 3, 5, 7, 11…", 171, 354, 42, en: 0.5)], ve: "Primos: 2, 3, 5, 7, 11 y siguen."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *4/10* con números más chicos? Tócalo.", juntar(
                    [.texto("4/10", 171, 72, 56, .amarillo)],
                    Trazo.fraccion(2, 5, x: 104, y: 150, 42, en: 0.5), Trazo.fraccion(4, 5, x: 104, y: 238, 42, en: 0.7), Trazo.fraccion(1, 10, x: 104, y: 326, 42, en: 0.9)), ve: "4/10. Abajo, 2/5, 4/5 y 1/10."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 150), (236, 238), (236, 326)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 4 entre 2 y 10 entre 2.", casi: "Casi. Divide los dos entre el mismo número.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y 3/5? Busco y busco, y nada cabe en los dos.", juntar(Trazo.fraccion(3, 5, x: 171, y: 170, 90), [.texto("¿?", 171, 344, 72, .rosa, en: 0.7)]), ve: "3/5 y un signo de interrogación."),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Porque ya no se puede! *Solo el 1* está en las dos listas.", [.texto("3:  1, 3", 171, 120, 50), .texto("5:  1, 5", 171, 200, 50, en: 0.5)], ve: "El 3 se divide entre 1 y 3. El 5, entre 1 y 5."),
                Frase("Ya está en su forma ~más simple~.", Trazo.fraccion(3, 5, x: 171, y: 310, 76, .rosa), ve: "3/5."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena lo mismo que 4/8, sin usar 8", tipo: .jarra(Jarra(libreDesde: 1, meta: 1, de: 2, exacta: false, evita: 8)),
                      guia: "4 de 8 es la mitad. ¿Con menos partes?", casi: "Casi. Debe quedar a la mitad, con otro número de partes.", bien: "¡El mismo nivel! La más simple es 1/2."),
            Ejercicio(instruccion: "¿Entre cuál divides 9/12?", tipo: .elegir(["Entre 2", "Entre 3", "Entre 4"], correcta: 1),
                      guia: "¿Los dos son pares? Si no, prueba con el que sigue.", casi: "Casi. Tiene que servir para los dos, no solo para uno.", bien: "9 entre 3 son 3, y 12 entre 3 son 4: 3/4."),
            Ejercicio(instruccion: "Hazla más simple", tipo: .escribir([Cuenta("2/4 =", 1, "/2"), Cuenta("6/9 =", 2, "/3"), Cuenta("5/10 =", 1, "/2")]),
                      guia: "¿Entre cuánto se dividió el de abajo? Haz lo mismo arriba.", casi: "Casi. Mira cómo cambió el número de abajo.", bien: "1/2, 2/3 y 1/2."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(6, entre: 8), .init(3, entre: 4)), Par(.init(1, entre: 2), .init(4, entre: 6)), Par(.init(2, entre: 10), .init(1, entre: 5))]),
                      guia: "Haz más simple la que se pueda y compara.", casi: "Casi. 4/6 es 2/3, y 2/10 es 1/5.", bien: "¡Muy bien! Dos parejas valían lo mismo."),
            Ejercicio(instruccion: "Hasta la más simple", tipo: .escribir([Cuenta("8/12 =", 2, "/3"), Cuenta("10/15 =", 2, "/3"), Cuenta("75/100 =", 3, "/4")]),
                      guia: "Prueba en orden: entre 2, entre 3, entre 5. Y vuelve a probar.", casi: "Casi. ¿Entre cuánto se dividió el de abajo? Lo mismo arriba.", bien: "¡Listo! Eso te va a servir con los decimales."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(6, 8, x: 70, y: 66, 50), Trazo.fraccion(3, 4, x: 232, y: 66, 50, .amarillo), [.linea("M100 36Q150 12 200 34M200 34l-16-8M200 34l-14 10", .rosa), .texto("÷ 2", 150, 50, 28, .rosa), .linea("M100 104Q150 130 200 106M200 106l-14-10M200 106l-16 8", .rosa), .texto("÷ 2", 150, 106, 28, .rosa)]),
            descripcion: "6/8: arriba entre 2 y abajo entre 2 queda 3/4.",
            ideas: [.init(titulo: "Divide los dos entre el mismo número.", detalle: "Prueba en orden: entre 2, entre 3, entre 5…"), .init(titulo: "Si nada cabe en los dos, terminaste.", detalle: "3/5 ya es la más simple")],
            errorComun: "Dividir solo el número de arriba."),
        sigue: "Sigue: ¿qué quiere decir el punto?")

    static let loQueDiceElPunto = Leccion(
        titulo: "Lo que dice el punto",
        saludo: "0.7, 0.25, 0.07… ¿Qué dice cada número después del punto?",
        promesa: "Vas a leer cualquier decimal y a saber qué fracción es.",
        idea: "Después del punto: décimos y luego centésimos.",
        pasos: [
            Paso(frases: [
                Frase("Parto un entero en 10. Cada pedazo es *un décimo*.", juntar(Trazo.barra(x: 31, y: 90, ancho: 280, alto: 70, partes: 10, llenas: 1), Trazo.fraccion(1, 10, x: 90, y: 262, 64, .amarillo, en: 1.2)).fijos, ve: "Una barra de 10 partes con una pintada: 1/10."),
                Frase("Con punto se escribe ~0.1~.", [.texto("=", 162, 276, 54), .texto("0.1", 254, 284, 84, .rosa, en: 0.4)], ve: "= 0.1."),
            ]),
            Paso(frases: [
                Frase("Si tomo *7 pedazos*, son 7 décimos.", juntar(Trazo.barra(x: 31, y: 90, ancho: 280, alto: 70, partes: 10, llenas: 7), Trazo.fraccion(7, 10, x: 90, y: 262, 64, .amarillo, en: 1.2)).fijos, ve: "La barra con 7 partes pintadas: 7/10."),
                Frase("Son ~0.7~. El primer lugar es el de los décimos.", [.texto("=", 162, 276, 54), .texto("0.7", 254, 284, 84, .rosa, en: 0.4)], ve: "= 0.7."),
            ]),
            Paso(frases: [
                Frase("¿Y si parto *cada décimo en 10*? Salen 100 pedacitos.", [Trazo.linea(cuadricula(6), dura: 0.3), Trazo.linea(cuadricula(5), grosor: 2, en: 0.3, dura: 1.4)].fijos, ve: "Un cuadrado partido en 100 cuadritos."),
                Frase("Cada uno es ~un centésimo~: 0.01.", [relleno(71, 40, 20, 20, .rosa), .texto("0.01", 171, 340, 84, .rosa, en: 0.5)], ve: "Un cuadrito pintado: 0.01."),
            ]),
            Paso(frases: [
                Frase("En 0.25 hay *2 décimos*…", [Trazo.texto("0.", 92, 150, 110).comoFijo, .texto("2", 176, 150, 110, .amarillo, en: 0.4), .texto("5", 256, 150, 110, en: 0.6), .texto("décimos", 128, 216, 28, .amarillo, en: 1), .flecha(176, 190, 176, 168, en: 1.2)], ve: "0.25: el 2 son los décimos."),
                Frase("…y ~5 centésimos~.", [.texto("centésimos", 262, 216, 28, .rosa), .flecha(256, 190, 256, 168, .rosa, en: 0.3)], ve: "El 5 son los centésimos."),
                Frase("2 décimos son 20 centésimos. Más 5: *25 centésimos*.", juntar(Trazo.fraccion(25, 100, x: 171, y: 314, 66, .amarillo)), ve: "25/100."),
            ]),
            Paso(frases: [
                Frase("El cero de en medio importa: 0.07 son *7 centésimos*.", juntar([.texto("0.07 =", 100, 116, 60)], Trazo.fraccion(7, 100, x: 262, y: 100, 54, .amarillo, en: 0.6)), ve: "0.07 = 7/100."),
                Frase("El cero del final, no: ~0.70~ es lo mismo que 0.7.", [.texto("0.70 = 0.7", 171, 300, 66, .rosa)], ve: "0.70 = 0.7."),
            ]),
            Paso(frases: [
                Frase("¿Qué cifra está en el lugar de *los décimos*? Toca abajo de ella.",
                      [.texto("0", 80, 200, 130), .texto(".", 128, 200, 130), .texto("4", 182, 200, 130), .texto("7", 270, 200, 130)], ve: "El número 0.47 en grande, con un lugar para tocar debajo de cada cifra."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(80, 262), (182, 262), (270, 262)], correcto: 1, marca: "1/10",
                              bien: "¡Eso! 4 décimos. El 7 está en los centésimos.", casi: "Casi. Los décimos van justo después del punto.")),
            Paso(voz: .estela, frases: [
                Frase("0.25 es mayor que 0.5, porque 25 es mayor que 5, ¿no?", [.texto("0.25", 92, 230, 74), .texto("o", 188, 224, 40, en: 0.5), .texto("0.5", 270, 230, 74, en: 0.7)], ve: "0.25 o 0.5."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Compara primero los décimos: *0.5* tiene 5 y ~0.25~ solo 2.", juntar(
                    [.texto("0.5", 60, 98, 44, .amarillo)], Trazo.barra(x: 110, y: 64, ancho: 210, alto: 50, partes: 10, llenas: 5, en: 0.3),
                    [.texto("0.25", 56, 198, 44, .rosa, en: 1.3), Trazo(forma: .relleno("M110 164h52.5v50h-52.5z"), tinta: .rosa, inicio: 2.2)], Trazo.barra(x: 110, y: 164, ancho: 210, alto: 50, partes: 10, llenas: 0, en: 1.5)).fijos, ve: "Dos barras de 10 partes: 0.5 llega más lejos que 0.25."),
                Frase("Gana *0.5*, aunque tenga menos cifras.", [.texto("0.5 > 0.25", 171, 330, 64)], ve: "0.5 es mayor que 0.25."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 0.7 de la jarra", tipo: .jarra(Jarra(partes: 10, meta: 7, regla: true)),
                      guia: "Está partida en décimos.", casi: "Casi. 0.7 son 7 décimos.", bien: "0.7 son 7 de 10 partes."),
            Ejercicio(instruccion: "¿Cómo se lee 0.03?", tipo: .elegir(["3 décimos", "3 centésimos", "3 enteros"], correcta: 1),
                      guia: "¿En qué lugar está el 3?", casi: "Casi. Cuenta los lugares después del punto.", bien: "Segundo lugar: centésimos."),
            Ejercicio(instruccion: "¿Cuántas partes son?", tipo: .escribir([Cuenta("0.9 =", 9, "/10"), Cuenta("0.25 =", 25, "/100"), Cuenta("0.07 =", 7, "/100")]),
                      guia: "Un lugar: décimos. Dos lugares: centésimos.", casi: "Casi. Léelo en voz alta y escríbelo igual.", bien: "9 décimos, 25 centésimos y 7 centésimos."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(decimal: 0.25), .init(decimal: 0.5)), Par(.init(decimal: 0.07), .init(decimal: 0.7)), Par(.init(decimal: 0.3), .init(decimal: 0.28))]),
                      guia: "Empieza por comparar los décimos.", casi: "Casi. Tener más cifras no lo hace mayor.", bien: "¡Muy bien! Importa el lugar, no cuántas cifras tiene."),
            Ejercicio(instruccion: "Ahora escríbelo con punto", tipo: .escribir([Cuenta("3/10 =", decimal: 0.3), Cuenta("45/100 =", decimal: 0.45), Cuenta("6/100 =", decimal: 0.06)]),
                      guia: "Décimos: un lugar. Centésimos: dos lugares.", casi: "Casi. 6 centésimos necesitan un cero antes.", bien: "¡Listo! Ya sabes leer el punto."),
        ],
        apunte: Apunte(
            trazos: [.texto("0.47", 84, 84, 74), .linea("M98 98v16", .amarillo), .texto("4 décimos", 226, 50, 30, .amarillo), .texto("7 centésimos", 236, 100, 30, .rosa), .linea("M133 98v16", .rosa)],
            descripcion: "En 0.47 hay 4 décimos y 7 centésimos.",
            ideas: [.init(titulo: "Un lugar: décimos. Dos: centésimos.", detalle: "0.7 = 7/10 y 0.25 = 25/100"), .init(titulo: "Compara primero los décimos.", detalle: "0.5 > 0.25")],
            errorComun: "Pensar que gana el que tiene más cifras."),
        sigue: "Sigue: pasar una fracción a decimal.")

    static let diezOCien = Leccion(
        titulo: "A decimal, con 10 o 100",
        saludo: "Si abajo hay un 10 o un 100, ya casi es un decimal.",
        promesa: "Vas a convertir fracciones cambiando el número de abajo.",
        idea: "Haz que abajo quede 10 o 100.",
        pasos: [
            Paso(frases: [
                Frase("Esta es fácil: 7/10 son 7 décimos, *0.7*.", juntar(Trazo.fraccion(7, 10, x: 96, y: 110, 60), [.texto("= 0.7", 226, 126, 60, .amarillo, en: 0.8)]), ve: "7/10 = 0.7."),
                Frase("¿Y ~3/5~? Abajo no hay un 10.", juntar(Trazo.fraccion(3, 5, x: 96, y: 290, 60, .rosa), [.texto("= ¿?", 226, 306, 60, .rosa, en: 0.7)]), ve: "3/5 = ¿?"),
            ]),
            Paso(frases: [
                Frase("¿Por cuánto multiplico el 5 *para llegar a 10*? Por 2.", juntar(Trazo.fraccion(3, 5, x: 66, y: 190, 74).fijos, [Trazo.linea("M210 190H300", en: 0.4, dura: 0.2).comoFijo, .linea("M96 268Q170 322 236 270M236 270l-20 2M236 270l-4 20", .amarillo, en: 0.7), .texto("× 2", 166, 346, 40, .amarillo, en: 1), .texto("10", 255, 252, 74, .amarillo, en: 1.4)]), ve: "3/5. Abajo, 5 × 2 = 10."),
                Frase("Arriba hago ~lo mismo~: 3 por 2 son 6.", [.linea("M96 132Q170 78 236 128M236 128l-4-20M236 128l-20-2", .rosa), .texto("× 2", 166, 76, 40, .rosa, en: 0.4), .texto("6", 255, 176, 74, .rosa, en: 0.8)], ve: "Arriba, 3 × 2 = 6. Queda 6/10."),
                Frase("6 décimos: *0.6*.", [.texto("0.6", 156, 204, 46, .amarillo)], ve: "0.6."),
            ]),
            Paso(frases: [
                Frase("¿Por qué arriba también? Para que *valga lo mismo*.", juntar(
                    Trazo.barra(x: 26, y: 80, ancho: 230, alto: 56, partes: 5, llenas: 3), Trazo.fraccion(3, 5, x: 298, y: 112, 42, en: 0.8),
                    Trazo.barra(x: 26, y: 210, ancho: 230, alto: 56, partes: 10, llenas: 6, .rosa, en: 1.2), Trazo.fraccion(6, 10, x: 298, y: 242, 42, en: 2)), ve: "Una barra de 5 partes con 3 pintadas y otra de 10 con 6. Llegan al mismo lugar."),
            ]),
            Paso(frases: [
                Frase("Con 3/4 no llego a 10, pero sí *a 100*: por 25.", juntar(Trazo.fraccion(3, 4, x: 60, y: 190, 70).fijos, [Trazo.linea("M196 190H306", en: 0.4, dura: 0.2).comoFijo, .linea("M90 266Q164 320 226 268M226 268l-20 2M226 268l-4 20", .amarillo, en: 0.7), .texto("× 25", 158, 344, 38, .amarillo, en: 1), .texto("100", 251, 248, 66, .amarillo, en: 1.4)]), ve: "3/4. Abajo, 4 × 25 = 100."),
                Frase("Arriba también: ~3 por 25 son 75~.", [.linea("M90 132Q164 78 226 128M226 128l-4-20M226 128l-20-2", .rosa), .texto("× 25", 158, 76, 38, .rosa, en: 0.4), .texto("75", 251, 176, 66, .rosa, en: 0.8)], ve: "Arriba, 3 × 25 = 75. Queda 75/100."),
                Frase("75 centésimos: *0.75*.", [.texto("0.75", 146, 204, 42, .amarillo)], ve: "0.75."),
            ]),
            Paso(frases: [
                Frase("¿Cómo supe que era 25? Porque *100 entre 4* son 25.", [.texto("100 ÷ 4 = 25", 171, 150, 56, .amarillo)], ve: "100 ÷ 4 = 25."),
                Frase("Siempre sirve: el ~10 o el 100~ entre el de abajo.", [.texto("10 ÷ 5 = 2", 171, 260, 50, .rosa), .texto("100 ÷ 20 = 5", 171, 334, 50, .rosa, en: 0.5)], ve: "10 ÷ 5 = 2. 100 ÷ 20 = 5."),
            ]),
            Paso(frases: [
                Frase("Un atajo: 100 tiene 2 ceros. El punto *se recorre 2* a la izquierda.", juntar(Trazo.fraccion(75, 100, x: 66, y: 86, 46), recorre("0.75", x: 160, y: 104, izquierda: true, .amarillo, en: 0.5)).fijos, ve: "75/100. El punto da dos saltos a la izquierda: 0.75."),
                Frase("Si quedan huecos, se llenan con 0: 7/100 es ~0.07~.", juntar(Trazo.fraccion(7, 100, x: 66, y: 226, 46), recorre("0.07", x: 160, y: 244, izquierda: true, .rosa, en: 0.5)).fijos, ve: "7/100. El punto da dos saltos y queda un hueco, que se llena con cero: 0.07."),
                Frase("Cada salto divide entre 10. *Dos saltos, entre 100*.", [.texto("entre 10, entre 10", 171, 372, 38, .amarillo)], ve: "Entre 10 y otra vez entre 10."),
            ]),
            Paso(frases: [
                Frase("Para que *2/5* tenga un 10 abajo, ¿por cuánto va? Tócalo.", juntar(
                    [.texto("2/5", 171, 78, 56, .amarillo)],
                    zip(["× 5", "× 10", "× 2"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 54, en: 0.5 + Double($1) * 0.2) }), ve: "2/5. Abajo, por 5, por 10 y por 2."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(240, 162), (240, 246), (240, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! 2/5 es lo mismo que 4/10: 0.4.", casi: "Casi. ¿Por cuánto multiplicas 5 para llegar a 10?")),
            Paso(voz: .estela, frases: [
                Frase("¿Y 1/3? Ningún número por 3 da 10. ¡Ni 100!", [.texto("3 × 3 = 9", 171, 150, 58), .texto("3 × 4 = 12", 171, 240, 58, .rosa, en: 0.5)], ve: "3 × 3 = 9. 3 × 4 = 12."),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Muy bien visto! Con 1/3 *no se puede llegar*.", [.texto("3 × 33 = 99", 171, 130, 54, .amarillo), .texto("3 × 34 = 102", 171, 206, 54, .amarillo, en: 0.5)], ve: "3 × 33 = 99. 3 × 34 = 102."),
                Frase("Para esas hay otro camino: ~dividir~. Es la próxima clase.", [.texto("1 ÷ 3", 171, 330, 76, .rosa)], ve: "1 ÷ 3."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Llena 3/5 y lee la regla", tipo: .jarra(Jarra(partes: 5, meta: 3, regla: true)),
                      guia: "Llena la jarra y fíjate qué decimal marca.", casi: "Casi. Son 3 partes de las 5.", bien: "3/5 = 6/10 = 0.6. Es el mismo nivel."),
            Ejercicio(instruccion: "Haz que abajo quede 10", tipo: .escribir([Cuenta("1/2 =", 5, "/10"), Cuenta("4/5 =", 8, "/10"), Cuenta("2/5 =", 4, "/10")]),
                      guia: "¿Por cuánto se multiplicó el de abajo? Lo mismo arriba.", casi: "Casi. Divide 10 entre el de abajo y multiplica arriba.", bien: "0.5, 0.8 y 0.4."),
            Ejercicio(instruccion: "Haz que abajo quede 100", tipo: .escribir([Cuenta("1/4 =", 25, "/100"), Cuenta("3/20 =", 15, "/100"), Cuenta("7/50 =", 14, "/100")]),
                      guia: "Divide 100 entre el número de abajo.", casi: "Casi. 100 entre 20 son 5, y 100 entre 50 son 2.", bien: "0.25, 0.15 y 0.14."),
            Ejercicio(instruccion: "Recorre el punto", tipo: .escribir([Cuenta("45/100 =", decimal: 0.45), Cuenta("6/10 =", decimal: 0.6), Cuenta("3/100 =", decimal: 0.03)]),
                      guia: "¿Cuántos ceros hay abajo? Esos lugares se recorre.", casi: "Casi. Cuenta los ceros y llena los huecos con 0.", bien: "Dos ceros, dos lugares. Un cero, uno."),
            Ejercicio(instruccion: "Escribe el decimal", tipo: .escribir([Cuenta("1/4 =", decimal: 0.25), Cuenta("2/5 =", decimal: 0.4), Cuenta("11/20 =", decimal: 0.55)]),
                      guia: "Haz que abajo quede 10 o 100, y recorre el punto.", casi: "Casi. Escribe en papel la fracción con 10 o 100.", bien: "¡Listo! Y sin hacer una división larga."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(3, 4, x: 48, y: 66, 46), Trazo.fraccion(75, 100, x: 186, y: 66, 46, .amarillo), [.linea("M74 38Q110 16 144 36M144 36l-16-6M144 36l-12 10", .rosa), .texto("× 25", 108, 54, 24, .rosa), .linea("M74 104Q110 128 144 106M144 106l-12-10M144 106l-16 6", .rosa), .texto("× 25", 108, 106, 24, .rosa), .texto("= 0.75", 276, 78, 38, .amarillo)]),
            descripcion: "3/4: arriba y abajo por 25 queda 75/100, que es 0.75.",
            ideas: [.init(titulo: "Busca cómo llegar a 10 o a 100.", detalle: "100 ÷ 4 = 25: multiplica por 25"), .init(titulo: "Arriba por lo mismo, y recorre el punto.", detalle: "3 × 25 = 75: 75/100 = 0.75")],
            errorComun: "Cambiar solo el número de abajo."),
        sigue: "Sigue: un camino que sirve con todas.")

    static let aDecimalDividiendo = Leccion(
        titulo: "A decimal, dividiendo",
        saludo: "Este camino sirve con todas las fracciones. ¡Todas!",
        promesa: "Vas a hacer la división paso a paso hasta llegar al decimal.",
        idea: "La raya de la fracción es una división.",
        pasos: [
            Paso(frases: [
                Frase("*La raya* de una fracción quiere decir dividir.", juntar(
                    Trazo.fraccion(3, 4, x: 76, y: 100, 74), [.linea("M44 100H108", .amarillo, grosor: 8, en: 0.8, dura: 0.3), .texto("=", 150, 114, 52, en: 1.1), .texto("3 ÷ 4", 250, 116, 60, .amarillo, en: 1.4)]).fijos, ve: "3/4 = 3 ÷ 4."),
                Frase("Se acomoda así: ~adentro el 3~, afuera el 4.", [.linea("M136 330V262H270", .gis), .texto("4", 106, 316, 62, en: 0.4), .texto("3", 176, 316, 62, .rosa, en: 0.7)], ve: "La casita de dividir: 4 afuera y 3 adentro."),
            ]),
            Paso(frases: [
                Frase("¿Cuántas veces cabe el 4 en 3? Ninguna: *0 y el punto*.", juntar(casita(antes: 1), etapa(1, .amarillo).fijos), ve: "La casita con 3 adentro y 4 afuera. Arriba, 0 y un punto."),
                Frase("3 es lo mismo que 3.0. Los dos puntos van ~en fila~.", juntar(etapa(2, .rosa), [.linea("M178 94V114", .rosa, grosor: 4, en: 0.7, dura: 0.2), .texto("3 = 3.0", 171, 268, 50, en: 1)]).fijos, ve: "Adentro ahora dice 3.0. El punto de arriba queda justo encima del de adentro."),
                Frase("3 enteros son *30 décimos*. Por eso sigo con el 30.", [.texto("30 décimos", 171, 350, 50, .amarillo)], ve: "30 décimos."),
            ]),
            Paso(frases: [
                Frase("¿Cuántas veces cabe el 4 en 30? *7 veces*, que son 28.", juntar(casita(antes: 3), etapa(3, .amarillo)), ve: "Arriba, después del punto, un 7. Abajo del 3.0, menos 28."),
                Frase("A 30 le quito 28: ~sobran 2~.", etapa(4, .rosa), ve: "Sobran 2."),
            ]),
            Paso(frases: [
                Frase("Esos 2 décimos son *20 centésimos*: agrego otro cero.", juntar(casita(antes: 5), etapa(5, .amarillo)), ve: "Adentro dice 3.00. Abajo, 20."),
                Frase("El 4 cabe ~5 veces~ en 20, y no sobra nada.", etapa(6, .rosa), ve: "Arriba, un 5. Abajo, menos 20 y 0."),
            ]),
            Paso(frases: [
                Frase("Cuando sobra 0, terminaste: 3/4 es *0.75*.", [.texto("3/4 = 0.75", 171, 130, 62, .amarillo)], ve: "3/4 = 0.75."),
                Frase("Si es impropia, el 4 ~sí cabe~ desde el principio: 1.75.", [.texto("7/4 = 7 ÷ 4", 171, 250, 50), .texto("= 1.75", 171, 334, 66, .rosa, en: 0.6)], ve: "7/4 = 7 ÷ 4 = 1.75."),
            ]),
            Paso(frases: [
                Frase("En 5 ÷ 8, ¿cuántas veces cabe el 8 *en 50*? Tócalo.", juntar(
                    [.texto("50 ÷ 8", 171, 78, 56, .amarillo)],
                    zip(["5", "6", "7"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "50 ÷ 8. Abajo, 5, 6 y 7."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(226, 162), (226, 246), (226, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! 6 por 8 son 48, y sobran 2.", casi: "Casi. Busca 8 por algo que llegue cerca de 50 sin pasarse.")),
            Paso(voz: .estela, frases: [
                Frase("A mí me dijeron que adentro siempre va el más grande.", [.linea("M146 200V130H280"), .texto("3", 116, 186, 62, en: 0.4), .texto("4", 186, 186, 62, .rosa, en: 0.6), .texto("¿?", 171, 330, 72, .rosa, en: 1)], ve: "La casita con 4 adentro y 3 afuera."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Adentro va *el de arriba*, sea grande o chico.", juntar(Trazo.fraccion(3, 4, x: 60, y: 110, 64), [.flecha(110, 90, 146, 90, .gis, en: 0.6), .linea("M204 150V80H310", en: 0.8, dura: 0.4), .texto("4", 180, 136, 54, en: 1.1), .texto("3", 240, 136, 54, .amarillo, en: 1.3)]), ve: "3/4: la casita con 3 adentro y 4 afuera."),
                Frase("Si los volteas, sale ~otra cosa~.", [.texto("4 ÷ 3 = 1.333…", 171, 300, 50, .rosa)], ve: "4 ÷ 3 = 1.333…"),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué división es 5/8?", tipo: .elegir(["8 ÷ 5", "5 × 8", "5 ÷ 8"], correcta: 2),
                      guia: "La raya divide: el de arriba entre el de abajo.", casi: "Casi. Se empieza por el número de arriba.", bien: "5/8 = 5 ÷ 8."),
            Ejercicio(instruccion: "Haz la división 3 ÷ 4", tipo: .casita(Casita(3, entre: 4)),
                      guia: "Contesta cada pregunta. 3.0 son 30 décimos: de ahí sale el 30.", casi: "Casi. Que no se pase, y que ya no quepa otra vez.", bien: "3/4 = 0.75. ¡Paso a paso!"),
            Ejercicio(instruccion: "Ahora 5 ÷ 8", tipo: .casita(Casita(5, entre: 8)),
                      guia: "Esta tiene un paso más. Tú sigue igual.", casi: "Casi. Ayúdate con la tabla del 8.", bien: "5/8 = 0.625: tres cifras."),
            Ejercicio(instruccion: "Una impropia: 7 ÷ 4", tipo: .casita(Casita(7, entre: 4)),
                      guia: "Aquí el 4 sí cabe en el 7.", casi: "Casi. Que no se pase, y que ya no quepa otra vez.", bien: "7/4 = 1.75: más de un entero."),
            Ejercicio(instruccion: "Divide en papel y escribe el decimal", tipo: .escribir([Cuenta("1/8 =", decimal: 0.125), Cuenta("5/4 =", decimal: 1.25), Cuenta("3/8 =", decimal: 0.375)]),
                      guia: "Acomoda la casita: adentro, el de arriba.", casi: "Casi. Revisa cuánto sobró en cada paso.", bien: "¡Listo! Ya puedes con cualquier fracción."),
        ],
        apunte: Apunte(
            trazos: [.texto("0.75", 104, 38, 34, .amarillo), .linea("M66 94V48H148"), .texto("4", 48, 82, 34), .texto("3.00", 108, 82, 34), .texto("30: cabe 7, sobran 2", 240, 50, 19, .amarillo), .texto("20: cabe 5, sobra 0", 240, 84, 19, .rosa), .texto("3/4 = 3 ÷ 4", 238, 124, 28)],
            descripcion: "La casita: 3 entre 4 es 0.75. En 30 cabe 7 y sobran 2; en 20 cabe 5 y sobra 0.",
            ideas: [.init(titulo: "La raya de la fracción es una división.", detalle: "3/4 = 3 ÷ 4"), .init(titulo: "Lo que sobra se parte en 10.", detalle: "Sobran 2: agrego un cero y son 20")],
            errorComun: "Poner adentro el número de abajo."),
        sigue: "Sigue: ¿y si la división nunca termina?")

    static let lasQueNoTerminan = Leccion(
        titulo: "Las que nunca terminan",
        saludo: "Hay divisiones que nunca se acaban. ¡De verdad!",
        promesa: "Vas a reconocerlas y a elegir el camino que más te convenga.",
        idea: "Algunos decimales se repiten para siempre.",
        pasos: [
            Paso(frases: [
                Frase("En 1 ÷ 3, el 3 cabe *3 veces* en 10 y ~sobra 1~.", [.texto("10 ÷ 3 = 3", 112, 90, 42, .amarillo), .texto("sobra 1", 276, 90, 32, .rosa, en: 0.6)], ve: "10 ÷ 3 = 3, sobra 1."),
                Frase("Agrego otro cero: son 10 otra vez. *¡Lo mismo!*", [.texto("10 ÷ 3 = 3", 112, 170, 42, .amarillo), .texto("sobra 1", 276, 170, 32, .rosa, en: 0.5)], ve: "Otra vez, 10 ÷ 3 = 3, sobra 1."),
                Frase("Y otra vez, y otra. ~Siempre sobra 1~.", [.texto("10 ÷ 3 = 3", 112, 250, 42, .amarillo), .texto("sobra 1", 276, 250, 32, .rosa, en: 0.4), .texto("…", 171, 310, 60, en: 0.9)], ve: "10 ÷ 3 = 3, sobra 1, y puntos suspensivos."),
            ]),
            Paso(frases: [
                Frase("Por eso se escriben *tres puntos*: sigue para siempre.", [.texto("1/3 = 0.333…", 171, 150, 56, .amarillo)], ve: "1/3 = 0.333…"),
                Frase("También se pone ~una rayita~ sobre lo que se repite.", [.texto("0.3", 171, 310, 90), .linea("M192 232H228", .rosa, grosor: 6, en: 0.6, dura: 0.3)], ve: "0.3 con una rayita sobre el 3."),
            ]),
            Paso(frases: [
                Frase("A veces se repite *solo el final*. Mira 1/6.", [.texto("1/6 = 0.1666…", 171, 150, 54, .amarillo)], ve: "1/6 = 0.1666…"),
                Frase("Y a veces se repiten ~varias cifras~, como en 1/11.", [.texto("1/11 =", 171, 250, 50), .texto("0.090909…", 171, 330, 60, .rosa, en: 0.4)], ve: "1/11 = 0.090909…"),
            ]),
            Paso(frases: [
                Frase("¿Qué camino uso? Si llego *a 10 o a 100*, multiplico.", juntar([.texto("multiplico", 171, 80, 40, .amarillo)], Trazo.fraccion(3, 5, x: 80, y: 140, 38, en: 0.4), Trazo.fraccion(1, 4, x: 171, y: 140, 38, en: 0.6), Trazo.fraccion(7, 20, x: 262, y: 140, 38, en: 0.8)).fijos, ve: "Multiplico: 3/5, 1/4 y 7/20."),
                Frase("Si no llego, ~divido~.", juntar([.texto("divido", 171, 270, 40, .rosa)], Trazo.fraccion(1, 3, x: 80, y: 330, 38, en: 0.4), Trazo.fraccion(5, 6, x: 171, y: 330, 38, en: 0.6), Trazo.fraccion(3, 8, x: 262, y: 330, 38, en: 0.8)), ve: "Divido: 1/3, 5/6 y 3/8."),
            ]),
            Paso(frases: [
                Frase("¿Cuál de estas *nunca termina*? Tócala.", juntar(
                    [.texto("¿sin fin?", 171, 72, 50, .amarillo)],
                    Trazo.fraccion(2, 3, x: 104, y: 150, 42, en: 0.5), Trazo.fraccion(3, 4, x: 104, y: 238, 42, en: 0.7), Trazo.fraccion(1, 5, x: 104, y: 326, 42, en: 0.9)), ve: "Abajo, 2/3, 3/4 y 1/5."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 150), (236, 238), (236, 326)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 2 entre 3 es 0.666… y no acaba.", casi: "Casi. ¿Cuál no puede llegar a 10 ni a 100?")),
            Paso(voz: .estela, frases: [
                Frase("Para no escribir tanto, pongo que 1/3 es 0.3 y ya, ¿no?", [.texto("1/3 = 0.3", 171, 220, 76, .rosa)], ve: "1/3 = 0.3."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Se parecen, pero *0.3 son 3 décimos*, justos.", juntar([.texto("0.3 =", 92, 116, 54)], Trazo.fraccion(3, 10, x: 236, y: 100, 54, .amarillo, en: 0.5)), ve: "0.3 = 3/10."),
                Frase("1/3 vale ~un poquito más~: 0.333…", [.texto("0.333… > 0.3", 171, 260, 52, .rosa)], ve: "0.333… es mayor que 0.3."),
                Frase("Si redondeas, avisa: 1/3 es *casi* 0.33.", [.texto("casi 0.33", 171, 360, 54, .amarillo)], ve: "Casi 0.33."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Haz 2 ÷ 3 hasta 3 cifras", tipo: .casita(Casita(2, entre: 3)),
                      guia: "Fíjate qué sobra cada vez.", casi: "Casi. Busca 3 por algo que no se pase de 20.", bien: "Siempre sobran 2: 2/3 = 0.666…"),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(1, entre: 3), .init(decimal: 0.3)), Par(.init(2, entre: 3), .init(decimal: 0.7)), Par(.init(1, entre: 2), .init(decimal: 0.5))]),
                      guia: "1/3 es 0.333… y 2/3 es 0.666…", casi: "Casi. Compara cifra por cifra.", bien: "¡Muy bien! 1/3 le gana a 0.3 por poquito."),
            Ejercicio(instruccion: "¿Qué camino conviene con 4/25?", tipo: .elegir(["Multiplicar por 4", "Multiplicar por 25", "No tiene decimal"], correcta: 0),
                      guia: "¿Cuántas veces cabe 25 en 100?", casi: "Casi. 100 entre 25 son 4.", bien: "16/100: 0.16."),
            Ejercicio(instruccion: "Ordénalos de menor a mayor", tipo: .ordenar([.init(1, entre: 2), .init(decimal: 0.2), .init(3, entre: 4), .init(1, entre: 3)]),
                      guia: "Pásalos todos a decimal.", casi: "Casi. 1/3 es 0.333… y 1/2 es 0.5.", bien: "0.2, 1/3, 1/2 y 3/4."),
            Ejercicio(instruccion: "Elige tu camino", tipo: .escribir([Cuenta("9/10 =", decimal: 0.9), Cuenta("7/8 =", decimal: 0.875), Cuenta("11/4 =", decimal: 2.75)]),
                      guia: "¿Llegas a 10 o a 100? Si no, divide.", casi: "Casi. Revisa con el otro camino.", bien: "¡Listo! Ya pasas todas a decimal."),
        ],
        apunte: Apunte(
            trazos: [.texto("1/3 = 0.333…", 104, 50, 32, .amarillo), .texto("2/3 = 0.666…", 104, 92, 32, .amarillo), .texto("siempre sobra", 104, 126, 22), .linea("M206 16V128", .rosa), .texto("¿10 o 100?", 270, 44, 24), .texto("sí: por", 270, 80, 24, .rosa), .texto("no: entre", 270, 114, 24, .rosa)],
            descripcion: "1/3 es 0.333… y 2/3 es 0.666…: siempre sobra. ¿Llego a 10 o 100? Sí: multiplico. No: divido.",
            ideas: [.init(titulo: "Si siempre sobra lo mismo, se repite.", detalle: "1/3 = 0.333…"), .init(titulo: "Elige el camino más corto.", detalle: "4/25 = 16/100, y 1/3 se divide")],
            errorComun: "Cortar el decimal: 1/3 no es 0.3."),
        sigue: "Sigue: el camino de regreso.")

    static let deDecimalAFraccion = Leccion(
        titulo: "De decimal a fracción",
        saludo: "Hoy hacemos el camino de regreso, sin saltarnos nada.",
        promesa: "Vas a escribir un decimal como la fracción más simple.",
        idea: "Léelo, escríbelo y simplifícalo.",
        pasos: [
            Paso(frases: [
                Frase("La báscula marca *0.6 kilos* de queso.",
                      [Trazo.linea("M70 160H272L292 260H50z", grosor: 5, dura: 0.8), .linea("M100 160Q100 90 171 90Q242 90 242 160", en: 0.6), .texto("queso", 171, 142, 32, en: 1), .texto("0.6 kg", 171, 228, 48, .amarillo, en: 1.4)].fijos, ve: "Una báscula con queso marca 0.6 kilos."),
                Frase("La receta usa ~fracciones~. ¿Cuál es?", [.texto("0.6 = ¿?", 171, 356, 60, .rosa)], ve: "0.6 = ¿?"),
            ]),
            Paso(frases: [
                Frase("Uno: *léelo*. El 6 está en los décimos: 6 décimos.", [Trazo.texto("0.6", 171, 110, 90).comoFijo, .texto("6 décimos", 171, 200, 52, .amarillo, en: 0.6)], ve: "0.6: 6 décimos."),
                Frase("Dos: ~escríbelo~ tal como suena.", Trazo.fraccion(6, 10, x: 171, y: 306, 72, .rosa), ve: "6/10."),
            ]),
            Paso(frases: [
                Frase("Tres: *simplifícalo*. El 2 cabe en 6 y en 10.", juntar(Trazo.fraccion(6, 10, x: 70, y: 190, 70).fijos, [Trazo.linea("M218 190H292", en: 0.4, dura: 0.2).comoFijo, .linea("M112 134Q170 84 232 128M232 128l-4-20M232 128l-20-2", .amarillo, en: 0.7), .texto("÷ 2", 170, 76, 38, .amarillo, en: 0.9), .linea("M112 258Q170 312 232 264M232 264l-20 2M232 264l-4 20", .amarillo, en: 1.1), .texto("÷ 2", 170, 340, 38, .amarillo, en: 1.3)]), ve: "6/10: arriba entre 2 y abajo entre 2."),
                Frase("0.6 kilos son ~3/5 de kilo~.", [.texto("3", 255, 176, 72, .rosa), .texto("5", 255, 252, 72, .rosa, en: 0.3)], ve: "3/5."),
            ]),
            Paso(frases: [
                Frase("Con dos cifras son centésimos: *0.25 es 25/100*.", juntar([.texto("0.25 =", 96, 106, 54)], Trazo.fraccion(25, 100, x: 246, y: 92, 54, .amarillo, en: 0.6)).fijos, ve: "0.25 = 25/100."),
                Frase("Por partes: entre 5 son *5/20*…", juntar([.texto("÷ 5", 80, 236, 34, .amarillo)], Trazo.fraccion(5, 20, x: 80, y: 312, 50, .amarillo, en: 0.4)), ve: "Entre 5: 5/20."),
                Frase("…y otra vez entre 5, ~1/4~.", juntar([.flecha(136, 312, 182, 312, .gis), .texto("÷ 5", 240, 236, 34, .rosa, en: 0.3)], Trazo.fraccion(1, 4, x: 240, y: 312, 50, .rosa, en: 0.6)), ve: "Entre 5: 1/4."),
            ]),
            Paso(frases: [
                Frase("Un atajo: 0.07 tiene *2 decimales*. Abajo van 2 ceros.", juntar(recorre("0.07", x: 24, y: 104, izquierda: nil, .amarillo), [.texto("=", 196, 100, 44, en: 0.6), .linea("M236 86H330", en: 0.7, dura: 0.2), .texto("100", 283, 128, 46, .amarillo, en: 0.9)]).fijos, ve: "0.07. Del otro lado, una fracción con 100 abajo."),
                Frase("El punto ~se recorre 2~ a la derecha. Arriba queda 7.", juntar(saltitos("0.07", x: 24, y: 104, izquierda: false, .rosa), [.texto("7", 283, 76, 46, .rosa, en: 0.8)]).fijos, ve: "El punto da dos saltos a la derecha. Arriba, 7: 7/100."),
                Frase("Con 0.125 son 3 lugares: *125 entre 1000*.", juntar(recorre("0.125", x: 14, y: 270, izquierda: false, .amarillo), [.texto("=", 214, 266, 44, en: 1), .linea("M240 252H336", en: 1.1, dura: 0.2), .texto("125", 288, 242, 40, .amarillo, en: 1.2), .texto("1000", 288, 290, 40, .amarillo, en: 1.3)]), ve: "0.125, con tres saltos, es 125 entre 1000."),
            ]),
            Paso(frases: [
                Frase("Si hay enteros, *se quedan aparte*: 1.5 es 1 y 5/10.", juntar([.texto("1.5 =", 92, 126, 62)], mixto(1, 5, 10, x: 232, y: 106, 62, .amarillo, en: 0.6)).fijos, ve: "1.5 = 1 entero y 5/10."),
                Frase("Simplifico solo el pedazo: 1 entero y ~un medio~.", juntar([.texto("=", 150, 296, 56)], mixto(1, 1, 2, x: 232, y: 280, 62, .rosa, en: 0.4)), ve: "1 entero y 1/2."),
            ]),
            Paso(frases: [
                Frase("¿Qué fracción es *0.08*? Tócala.", juntar(
                    [.texto("0.08", 171, 72, 56, .amarillo)],
                    Trazo.fraccion(8, 10, x: 104, y: 150, 42, en: 0.5), Trazo.fraccion(1, 8, x: 104, y: 238, 42, en: 0.7), Trazo.fraccion(8, 100, x: 104, y: 326, 42, en: 0.9)), ve: "0.08. Abajo, 8/10, 1/8 y 8/100."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 150), (236, 238), (236, 326)], correcto: 2, marca: "sí",
                              bien: "¡Eso! El 8 está en los centésimos.", casi: "Casi. ¿En qué lugar después del punto está el 8?")),
            Paso(voz: .estela, frases: [
                Frase("0.4 lleva un 4. Entonces es 1/4, ¿no?", [.texto("0.4 = 1/4", 171, 220, 78, .rosa)], ve: "0.4 = 1/4."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("0.4 son *4 décimos*: 4 de 10 partes.", juntar(Trazo.barra(x: 26, y: 80, ancho: 230, alto: 56, partes: 10, llenas: 4), Trazo.fraccion(4, 10, x: 298, y: 112, 42, .amarillo, en: 1)).fijos, ve: "Una barra de 10 partes con 4 pintadas: 4/10."),
                Frase("1/4 es ~1 de 4 partes~. ¡No llegan igual!", juntar(Trazo.barra(x: 26, y: 230, ancho: 230, alto: 56, partes: 4, llenas: 1, .rosa), Trazo.fraccion(1, 4, x: 298, y: 262, 42, .rosa, en: 0.8)), ve: "Una barra de 4 partes con 1 pintada: 1/4. Es más corta."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Escríbelo tal como suena", tipo: .escribir([Cuenta("0.8 =", 8, "/10"), Cuenta("0.35 =", 35, "/100"), Cuenta("0.05 =", 5, "/100")]),
                      guia: "Cuenta los decimales: esos son los ceros de abajo.", casi: "Casi. Un decimal: 10. Dos decimales: 100.", bien: "8 décimos, 35 centésimos y 5 centésimos."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Quise llenar 0.4 de la jarra y llené 1/4.", dibujo: ("fracciones", TemaFracciones.v(1, 4)), error: "Usó el 4 como número de partes", otras: ["Llenó partes de más", "Dividió al revés"],
                arregla: "Ahora arréglalo: llena 0.4", .jarra(Jarra(partes: 10, meta: 4, regla: true)), guia: "¡Eso fue! Está partida en décimos. Llénala bien.")),
                      guia: "Solo hay un error. ¿Qué significa el 4 en 0.4?", casi: "Casi. Fíjate en cuántas partes la partió.", bien: "0.4 = 4/10. Más simple: 2/5."),
            Ejercicio(instruccion: "Ahora hazla más simple", tipo: .escribir([Cuenta("0.8 = 8/10 =", 4, "/5"), Cuenta("0.5 = 5/10 =", 1, "/2"), Cuenta("0.75 = 75/100 =", 3, "/4")]),
                      guia: "¿Entre cuánto se dividió el de abajo? Lo mismo arriba.", casi: "Casi. Mira cómo cambió el número de abajo.", bien: "4/5, 1/2 y 3/4."),
            Ejercicio(instruccion: "Junta 3/4 de litro con vasos de 0.25", tipo: .jarra(Jarra(libreDesde: 1, meta: 3, de: 4)),
                      guia: "0.25 es 1/4. ¿Cuántos vasos caben en 1 litro?", casi: "Casi. En 1 litro caben 4 vasos de 0.25.", bien: "Con 3 vasos de 0.25 tienes 3/4 de litro."),
            Ejercicio(instruccion: "Con enteros, a la más simple", tipo: .escribir([Cuenta("1.5 = 1", 1, "/2"), Cuenta("2.25 = 2", 1, "/4"), Cuenta("3.2 = 3", 1, "/5")]),
                      guia: "El entero se queda. Convierte solo lo que va después del punto.", casi: "Casi. 0.2 son 2/10. ¿Y más simple?", bien: "¡Listo! Ya conviertes de ida y de regreso."),
        ],
        apunte: Apunte(
            trazos: juntar([.texto("0.6", 48, 68, 44), .texto("=", 100, 64, 34)], Trazo.fraccion(6, 10, x: 146, y: 54, 40, .amarillo), [.texto("=", 196, 64, 34)], Trazo.fraccion(3, 5, x: 236, y: 54, 40, .rosa), [.texto("léelo", 48, 124, 24), .texto("escríbelo", 144, 124, 24, .amarillo), .texto("simplifica", 262, 124, 24, .rosa)]),
            descripcion: "0.6 = 6/10 = 3/5: léelo, escríbelo y simplifícalo.",
            ideas: [.init(titulo: "Tantos decimales, tantos ceros abajo.", detalle: "0.35 tiene 2: es 35/100"), .init(titulo: "Los enteros se quedan aparte.", detalle: "1.5 es 1 entero y 5/10: 1 y 1/2")],
            errorComun: "Usar la cifra como número de partes: 0.4 no es 1/4."),
        sigue: "Sigue: números en medio de otros números.")

    // MARK: Dibujos

    private static func relleno(_ x: Double, _ y: Double, _ ancho: Double, _ alto: Double, _ tinta: Trazo.Tinta, en inicio: Double = 0) -> Trazo {
        Trazo(forma: .relleno("M\(x) \(y)h\(ancho)v\(alto)h-\(ancho)z"), tinta: tinta, inicio: inicio)
    }

    /// Dónde va cada cifra de un decimal. El punto ocupa menos.
    private static func lugares(_ cifras: String, x: Double) -> [(cifra: String, x: Double)] {
        var actual = x, lista: [(cifra: String, x: Double)] = []
        for c in cifras {
            let ancho = c == "." ? 20.0 : 42.0
            lista.append((cifra: String(c), x: actual + ancho / 2))
            actual += ancho
        }
        return lista
    }

    /// Los saltos del punto, uno por cada decimal, abajo de las cifras.
    private static func saltitos(_ cifras: String, x: Double, y: Double, izquierda: Bool, _ tinta: Trazo.Tinta, en inicio: Double = 0) -> [Trazo] {
        let todas = lugares(cifras, x: x)
        guard let punto = todas.first(where: { $0.cifra == "." }) else { return [] }
        let decimales = todas.filter { $0.x > punto.x }.count
        var trazos: [Trazo] = []
        for i in 0..<decimales {
            // Hacia la izquierda se empieza por la última cifra.
            let k = Double(izquierda ? decimales - 1 - i : i), cerca = punto.x + k * 42 + 6, lejos = cerca + 36
            let (de, a) = izquierda ? (lejos, cerca) : (cerca, lejos), lado = izquierda ? 1.0 : -1.0, cuando = inicio + Double(i) * 0.4
            trazos.append(.linea("M\(de) \(y + 12)Q\((de + a) / 2) \(y + 44) \(a) \(y + 16)", tinta, grosor: 4, en: cuando, dura: 0.3))
            trazos.append(.linea("M\(a + lado * 13) \(y + 21)L\(a) \(y + 14)L\(a - lado * 1) \(y + 30)", tinta, grosor: 4, en: cuando + 0.3, dura: 0.1))
        }
        return trazos
    }

    /// Un decimal con los saltos de su punto. Sin dirección, solo las cifras.
    private static func recorre(_ cifras: String, x: Double, y: Double, izquierda: Bool?, _ tinta: Trazo.Tinta, en inicio: Double = 0) -> [Trazo] {
        let numero = lugares(cifras, x: x).map { Trazo.texto($0.cifra, $0.x, y, 62, $0.cifra == "." ? tinta : .gis, en: inicio) }
        guard let izquierda else { return numero }
        return numero + saltitos(cifras, x: x, y: y, izquierda: izquierda, tinta, en: inicio + 0.4)
    }

    /// Dos enteros partidos en 4.
    private static func dosBarras(_ a: Int, _ b: Int) -> [Trazo] {
        Trazo.barra(x: 26, y: 70, ancho: 136, alto: 46, partes: 4, llenas: a) + Trazo.barra(x: 180, y: 70, ancho: 136, alto: 46, partes: 4, llenas: b, en: 0.4)
    }

    /// Las rayas de las dos barras, para que se vean sobre lo pintado.
    private static func rayas(en inicio: Double) -> [Trazo] {
        [.linea([26.0, 180].flatMap { x in (0...4).map { "M\(x + Double($0) * 34) 70v46" } }.joined(), en: inicio, dura: 0.2)]
    }

    /// Tres enteros partidos en 3: los completos van en amarillo y los pedazos sueltos, en rosa.
    private static func tresBarras(_ completos: Int, _ sueltos: Int, y: Double = 80, en inicio: Double = 0) -> [Trazo] {
        var trazos: [Trazo] = []
        for i in 0..<3 {
            let completo = i < completos, llenas: Int = completo ? 3 : i == completos ? sueltos : 0
            let tinta: Trazo.Tinta = completo ? .amarillo : .rosa, orden = Double(i)
            trazos += Trazo.barra(x: 22 + orden * 104, y: y, ancho: 90, alto: 48, partes: 3, llenas: llenas, tinta, en: inicio + orden * 0.3)
        }
        return trazos
    }

    /// Un vaso visto de lado. Mide 40 de ancho.
    private static func vaso(x: Double, y: Double, lleno: Bool, _ tinta: Trazo.Tinta, en inicio: Double = 0) -> [Trazo] {
        var trazos: [Trazo] = []
        if lleno { trazos.append(Trazo(forma: .relleno("M\(x + 2) \(y + 14)H\(x + 38)L\(x + 34) \(y + 54)H\(x + 6)Z"), tinta: tinta, inicio: inicio + 0.2)) }
        trazos.append(.linea("M\(x) \(y)L\(x + 6) \(y + 56)H\(x + 34)L\(x + 40) \(y)", grosor: 4, en: inicio, dura: 0.3))
        return trazos
    }

    /// Tres vasos por cada entero, y el que sobra.
    private static var sieteVasos: [Trazo] {
        var trazos: [Trazo] = []
        for i in 0..<7 {
            let orden = Double(i), separa = Double(i / 3) * 8, tinta: Trazo.Tinta = i < 6 ? .amarillo : .rosa
            trazos += vaso(x: 10 + orden * 45 + separa, y: 232, lleno: true, tinta, en: orden * 0.2)
        }
        return trazos
    }

    /// Un número mixto: el entero grande y la fracción a su lado. `x` es el centro.
    private static func mixto(_ entero: Int, _ arriba: Int, _ abajo: Int, x: Double, y: Double, _ tam: Double, _ tinta: Trazo.Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        [.texto("\(entero)", x - tam * 0.42, y + tam * 0.42, tam * 1.4, tinta, en: inicio)] + Trazo.fraccion(arriba, abajo, x: x + tam * (abajo > 9 ? 0.62 : 0.42), y: y, tam * 0.92, tinta, en: inicio + 0.2)
    }

    /// Un cuadrado de 10 × 10. Con 6 solo el marco; con 5, las rayas de adentro.
    private static func cuadricula(_ que: Int) -> String {
        if que == 6 { return "M71 40h200v200h-200z" }
        return (1...9).map { "M\(71 + $0 * 20) 40v200M71 \(40 + $0 * 20)h200" }.joined()
    }

    // MARK: La división de 3 entre 4, etapa por etapa

    private static func etapa(_ n: Int, _ tinta: Trazo.Tinta) -> [Trazo] {
        let c = [150.0, 206, 258]
        switch n {
        case 0: return [.linea("M112 176V104H292"), .texto("4", 80, 160, 60), .texto("3", c[0], 160, 60)]
        case 1: return [.texto("0", c[0], 88, 60, tinta), .texto(".", 178, 88, 60, tinta, en: 0.4)]
        case 2: return [.texto(".", 178, 160, 60, tinta), .texto("0", c[1], 160, 60, tinta, en: 0.3)]
        case 3: return [.texto("7", c[1], 88, 60, tinta), .texto("-", 112, 224, 50, tinta, en: 0.7), .texto("2", c[0], 224, 54, tinta, en: 0.8), .texto("8", c[1], 224, 54, tinta, en: 0.9)]
        case 4: return [.linea("M104 238H230", dura: 0.3), .texto("2", c[1], 288, 54, tinta, en: 0.4)]
        case 5: return [.texto("0", c[2], 160, 60, tinta), .texto("0", c[2], 288, 54, tinta, en: 0.6)]
        default: return [.texto("5", c[2], 88, 60, tinta), .texto("-", 164, 344, 50, tinta, en: 0.6), .texto("2", c[1], 344, 54, tinta, en: 0.7), .texto("0", c[2], 344, 54, tinta, en: 0.8), .linea("M156 356H284", en: 1.1, dura: 0.3), .texto("0", c[2], 402, 50, tinta, en: 1.4)]
        }
    }

    /// Lo que ya estaba escrito antes de la etapa `n`, sin volver a dibujarlo despacio.
    private static func casita(antes n: Int) -> [Trazo] {
        (0..<n).flatMap { etapa($0, .gis) }.map { t in
            var t = t.comoFijo
            t.inicio = 0
            t.duracion = 0.1
            return t
        }
    }
}
