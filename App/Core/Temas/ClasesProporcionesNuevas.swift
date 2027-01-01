import Foundation

// Proporciones y porcentajes: las clases que se agregaron para no dar nada por sabido.
extension Leccion {
    static let multiplicarODividir = Leccion(
        titulo: "Multiplicar o dividir",
        saludo: "¿Y si en vez de más, quieres menos?",
        promesa: "Vas a calcular precios hacia arriba y hacia abajo.",
        idea: "Haz lo mismo con las dos cantidades.",
        pasos: [
            Paso(frases: [
                Frase("*6 kilos* cuestan ~90 pesos~.", Trazo.barraDoble(y: 110, partes: 3, llenas: 3, arriba: ["", "", "6 kg"], abajo: ["", "", "$90"], tam: 32).fijos, ve: "Una barra de 3 partes, toda pintada: 6 kilos, 90 pesos."),
                Frase("Pero solo quiero *2*. ¿Cuánto pago?", [.texto("2 kg", 116, 96, 32, .amarillo), .texto("¿?", 116, 206, 40, .rosa, en: 0.5)], ve: "En la primera raya, 2 kilos y un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("De 6 a 2 kilos *dividí entre 3*.", juntar(renglones(["6 kg", "2 kg"], ["$90", ""]), [.linea("M36 96Q8 131 36 166", .amarillo, en: 1), .texto("÷ 3", 40, 220, 34, .amarillo, en: 1.2)]).fijos, ve: "6 kilos, 90 pesos. 2 kilos. De un renglón a otro, entre 3."),
                Frase("Con el precio hago ~lo mismo~: 90 entre 3 son 30.", [.linea("M306 96Q334 131 306 166", .rosa), .texto("÷ 3", 302, 220, 34, .rosa, en: 0.3), .texto("$30", 236, 184, 54, .rosa, en: 0.7)], ve: "Del otro lado, también entre 3: 30 pesos."),
            ]),
            Paso(frases: [
                Frase("Si quieres más, *multiplicas las dos*.", [.texto("más", 80, 130, 50, .amarillo), .flecha(136, 114, 186, 114, .gis, en: 0.3), .texto("×  ×", 252, 134, 62, .amarillo, en: 0.6)], ve: "Más: por y por."),
                Frase("Si quieres menos, ~divides las dos~.", [.texto("menos", 76, 260, 46, .rosa), .flecha(150, 244, 194, 244, .gis, en: 0.3), .texto("÷  ÷", 256, 264, 62, .rosa, en: 0.6)], ve: "Menos: entre y entre."),
            ]),
            Paso(frases: [
                Frase("¿Por cuánto? Si *4 kilos* son $60 y quiero *12*…", renglones(["4 kg", "12 kg"], ["$60", "¿?"]).fijos, ve: "4 kilos, 60 pesos. 12 kilos y un signo de interrogación."),
                Frase("Veo cuántas veces cabe: *12 entre 4 son 3*.", [.texto("12 ÷ 4 = 3", 171, 270, 50, .amarillo)], ve: "12 ÷ 4 = 3."),
                Frase("Entonces, ~60 por 3: 180 pesos~.", [.texto("60 × 3 = 180", 171, 350, 50, .rosa)], ve: "60 × 3 = 180."),
            ]),
            Paso(frases: [
                Frase("10 boletos son $200. ¿Cuánto son *5*? Tócalo.", juntar([.texto("10: $200", 110, 78, 44), .texto("5: ¿?", 270, 78, 44, .amarillo, en: 0.3)], opciones(["$100", "$195", "$400"])), ve: "10 boletos, 200 pesos. 5 boletos. Abajo, 100, 195 y 400 pesos."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 162), (246, 246), (246, 330)], correcto: 0, marca: "÷ 2",
                              bien: "¡Eso! 5 es la mitad de 10, y 100 es la mitad de 200.", casi: "Casi. Si divides los boletos entre 2, ¿el precio?")),
            Paso(voz: .estela, frases: [
                Frase("De 6 a 2 kilos quité 4. Entonces 90 menos 4: $86.", juntar(renglones(["6 kg", "2 kg"], ["$90", "$86"]), [.texto("- 4", 44, 146, 34, .rosa, en: 1), .texto("- 4", 302, 146, 34, .rosa, en: 1.2)]), ve: "6 kilos, 90 pesos. 2 kilos, 86 pesos. De un renglón a otro, menos 4."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("¿2 kilos por ~casi lo mismo que 6~? ¡Qué caro!", juntar(renglones(["6 kg", "2 kg"], ["$90", "$86"]), [.tacha(186, 290, y: 166, .rosa, en: 0.9)]), ve: "2 kilos, 86 pesos, tachado."),
                Frase("Ni sumar ni restar: aquí *se multiplica o se divide*.", [.texto("×  o  ÷", 171, 278, 66, .amarillo)], ve: "Por o entre."),
                Frase("De 6 a 2 fue *entre 3*. El precio también: ~$30~.", [.texto("90 ÷ 3 = 30", 171, 364, 56, .rosa)], ve: "90 ÷ 3 = 30."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "12 kilos son $180. Pinta 6 kilos", tipo: .barra(BarraDoble(partes: 4, arriba: .kilos, porArriba: 3, porAbajo: 45, meta: 2)),
                      guia: "Toda la barra son 12 kilos.", casi: "Casi. 6 es la mitad de 12.", bien: "La mitad de kilos cuesta la mitad: $90."),
            Ejercicio(instruccion: "8 tacos cuestan $120. ¿Cuánto cuestan estos?", tipo: .escribir([Cuenta("4 tacos: $", 60), Cuenta("2 tacos: $", 30), Cuenta("16 tacos: $", 240)]),
                      guia: "¿Son más o menos que 8? ¿Cuántas veces?", casi: "Casi. Haz con el precio lo mismo que con los tacos.", bien: "$60, $30 y $240."),
            Ejercicio(instruccion: "De 15 a 5 kilos, ¿qué le haces al precio?", tipo: .elegir(["Restarle 10", "Dividirlo entre 3", "Multiplicarlo por 3"], correcta: 1),
                      guia: "¿Cuántas veces cabe 5 en 15?", casi: "Casi. 15 entre 3 son 5.", bien: "Los kilos se dividieron entre 3; el precio, también."),
            Ejercicio(instruccion: "6 de arroz llevan 12 de agua. ¿Cuánta va?", tipo: .escribir([Cuenta("Para 3 de arroz:", 6), Cuenta("Para 2 de arroz:", 4), Cuenta("Para 1 de arroz:", 2)]),
                      guia: "Son tazas. Divide las dos entre lo mismo.", casi: "Casi. Si divides el arroz, divide igual el agua.", bien: "6, 4 y 2 tazas de agua."),
            Ejercicio(instruccion: "9 kilos cuestan $180. ¿Y estos?", tipo: .escribir([Cuenta("3 kilos: $", 60), Cuenta("18 kilos: $", 360), Cuenta("1 kilo: $", 20)]),
                      guia: "Unos suben y otros bajan.", casi: "Casi. Busca por cuánto o entre cuánto cambió.", bien: "¡Listo! Ya calculas para los dos lados."),
        ],
        apunte: Apunte(
            trazos: [.texto("6 kg", 96, 50, 34), .texto("$90", 238, 50, 34), .texto("2 kg", 96, 116, 34, .amarillo), .texto("$30", 238, 116, 34, .amarillo), .flecha(40, 40, 40, 108, .rosa), .texto("÷ 3", 296, 84, 30, .rosa), .flecha(166, 104, 196, 104, .gis), .flecha(166, 38, 196, 38, .gis)],
            descripcion: "6 kilos cuestan 90 pesos. Entre 3: 2 kilos cuestan 30.",
            ideas: [.init(titulo: "Para más, multiplica las dos.", detalle: "Por 3: 4 kg, $60; 12 kg, $180"), .init(titulo: "Para menos, divide las dos.", detalle: "Entre 3: 6 kg, $90; 2 kg, $30")],
            errorComun: "Restar lo mismo en vez de dividir."),
        sigue: "Sigue: ¿y si solo quieres una pieza?")

    static let cincoYQuince = Leccion(
        titulo: "5 %, 15 % y los demás",
        saludo: "No todo va de 10 en 10. ¿Cómo saco el 5 o el 15 %?",
        promesa: "Vas a calcular cualquier porcentaje por partes.",
        idea: "El 5 % es la mitad del 10 %.",
        pasos: [
            Paso(frases: [
                Frase("De 200 pesos, *el 10 % son 20*.", Trazo.barraDoble(y: 110, partes: 10, llenas: 1, arriba: ["10 %"], abajo: ["$20"]).fijos, ve: "Una barra de 10 partes con la primera pintada: 10 por ciento, 20 pesos."),
                Frase("El 5 % es ~la mitad de eso~: 10.", [Trazo(forma: .relleno("M28 112h12v52h-12z"), tinta: .rosa, duracion: 0.3), .texto("5 % = $10", 171, 320, 64, .rosa, en: 0.5)], ve: "Media parte en rosa. 5 por ciento = 10 pesos."),
            ]),
            Paso(frases: [
                Frase("El 15 % es *10 %* y ~5 %~ juntos.", [.texto("10 %", 84, 120, 54, .amarillo), .texto("+", 171, 118, 48, en: 0.3), .texto("5 %", 252, 120, 54, .rosa, en: 0.5)], ve: "10 por ciento más 5 por ciento."),
                Frase("20 más 10: *30 pesos*.", [.texto("20", 84, 220, 54, .amarillo), .texto("+", 171, 218, 48, .amarillo), .texto("10", 252, 220, 54, .amarillo), .texto("= 30", 171, 330, 80, .amarillo, en: 0.6)], ve: "20 + 10 = 30."),
            ]),
            Paso(frases: [
                Frase("Así armas otros. *35 %* es 30 % y 5 %.", [.texto("30 %: 60", 171, 110, 52), .texto("5 %: 10", 171, 180, 52, en: 0.5)], ve: "30 por ciento: 60. 5 por ciento: 10."),
                Frase("De 200 son ~70~.", [.texto("60 + 10 = 70", 171, 300, 60, .rosa)], ve: "60 + 10 = 70."),
            ]),
            Paso(frases: [
                Frase("El *1 %* es dividir entre 100: 200 entre 100, 2.", [.texto("1 % de 200 = 2", 171, 120, 48, .amarillo)], ve: "1 por ciento de 200 = 2."),
                Frase("Con él sacas cualquiera. 12 % son ~12 veces 2~: 24.", [.texto("12 × 2 = 24", 171, 240, 60, .rosa)], ve: "12 × 2 = 24."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto es *el 5 % de 80*? Tócalo.", juntar([.texto("5 % de 80", 171, 78, 54, .amarillo)], opciones(["8", "4", "5"])), ve: "5 por ciento de 80. Abajo, 8, 4 y 5."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 162), (246, 246), (246, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! El 10 % son 8, y la mitad son 4.", casi: "Casi. Saca el 10 % y pártelo a la mitad.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si me toca uno bien raro, como el 18 % de 50?", [.texto("18 % de 50", 171, 200, 62), .texto("¿?", 171, 320, 84, .rosa, en: 0.5)], ve: "18 por ciento de 50 y un signo de interrogación."),
            ], cara: .sorpresa, pose: .baja, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("El 1 % de 50 es *0.5*: medio peso.", [.texto("50 ÷ 100 = 0.5", 171, 120, 50, .amarillo)], ve: "50 ÷ 100 = 0.5."),
                Frase("18 veces medio peso son ~9 pesos~.", [.texto("18 × 0.5 = 9", 171, 240, 58, .rosa)], ve: "18 × 0.5 = 9."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Saca el 10 %, luego su mitad y júntalos", tipo: .escribir([Cuenta("10 % de 40 =", 4), Cuenta("5 % de 40 =", 2), Cuenta("15 % de 40 =", 6)]),
                      guia: "El 15 % son los otros dos juntos.", casi: "Casi. El 5 % es la mitad del 10 %.", bien: "4, 2 y 6."),
            Ejercicio(instruccion: "¿Cómo armas el 45 %?", tipo: .elegir(["40 % y 5 %", "45 entre 10", "4 % y 5 %"], correcta: 0),
                      guia: "Busca dos que sean fáciles de sacar.", casi: "Casi. 40 y 5 hacen 45.", bien: "4 veces el 10 %, y el 5 %."),
            Ejercicio(instruccion: "Saca el 1 % y, con ese, los demás", tipo: .escribir([Cuenta("1 % de 300 =", 3), Cuenta("4 % de 300 =", 12), Cuenta("12 % de 300 =", 36)]),
                      guia: "El 1 % es dividir entre 100.", casi: "Casi. Saca el 1 % y multiplica.", bien: "3, 12 y 36."),
            Ejercicio(instruccion: "Dejas 15 % de propina en $200. ¿Cuánto es?", tipo: .elegir(["$15", "$20", "$30"], correcta: 2),
                      guia: "10 % de 200, más la mitad.", casi: "Casi. 15 % no son 15 pesos.", bien: "20 + 10 = 30 pesos."),
            Ejercicio(instruccion: "¿Cuánto es?", tipo: .escribir([Cuenta("5 % de 120 =", 6), Cuenta("45 % de 200 =", 90), Cuenta("3 % de 500 =", 15)]),
                      guia: "Ármalos por partes.", casi: "Casi. Usa 10 %, 5 % o 1 %.", bien: "¡Listo! Ya puedes con cualquier porcentaje."),
        ],
        apunte: Apunte(
            trazos: [.texto("de 200", 60, 44, 30), .texto("10 %: 20", 212, 44, 34, .amarillo), .texto("5 %: 10", 88, 100, 32, .rosa), .texto("1 %: 2", 248, 100, 32)],
            descripcion: "De 200: el 10 por ciento son 20, el 5 son 10 y el 1 son 2.",
            ideas: [.init(titulo: "El 5 % es la mitad del 10 %.", detalle: "De 200: 10 % es 20, 5 % es 10"), .init(titulo: "El 1 % es dividir entre 100.", detalle: "12 % de 200 = 12 × 2 = 24")],
            errorComun: "Creer que 15 % son 15 pesos."),
        sigue: "Sigue: el % con fracciones y decimales.")

    static let tresNombres = Leccion(
        titulo: "Tres formas de decirlo",
        saludo: "30 %, 3/10 y 0.3 son la misma cantidad. ¡Mira!",
        promesa: "Vas a pasar de porcentaje a fracción y a decimal.",
        idea: "Por ciento es una fracción de 100.",
        pasos: [
            Paso(frases: [
                Frase("El 30 % son *30 de cada 100*. Eso es una fracción.", juntar([.texto("30 %", 76, 160, 56), .texto("=", 164, 158, 48, en: 0.4)], Trazo.fraccion(30, 100, x: 254, y: 146, 62, .amarillo, en: 0.6)).fijos, ve: "30 por ciento = 30 sobre 100."),
                Frase("Y 30 centésimos, con punto, es ~0.30~.", [.texto("= 0.30", 171, 330, 80, .rosa)], ve: "= 0.30."),
            ]),
            Paso(frases: [
                Frase("La fracción se hace más simple: *entre 10*.", juntar(Trazo.fraccion(30, 100, x: 86, y: 150, 62), [.flecha(142, 150, 194, 150, .gis, en: 0.5), .texto("÷ 10", 168, 124, 24, en: 0.7)], Trazo.fraccion(3, 10, x: 254, y: 150, 62, .amarillo, en: 0.9)).fijos, ve: "30 sobre 100, entre 10, es 3 sobre 10."),
                Frase("Y a 0.30 le sobra el cero: ~0.3~.", [.texto("0.30 = 0.3", 171, 330, 66, .rosa)], ve: "0.30 = 0.3."),
            ]),
            Paso(frases: [
                Frase("Hay tres que conviene *saberse de memoria*.", juntar(trio("50 %", 1, 2, "0.5", y: 90, en: 0), trio("25 %", 1, 4, "0.25", y: 210, en: 0.7), trio("75 %", 3, 4, "0.75", y: 330, en: 1.4)), ve: "50 por ciento, un medio, 0.5. 25 por ciento, un cuarto, 0.25. 75 por ciento, tres cuartos, 0.75."),
            ]),
            Paso(frases: [
                Frase("El decimal sirve para calcular. El 30 % de 200 es *0.3 × 200*.", [Trazo.texto("0.3 × 200", 171, 100, 62, .amarillo)].fijos, ve: "0.3 × 200."),
                Frase("0.3 son 3 décimos. Un décimo de 200 es ~200 entre 10: 20~.", [Trazo.texto("200 ÷ 10 = 20", 171, 200, 52, .rosa)].fijos, ve: "200 ÷ 10 = 20."),
                Frase("Y 3 veces 20 son *60*. En la calculadora sale igual.", [.texto("3 × 20 = 60", 171, 310, 62, .amarillo)], ve: "3 × 20 = 60."),
            ]),
            Paso(frases: [
                Frase("¿Cómo se escribe *el 7 %* con punto? Tócalo.", juntar([.texto("7 %", 171, 78, 60, .amarillo)], opciones(["0.07", "0.7", "7.0"])), ve: "7 por ciento. Abajo, 0.07, 0.7 y 7.0."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 162), (246, 246), (246, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 7 de cada 100: 7 centésimos.", casi: "Casi. Son 7 centésimos: ¿cuántos lugares lleva?")),
            Paso(voz: .estela, frases: [
                Frase("Nomás le pongo el punto adelante: 7 % es 0.7, ¿no?", [.texto("7 %", 90, 220, 76), .flecha(150, 196, 196, 196, .gis, en: 0.4), .texto("0.7", 264, 220, 76, .rosa, en: 0.7)], ve: "7 por ciento, una flecha y 0.7."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("0.7 son 7 décimos: ~70 de cada 100~.", [.texto("0.7 = 70 %", 171, 130, 62, .rosa)], ve: "0.7 = 70 por ciento."),
                Frase("Para *7 de cada 100* hace falta el cero.", [.texto("0.07 = 7 %", 171, 270, 62, .amarillo)], ve: "0.07 = 7 por ciento."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Escríbelos sobre 100", tipo: .escribir([Cuenta("60 % =", 60, "/100"), Cuenta("1/2 =", 50, "/100"), Cuenta("3/4 =", 75, "/100")]),
                      guia: "Por ciento es de cada cien.", casi: "Casi. Haz que abajo quede 100.", bien: "60 %, 50 % y 75 %."),
            Ejercicio(instruccion: "Escribe cada porcentaje con punto", tipo: .escribir([Cuenta("20 % =", decimal: 0.2), Cuenta("45 % =", decimal: 0.45), Cuenta("5 % =", decimal: 0.05)]),
                      guia: "Son centésimos: dos lugares.", casi: "Casi. Si es menor que 10 %, lleva un cero.", bien: "0.2, 0.45 y 0.05."),
            Ejercicio(instruccion: "¿Qué fracción es el 25 %?", tipo: .elegir(["1/25", "2/5", "1/4"], correcta: 2),
                      guia: "25 de cada 100. Hazla más simple.", casi: "Casi. ¿Cuántas veces cabe 25 en 100?", bien: "25/100 = 1/4."),
            Ejercicio(instruccion: "¿Qué porcentaje es?", tipo: .escribir([Cuenta("0.5 =", 50, "%"), Cuenta("0.25 =", 25, "%"), Cuenta("0.08 =", 8, "%")]),
                      guia: "¿Cuántos centésimos son?", casi: "Casi. 0.5 son 50 centésimos.", bien: "50 %, 25 % y 8 %."),
            Ejercicio(instruccion: "¿Cuál es más grande?", tipo: .elegir(["0.4", "45 %", "1/4"], correcta: 1),
                      guia: "Pásalos todos a porcentaje.", casi: "Casi. 0.4 es 40 %, y 1/4 es 25 %.", bien: "¡Listo! 45 % le gana a 40 % y a 25 %."),
        ],
        apunte: Apunte(
            trazos: juntar([.texto("30 %", 58, 82, 42), .texto("=", 116, 80, 34)], Trazo.fraccion(3, 10, x: 164, y: 70, 44, .amarillo), [.texto("=", 212, 80, 34), .texto("0.3", 272, 82, 42, .rosa)]),
            descripcion: "30 por ciento = 3 décimos = 0.3.",
            ideas: [.init(titulo: "Por ciento es una fracción de 100.", detalle: "30 % = 30/100 = 0.30"), .init(titulo: "Con el decimal, multiplicas.", detalle: "30 % de 200 = 0.3 × 200 = 60")],
            errorComun: "Escribir 7 % como 0.7: ese es el 70 %."),
        sigue: "Sigue: ¿qué porcentaje es 12 de 40?")

    static let quePorcentaje = Leccion(
        titulo: "¿Qué porcentaje es?",
        saludo: "Metiste 8 goles de 10 tiros. ¿Qué porcentaje es?",
        promesa: "Vas a encontrar qué porcentaje es una parte.",
        idea: "Divide la parte entre el total.",
        pasos: [
            Paso(frases: [
                Frase("En un salón hay *40 alumnos*, y ~12 usan lentes~.", [Trazo.texto("total: 40", 171, 130, 60, .amarillo), .texto("lentes: 12", 171, 220, 60, .rosa, en: 0.6)].fijos, ve: "Total: 40. Lentes: 12."),
                Frase("¿Qué porcentaje es?", [.texto("¿? %", 171, 340, 84)], ve: "Un signo de interrogación, por ciento."),
            ]),
            Paso(frases: [
                Frase("Primero, la fracción: *12 de 40*.", Trazo.fraccion(12, 40, x: 171, y: 110, 72, .amarillo).fijos, ve: "12 sobre 40."),
                Frase("La raya divide: ~12 entre 40 son 0.30~.", [.texto("12 ÷ 40 = 0.30", 171, 260, 48, .rosa)], ve: "12 ÷ 40 = 0.30."),
                Frase("Y 0.30 es *el 30 %*.", [.texto("30 %", 171, 370, 80, .amarillo)], ve: "30 por ciento."),
            ]),
            Paso(frases: [
                Frase("También sale con la barra. *40 son el 100 %*…", Trazo.barraDoble(y: 110, partes: 10, llenas: 0, arriba: Array(repeating: "", count: 9) + ["100 %"], abajo: Array(repeating: "", count: 9) + ["40"]).fijos, ve: "Una barra de 10 partes: 100 por ciento arriba, 40 abajo."),
                Frase("…así que cada parte son *4 alumnos*.", [Trazo(forma: .relleno("M28 112h23v52h-23z"), tinta: .amarillo, duracion: 0.3), .texto("4", 53, 198, 28, .amarillo, en: 0.3), .texto("10 %", 53, 96, 28, .amarillo, en: 0.3)], ve: "Una parte pintada: 10 por ciento, 4 alumnos."),
                Frase("12 son ~3 partes~: 30 %.", [Trazo(forma: .relleno("M55 112h50v52h-50z"), tinta: .rosa, duracion: 0.3), .linea("M80 110v56", grosor: 2.5, en: 0.2, dura: 0.1), .texto("12 ÷ 4 = 3", 171, 310, 58, .rosa, en: 0.5)], ve: "Tres partes pintadas. 12 ÷ 4 = 3."),
            ]),
            Paso(frases: [
                Frase("Otra: ahorras *$50 de $200*.", juntar(Trazo.fraccion(50, 200, x: 90, y: 130, 60, .amarillo), [.texto("=", 176, 144, 48, en: 0.5)], Trazo.fraccion(1, 4, x: 250, y: 130, 60, .amarillo, en: 0.7)).fijos, ve: "50 sobre 200 = 1 sobre 4."),
                Frase("La cuarta parte: ~el 25 %~.", [.texto("25 %", 171, 320, 90, .rosa)], ve: "25 por ciento."),
            ]),
            Paso(frases: [
                Frase("Metiste *8 de 10* tiros. ¿Qué porcentaje es? Tócalo.", juntar([.texto("8 de 10", 171, 78, 56, .amarillo)], opciones(["8 %", "18 %", "80 %"])), ve: "8 de 10. Abajo, 8, 18 y 80 por ciento."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 162), (246, 246), (246, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! 8 entre 10 son 0.8: el 80 %.", casi: "Casi. Si fueran 100 tiros, ¿cuántos meterías?")),
            Paso(voz: .estela, frases: [
                Frase("Son 12 alumnos. ¿No es el 12 %?", [.texto("12 alumnos", 171, 160, 56), .texto("¿12 %?", 171, 280, 76, .rosa, en: 0.6)], ve: "12 alumnos. ¿12 por ciento?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("El 12 % serían 12 ~de cada 100~. Aquí hay 40.", [.texto("12 de 100", 171, 94, 56, .rosa), .tacha(66, 276, y: 77, .gis, en: 0.6)], ve: "12 de 100, tachado."),
                Frase("*12 de 40* es lo mismo que *30 de 100*.", [.texto("12 de 40", 171, 190, 56, .amarillo), .texto("= 30 de 100", 171, 260, 52, .amarillo, en: 0.6)], ve: "12 de 40 = 30 de 100."),
                Frase("Así que es ~el 30 %~, no el 12.", [.texto("30 %", 171, 366, 80, .rosa)], ve: "30 por ciento."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Gastas $60 de $200. Pinta el porcentaje", tipo: .barra(BarraDoble(arriba: .porciento, porArriba: 10, porAbajo: 20, meta: 3)),
                      guia: "Toda la barra son $200. Cada parte, $20.", casi: "Casi. Pinta hasta llegar a $60.", bien: "$60 de $200 es el 30 %."),
            Ejercicio(instruccion: "¿Qué porcentaje es?", tipo: .escribir([Cuenta("1 de 2 =", 50, "%"), Cuenta("1 de 4 =", 25, "%"), Cuenta("3 de 10 =", 30, "%")]),
                      guia: "Son las que ya te sabes.", casi: "Casi. Escríbela como fracción y pásala a sobre 100.", bien: "50 %, 25 % y 30 %."),
            Ejercicio(instruccion: "¿Qué divides para saber qué % es 9 de 36?", tipo: .elegir(["36 ÷ 9", "9 ÷ 36", "36 − 9"], correcta: 1),
                      guia: "La parte entre el total.", casi: "Casi. El total va abajo de la raya.", bien: "9 ÷ 36 = 0.25: el 25 %."),
            Ejercicio(instruccion: "¿Qué porcentaje es? Mira bien cada total", tipo: .escribir([Cuenta("6 de 20 =", 30, "%"), Cuenta("18 de 30 =", 60, "%"), Cuenta("4 de 80 =", 5, "%")]),
                      guia: "Divide la parte entre el total.", casi: "Casi. ¿Cuánto es el 10 % del total?", bien: "30 %, 60 % y 5 %."),
            Ejercicio(instruccion: "¿Quién acertó más?", tipo: .elegir(["Beto: 15 de 20", "Caro: 18 de 30", "Ana: 8 de 10"], correcta: 2),
                      guia: "Saca el porcentaje de cada quien.", casi: "Casi. No importa cuántos: importa el porcentaje.", bien: "¡Listo! 80 % contra 75 % y 60 %."),
        ],
        apunte: Apunte(
            trazos: juntar([.texto("12 de 40", 72, 82, 34)], [.flecha(140, 70, 164, 70, .gis)], Trazo.fraccion(12, 40, x: 198, y: 70, 38, .amarillo), [.texto("= 0.30", 280, 60, 30, .amarillo), .texto("30 %", 280, 112, 38, .rosa)]),
            descripcion: "12 de 40: 12 sobre 40 = 0.30, el 30 por ciento.",
            ideas: [.init(titulo: "Divide la parte entre el total.", detalle: "12 ÷ 40 = 0.30, el 30 %"), .init(titulo: "O busca cuánto es el 10 %.", detalle: "De 40 son 4, y 12 son 3 veces 4")],
            errorComun: "Creer que 12 de 40 es el 12 %."),
        sigue: "Sigue: ¿conviene esa oferta?")

    static let losAumentos = Leccion(
        titulo: "Los aumentos",
        saludo: "Ahora al revés: ¿qué pasa cuando suben los precios?",
        promesa: "Vas a calcular precios con aumento y con IVA.",
        idea: "El aumento se le suma al precio.",
        pasos: [
            Paso(frases: [
                Frase("Los tenis de *$500* suben ~20 %~. Saco el 20 %: 100.", [Trazo.texto("20 % de 500", 171, 110, 54).comoFijo, .texto("= 100", 171, 190, 66, .rosa, en: 0.6)], ve: "20 por ciento de 500 = 100."),
                Frase("Y se *suma*: ahora cuestan 600.", [.texto("500 + 100 = 600", 171, 320, 44, .amarillo)], ve: "500 + 100 = 600."),
            ]),
            Paso(frases: [
                Frase("Antes pagabas el 100 %. Con 20 más, *el 120 %*.", [.texto("100 % + 20 %", 171, 150, 52), .texto("= 120 %", 171, 250, 74, .amarillo, en: 0.6)], ve: "100 por ciento + 20 por ciento = 120 por ciento."),
            ]),
            Paso(frases: [
                Frase("El *IVA* es un aumento del ~16 %~ que llevan muchas cosas.", [.texto("IVA", 100, 130, 80, .amarillo), .texto("16 %", 248, 130, 64, .rosa, en: 0.4)], ve: "IVA: 16 por ciento."),
                Frase("Algo de $100 *te sale en 116*.", [.texto("$100", 82, 240, 50), .flecha(150, 222, 192, 222, .gis, en: 0.3), .texto("$116", 262, 240, 54, .amarillo, en: 0.6)], ve: "100 pesos, 116 pesos."),
                Frase("Y algo de $200, el doble: ~232~.", [.texto("$200", 82, 330, 50), .flecha(150, 312, 192, 312, .gis, en: 0.3), .texto("$232", 262, 330, 54, .rosa, en: 0.6)], ve: "200 pesos, 232 pesos."),
            ]),
            Paso(frases: [
                Frase("Son dos pasos. *Primero, cuánto sube*: 25 % de 80, 20.", [.texto("1.º", 40, 120, 42, .amarillo), .texto("25 % de 80 = 20", 208, 120, 34, .amarillo, en: 0.3)], ve: "Primero: 25 por ciento de 80 = 20."),
                Frase("~Luego, se lo sumas al precio~: 100.", [.texto("2.º", 40, 240, 42, .rosa), .texto("80 + 20 = 100", 208, 240, 36, .rosa, en: 0.3)], ve: "Segundo: 80 + 20 = 100."),
            ]),
            Paso(frases: [
                Frase("Algo de $200 *sube 10 %*. ¿Cuánto cuesta ahora? Tócalo.", juntar([.texto("$200 + 10 %", 171, 78, 52, .amarillo)], opciones(["$210", "$220", "$20"])), ve: "200 pesos más 10 por ciento. Abajo, 210, 220 y 20 pesos."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 162), (246, 246), (246, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! El 10 % son 20, y 200 más 20 son 220.", casi: "Casi. Saca el 10 % de 200 y súmalo.")),
            Paso(voz: .estela, frases: [
                Frase("Si sube 10 % y luego baja 10 %, queda igual, ¿no?", [.texto("+ 10 %", 171, 160, 66), .texto("- 10 %", 171, 270, 66, .rosa, en: 0.5)], ve: "Más 10 por ciento. Menos 10 por ciento."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Con 100 pesos: sube 10 y queda en *110*.", [.texto("100 + 10 = 110", 171, 130, 50, .amarillo)], ve: "100 + 10 = 110."),
                Frase("Ahora el 10 % ~es de 110~: son 11, y queda en 99.", [.texto("110 - 11 = 99", 171, 280, 50, .rosa)], ve: "110 − 11 = 99."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Un boleto de $80 sube 25 %. ¿Cuánto cuesta?", tipo: .escribir([Cuenta("Aumenta: $", 20), Cuenta("Ahora cuesta: $", 100)]),
                      guia: "25 % es la cuarta parte.", casi: "Casi. Calcula la cuarta parte y súmala.", bien: "80 + 20 = 100 pesos."),
            Ejercicio(instruccion: "Sube 5 %. ¿Qué porcentaje pagas?", tipo: .elegir(["El 105 %", "El 95 %", "El 5 %"], correcta: 0),
                      guia: "Antes pagabas el 100 %.", casi: "Casi. Si sube, pagas más del 100 %.", bien: "100 más 5: el 105 %."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Una playera de $200 sube 10 %. Dije que cuesta $210.", dibujo: nil, error: "Sumó 10 pesos, no el 10 %", otras: ["Se le olvidó sumar", "Calculó el 20 %"],
                arregla: "Ahora arréglalo: $200 sube 10 %", .escribir([Cuenta("Cuesta: $", 220)]), guia: "¡Eso fue! Escribe el precio correcto.")),
                      guia: "Solo hay un error. ¿Cuánto es el 10 % de 200?", casi: "Casi. Ella sumó 10.", bien: "El 10 % son 20: cuesta $220."),
            Ejercicio(instruccion: "Súmales el IVA: 16 %", tipo: .escribir([Cuenta("$100 más IVA: $", 116), Cuenta("$300 más IVA: $", 348), Cuenta("$50 más IVA: $", 58)]),
                      guia: "De cada $100 son $16.", casi: "Casi. Saca el 16 % y súmalo al precio.", bien: "$116, $348 y $58."),
            Ejercicio(instruccion: "¿Sube o baja? Fíjate bien", tipo: .escribir([Cuenta("$60 sube 50 %: $", 90), Cuenta("$60 baja 50 %: $", 30), Cuenta("$300 sube 10 %: $", 330)]),
                      guia: "Si sube, suma. Si baja, resta.", casi: "Casi. Primero saca el porcentaje.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.texto("$80 + 25 %", 167, 46, 40), .texto("25 % de 80 = 20", 86, 90, 22, .rosa), .texto("80 + 20 = 100", 256, 90, 22, .amarillo), .texto("pagas el 125 %", 167, 128, 28)],
            descripcion: "80 pesos más 25 por ciento: 25 por ciento de 80 = 20, y 80 + 20 = 100.",
            ideas: [.init(titulo: "Saca el aumento y súmalo.", detalle: "$80 + 25 % = 80 + 20 = $100"), .init(titulo: "Subir y bajar lo mismo no regresa.", detalle: "100 sube a 110 y baja a 99")],
            errorComun: "Sumar 10 pesos cuando sube 10 %."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    private static func opciones(_ textos: [String], tam: Double = 54) -> [Trazo] {
        var r: [Trazo] = []
        for (i, t) in textos.enumerated() { r.append(.texto(t, 116, 180 + Double(i) * 84, tam, en: 0.6 + Double(i) * 0.2)) }
        return r
    }

    /// Dos renglones: kilos a la izquierda y pesos a la derecha. Un letrero vacío no se escribe.
    private static func renglones(_ kilos: [String], _ pesos: [String]) -> [Trazo] {
        var r: [Trazo] = []
        for i in kilos.indices {
            let y = 114 + Double(i) * 70, cuando = Double(i) * 0.4
            r.append(.texto(kilos[i], 112, y, 54, en: cuando))
            if !pesos[i].isEmpty { r.append(.texto(pesos[i], 236, y, 54, en: cuando + 0.2)) }
        }
        return r
    }

    /// Porcentaje, fracción y decimal que valen lo mismo.
    private static func trio(_ porciento: String, _ a: Int, _ b: Int, _ decimal: String, y: Double, en inicio: Double) -> [Trazo] {
        [.texto(porciento, 70, y + 12, 46, .amarillo, en: inicio), .texto("=", 138, y + 10, 34, en: inicio + 0.2)]
            + Trazo.fraccion(a, b, x: 176, y: y, 44, .gis, en: inicio + 0.3) + [.texto("=", 216, y + 10, 34, en: inicio + 0.4), .texto(decimal, 280, y + 12, 46, .rosa, en: inicio + 0.5)]
    }
}
