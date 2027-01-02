import Foundation

// Dos ayudas de Fracciones: las pistas para dividir y el punto que se recorre.
extension Leccion {
    static let entreQueDivido = Leccion(
        titulo: "¿Entre qué divido?",
        saludo: "¿12/18 entre cuánto? Hoy vas a saberlo sin adivinar.",
        promesa: "Vas a encontrar rápido entre qué número dividir.",
        idea: "Prueba en orden: entre 2, entre 3 y entre 5.",
        pasos: [
            Paso(frases: [
                Frase("Para hacer más simple 12/18 busco un número *para los dos*.", Trazo.fraccion(12, 18, x: 171, y: 150, 100, .amarillo).fijos, ve: "12/18."),
                Frase("¿Pruebo con todos? No: hay ~tres pistas~ que ahorran tiempo.", [.texto("÷ 2", 71, 340, 46, .rosa), .texto("÷ 3", 171, 340, 46, .rosa, en: 0.3), .texto("÷ 5", 271, 340, 46, .rosa, en: 0.6)], ve: "Entre 2, entre 3 y entre 5."),
            ]),
            Paso(frases: [
                Frase("Primera pista: ¿terminan en *0, 2, 4, 6 u 8*? Son pares.", [.texto("÷ 2", 60, 100, 54, .amarillo), .texto("12", 164, 100, 54, en: 0.5), .texto("18", 262, 100, 54, en: 0.8), .linea("M170 114H190M268 114H288", .amarillo, grosor: 5, en: 1.3, dura: 0.3)].fijos, ve: "Entre 2: el 12 termina en 2 y el 18, en 8."),
                Frase("Los pares se dividen *entre 2*, sin que sobre nada.", [.texto("12 ÷ 2 = 6", 171, 220, 48), .texto("18 ÷ 2 = 9", 171, 290, 48, en: 0.6)], ve: "12 ÷ 2 = 6. 18 ÷ 2 = 9."),
            ]),
            Paso(frases: [
                Frase("Queda 6/9. El 9 no es par: ~entre 2 ya no~.", juntar([.texto("÷ 3", 60, 100, 54, .rosa)], Trazo.fraccion(6, 9, x: 210, y: 86, 56, en: 0.4)).fijos, ve: "6/9. Ahora, entre 3."),
                Frase("Segunda pista: ¿están en *la tabla del 3*? El 6 y el 9, sí.", [.texto("3, 6, 9, 12, 15…", 171, 220, 40, .amarillo)], ve: "La tabla del 3: 3, 6, 9, 12, 15 y sigue."),
                Frase("6 entre 3 son 2, y 9 entre 3 son 3. Queda *2/3*.", [.texto("6/9 = 2/3", 171, 320, 62, .amarillo)], ve: "6/9 = 2/3."),
            ]),
            Paso(frases: [
                Frase("¿Y si es grande, como 51? *Suma sus cifras*: 5 + 1 = 6.", [Trazo.texto("51", 171, 110, 80).comoFijo, .texto("5 + 1 = 6", 171, 210, 54, .amarillo, en: 0.6)], ve: "51: 5 + 1 = 6."),
                Frase("El 6 está en la tabla del 3. Entonces ~el 51 también~.", [.texto("51 ÷ 3 = 17", 171, 320, 56, .rosa, en: 0.3)], ve: "51 ÷ 3 = 17."),
            ]),
            Paso(frases: [
                Frase("Tercera pista: si terminan *en 0 o en 5*, van entre 5.", juntar([.texto("÷ 5", 60, 100, 54, .amarillo)], Trazo.fraccion(10, 15, x: 210, y: 86, 56, en: 0.4)).fijos, ve: "Entre 5: 10/15."),
                Frase("10 entre 5 son 2, y 15 entre 5 son 3: ~2/3~.", [.texto("10/15 = 2/3", 171, 260, 58, .rosa)], ve: "10/15 = 2/3."),
            ]),
            Paso(frases: [
                Frase("¿Entre qué número divides *9/15*? Tócalo.", juntar(
                    [.texto("9/15", 171, 78, 56, .amarillo)],
                    zip(["÷ 2", "÷ 5", "÷ 3"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 54, en: 0.5 + Double($1) * 0.2) }), ve: "9/15. Abajo, entre 2, entre 5 y entre 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(240, 162), (240, 246), (240, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! Los dos están en la tabla del 3. Queda 3/5.", casi: "Casi. El 9 no es par, y no termina en 0 ni en 5.")),
            Paso(voz: .estela, frases: [
                Frase("En 6/15, el 15 termina en 5. Entonces va entre 5, ¿no?", juntar(Trazo.fraccion(6, 15, x: 171, y: 150, 100), [.texto("¿÷ 5?", 171, 340, 64, .rosa, en: 0.6)]), ve: "6/15. ¿Entre 5?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("El 6 no termina en 0 ni en 5: entre 5 ~le sobra 1~.", [.texto("15 ÷ 5 = 3", 171, 110, 50), .texto("6 ÷ 5: sobra 1", 171, 190, 46, .rosa, en: 0.5)], ve: "15 ÷ 5 = 3, pero 6 entre 5: sobra 1."),
                Frase("La pista debe servir *en los dos*. Va entre 3: queda 2/5.", [.texto("6/15 = 2/5", 171, 320, 62, .amarillo)], ve: "6/15 = 2/5."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Entre cuál divides 9/12?", tipo: .elegir(["Entre 2", "Entre 3", "Entre 5"], correcta: 1),
                      guia: "¿Los dos son pares? Si no, prueba con la que sigue.", casi: "Casi. Tiene que servir para los dos, no solo para uno.", bien: "9 entre 3 son 3, y 12 entre 3 son 4: 3/4."),
            Ejercicio(instruccion: "¿Cuál se puede dividir entre 3?", tipo: .elegir(["57", "35", "46"], correcta: 0),
                      guia: "Suma sus cifras. ¿El resultado está en la tabla del 3?", casi: "Casi. Suma sus cifras y busca esa suma en la tabla del 3.", bien: "5 + 7 = 12, y el 12 está en la tabla del 3."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En 10/14, el 10 termina en 0. Lo divido entre 5.", error: "El 14 no se divide entre 5", otras: ["El 10 no se divide entre 5", "Debía multiplicar por 5"],
                arregla: "Ahora hazla más simple", .escribir([Cuenta("10/14 =", 5, "/7")]), guia: "¡Eso fue! El 10 y el 14 son pares. ¿Entre cuál va?")),
                      guia: "Solo hay un error. Revisa los dos números.", casi: "Casi. Los dos se dividen entre 2.", bien: "10 ÷ 2 = 5 y 14 ÷ 2 = 7: 5/7."),
            Ejercicio(instruccion: "¿Cómo queda 18/24, lo más simple?", tipo: .elegir(["9/12", "6/8", "3/4"], correcta: 2),
                      guia: "Entre 2. Y luego prueba otra vez.", casi: "Casi. Esa todavía se puede hacer más simple.", bien: "18/24, entre 2, es 9/12. Y entre 3, 3/4."),
            Ejercicio(instruccion: "Escribe cada fracción lo más simple", tipo: .escribir([Cuenta("8/12 =", 2, "/3"), Cuenta("10/15 =", 2, "/3"), Cuenta("75/100 =", 3, "/4")]),
                      guia: "Prueba en orden: entre 2, entre 3, entre 5. Y repite.", casi: "Casi. ¿Entre cuánto se dividió el de abajo? Lo mismo arriba.", bien: "¡Listo! Eso te va a servir con los decimales."),
        ],
        apunte: Apunte(
            trazos: [.texto("÷ 2", 46, 42, 32, .amarillo), .texto("terminan en 0, 2, 4, 6, 8", 206, 40, 22), .texto("÷ 3", 46, 82, 32, .rosa), .texto("sus cifras suman 3, 6, 9…", 206, 80, 22), .texto("÷ 5", 46, 122, 32, .amarillo), .texto("terminan en 0 o en 5", 206, 120, 22)],
            descripcion: "Entre 2, si terminan en 0, 2, 4, 6 u 8. Entre 3, si sus cifras suman 3, 6, 9 o más de esa tabla. Entre 5, si terminan en 0 o en 5.",
            ideas: [.init(titulo: "Prueba en orden, y repite.", detalle: "12/18 = 6/9 = 2/3"), .init(titulo: "La pista debe servir en los dos.", detalle: "6/15 va entre 3, no entre 5")],
            errorComun: "Ver la pista en un solo número."),
        sigue: "Sigue: qué dice cada número después del punto.")

    static let recorreElPunto = Leccion(
        titulo: "Recorre el punto",
        saludo: "¿7/100 es 0.7 o 0.07? Hoy dejas de confundirte.",
        promesa: "Vas a escribir el decimal contando ceros.",
        idea: "Cuenta los ceros de abajo: tantos lugares.",
        pasos: [
            Paso(frases: [
                Frase("Un entero también tiene punto. Está *al final*, escondido.", [Trazo.texto("75", 150, 160, 110).comoFijo, .punto(216, 158, .amarillo, r: 8, en: 0.9)], ve: "75, con un punto al final."),
                Frase("75 es lo mismo que ~75.0~.", [.texto("75 = 75.0", 171, 310, 60, .rosa)], ve: "75 = 75.0."),
            ]),
            Paso(frases: [
                Frase("Reparto 75 pesos entre *10* amigos. Le tocan 7.5 a cada uno.", [Trazo.texto("75 ÷ 10", 171, 90, 58).comoFijo, .texto("= 7.5", 171, 160, 58, .amarillo, en: 0.6)], ve: "75 ÷ 10 = 7.5."),
                Frase("Son las mismas cifras. Solo ~el punto se recorrió 1 lugar~.", recorre("7.5", x: 119, y: 270, izquierda: true, .rosa).fijos, ve: "En 7.5, el punto dio un salto a la izquierda."),
            ]),
            Paso(frases: [
                Frase("Entre *100* es entre 10, y otra vez entre 10.", [Trazo.texto("entre 10, entre 10", 171, 90, 38, .amarillo).comoFijo], ve: "Entre 10 y otra vez entre 10."),
                Frase("Son dos saltos: el punto ~se recorre 2 lugares~.", recorre("0.75", x: 98, y: 210, izquierda: true, .rosa).fijos, ve: "En 0.75, el punto dio dos saltos a la izquierda."),
                Frase("Y ya lo sabías: 75/100 son *75 centésimos*, 0.75.", [.texto("75/100 = 0.75", 171, 350, 50, .amarillo)], ve: "75/100 = 0.75."),
            ]),
            Paso(frases: [
                Frase("El truco: *cuenta los ceros de abajo*. El 10 tiene uno.", juntar(Trazo.fraccion(6, 10, x: 56, y: 100, 50), [.texto("1 lugar", 170, 110, 28, .amarillo, en: 0.5), .texto("0.6", 288, 114, 44, .amarillo, en: 0.9)]).fijos, ve: "6/10: un cero, 1 lugar. Es 0.6."),
                Frase("El 100 tiene ~dos ceros~: son 2 lugares.", juntar(Trazo.fraccion(45, 100, x: 56, y: 270, 50), [.texto("2 lugares", 170, 280, 28, .rosa, en: 0.5), .texto("0.45", 288, 284, 42, .rosa, en: 0.9)]), ve: "45/100: dos ceros, 2 lugares. Es 0.45."),
            ]),
            Paso(frases: [
                Frase("¿Y *7/100*? Son 2 lugares, pero el 7 solo tiene una cifra.", [Trazo.texto("7/100", 171, 90, 60, .amarillo).comoFijo], ve: "7/100."),
                Frase("Queda ~un hueco~. Lo llenas con un 0: 0.07.", recorre("0.07", x: 98, y: 230, izquierda: true, .rosa).fijos, ve: "El punto da dos saltos y queda un hueco, que se llena con cero: 0.07."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto es *9/100*? Tócalo.", juntar(
                    [.texto("9/100", 171, 78, 56, .amarillo)],
                    zip(["0.09", "0.9", "9.00"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 50, en: 0.5 + Double($1) * 0.2) }), ve: "9/100. Abajo, 0.09, 0.9 y 9.00."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(240, 162), (240, 246), (240, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! Dos ceros, dos lugares: 9 centésimos.", casi: "Casi. ¿Cuántos ceros tiene el 100?")),
            Paso(voz: .estela, frases: [
                Frase("En 30/100 hay tres ceros. ¿Recorro 3 lugares?", juntar(Trazo.fraccion(30, 100, x: 171, y: 150, 100), [.texto("¿3 lugares?", 171, 340, 50, .rosa, en: 0.6)]), ve: "30/100. ¿3 lugares?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Solo cuentan los ceros ~de abajo~, y ahí hay 2.", juntar(Trazo.fraccion(30, 100, x: 86, y: 120, 70), [.texto("2 lugares", 236, 136, 40, .rosa, en: 0.6)]).fijos, ve: "30/100: 2 lugares."),
                Frase("30/100 es *0.30*, que es lo mismo que 0.3.", [.texto("0.30 = 0.3", 171, 310, 62, .amarillo)], ve: "0.30 = 0.3."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "En 8/100, ¿cuántos lugares se recorre?", tipo: .elegir(["1 lugar", "2 lugares", "8 lugares"], correcta: 1),
                      guia: "Cuenta los ceros de abajo.", casi: "Casi. El 8 no dice cuántos lugares: lo dicen los ceros.", bien: "Dos ceros, dos lugares: 0.08."),
            Ejercicio(instruccion: "Recorre el punto y escribe el decimal", tipo: .escribir([Cuenta("45/100 =", decimal: 0.45), Cuenta("6/10 =", decimal: 0.6), Cuenta("3/100 =", decimal: 0.03)]),
                      guia: "¿Cuántos ceros hay abajo? Esos lugares se recorre.", casi: "Casi. Cuenta los ceros y llena los huecos con 0.", bien: "Dos ceros, dos lugares. Un cero, uno."),
            Ejercicio(instruccion: "¿Cuál es 5/100?", tipo: .elegir(["0.05", "0.5", "5.00"], correcta: 0),
                      guia: "Son 2 lugares. Si queda un hueco, va un 0.", casi: "Casi. Cuenta otra vez los ceros de abajo.", bien: "5 centésimos: 0.05."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Pasé 9/10 a decimal y me salió 0.09.", error: "Recorrió un lugar de más", otras: ["Le faltó un cero", "Contó los ceros de arriba"],
                arregla: "Ahora arréglalo", .escribir([Cuenta("9/10 =", decimal: 0.9)]), guia: "¡Eso fue! El 10 tiene un solo cero.")),
                      guia: "Solo hay un error. ¿Cuántos ceros tiene el 10?", casi: "Casi. Un cero, un lugar.", bien: "9 décimos: 0.9."),
            Ejercicio(instruccion: "Pasa cada fracción a decimal", tipo: .escribir([Cuenta("12/100 =", decimal: 0.12), Cuenta("3/10 =", decimal: 0.3), Cuenta("1/20 = 5/100 =", decimal: 0.05)]),
                      guia: "Cuenta los ceros de abajo.", casi: "Casi. Revisa si te quedó un hueco.", bien: "¡Listo! Ya no se te pierde ningún cero."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(7, 100, x: 60, y: 64, 48, .amarillo), [.texto("=", 124, 76, 36)], recorre("0.07", x: 160, y: 82, izquierda: true, .rosa)),
            descripcion: "7/100: el punto da dos saltos a la izquierda y queda 0.07.",
            ideas: [.init(titulo: "Cuenta los ceros de abajo: tantos lugares.", detalle: "75/100: 2 lugares, 0.75"), .init(titulo: "Si queda un hueco, va un 0.", detalle: "7/100 = 0.07")],
            errorComun: "Olvidar el 0 del hueco: 7/100 no es 0.7."),
        sigue: "Sigue: un camino que sirve con todas.")
}
