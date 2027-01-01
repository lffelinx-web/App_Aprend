import Foundation

// Proporciones y porcentajes: crecer juntas, el valor de uno, de cada cien y los descuentos. Las demás están en ClasesProporcionesNuevas.swift.
extension Leccion {
    static let crecenJuntas = Leccion(
        titulo: "Crecen juntas",
        saludo: "¿Cuánto cuestan más tortillas? Vamos a descubrirlo.",
        promesa: "Vas a saber cuándo dos cantidades crecen al mismo ritmo.",
        idea: "Si una se duplica, la otra también.",
        pasos: [
            Paso(frases: [
                Frase("*2 kilos* de tortillas cuestan ~30 pesos~.", Trazo.barraDoble(y: 110, partes: 4, llenas: 1, arriba: ["2 kg"], abajo: ["$30"]).fijos, ve: "Una barra de 4 partes con la primera pintada: 2 kilos arriba, 30 pesos abajo."),
                Frase("¿Y si compro *el doble*?", [.texto("4 kg", 161, 96, 28, .amarillo), .texto("¿?", 161, 206, 40, .rosa, en: 0.5)], ve: "En la segunda raya, 4 kilos y un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("El doble de kilos cuesta *el doble*.", juntar(tabla(["2 kg", "4 kg"], ["$30", "$60"]), [.linea("M36 96Q8 131 36 166", .amarillo, en: 1), .texto("× 2", 40, 220, 34, .amarillo, en: 1.2), .linea("M306 96Q334 131 306 166", .amarillo, en: 1.5), .texto("× 2", 302, 220, 34, .amarillo, en: 1.7)]).fijos, ve: "2 kilos, 30 pesos. 4 kilos, 60 pesos. De un renglón a otro, por 2 en los dos lados."),
                Frase("Y el triple cuesta ~el triple~.", [.texto("6 kg", 112, 320, 54, .rosa), .texto("$90", 236, 320, 54, .rosa, en: 0.4)], ve: "6 kilos, 90 pesos."),
            ]),
            Paso(frases: [
                Frase("Cuando crecen así, se llaman *proporcionales*.", [.texto("proporcionales", 171, 200, 50, .amarillo)], ve: "Proporcionales."),
            ]),
            Paso(frases: [
                Frase("¡Ojo! No todo crece así. A *los 10 años* mides 140…", [Trazo.texto("10 años", 90, 120, 44, .amarillo).comoFijo, Trazo.texto("140 cm", 252, 120, 44, .amarillo, en: 0.5).comoFijo], ve: "10 años, 140 centímetros."),
                Frase("…pero a los 20 ~no~ mides 280.", [.texto("20 años", 90, 220, 44), .texto("280 cm", 252, 220, 44, .rosa, en: 0.4), .tacha(186, 318, y: 204, en: 0.9)], ve: "20 años, 280 centímetros, tachado."),
            ]),
            Paso(frases: [
                Frase("2 kilos cuestan $30. ¿Cuánto cuestan *8 kilos*? Tócalo.", juntar(
                    [.texto("2 kg:", 64, 78, 42), .texto("$30", 154, 78, 42), .texto("8 kg", 274, 78, 46, .amarillo, en: 0.3)],
                    zip(["$36", "$240", "$120"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 54, en: 0.6 + Double($1) * 0.2) }), ve: "2 kilos, 30 pesos. 8 kilos. Abajo, 36, 240 y 120 pesos."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 162), (246, 246), (246, 330)], correcto: 2, marca: "× 4",
                              bien: "¡Eso! 8 kilos son 4 veces 2: 30 por 4 son 120.", casi: "Casi. ¿Cuántas veces caben 2 kilos en 8?")),
            Paso(voz: .estela, frases: [
                Frase("De 2 a 4 kilos sumé 2. Entonces, 30 más 2: ¿32 pesos?", juntar(tabla(["2 kg", "4 kg"], ["$30", "$32"]), [.texto("+ 2", 46, 146, 34, .rosa, en: 1), .texto("+ 2", 300, 146, 34, .rosa, en: 1.2)]), ve: "2 kilos, 30 pesos. 4 kilos, 32 pesos. De un renglón a otro, más 2."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Esos 2 kilos de más *también cuestan 30*.", Trazo.barraDoble(y: 110, partes: 4, llenas: 2, arriba: ["2 kg", "4 kg"], abajo: ["$30", "$60"]).fijos, ve: "La barra con 2 partes pintadas: 4 kilos, 60 pesos."),
                Frase("Son ~2 veces 30~, no 30 más 2.", [.texto("2 × 30 = 60", 171, 330, 58, .rosa)], ve: "2 × 30 = 60."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Tienes $90. Pinta lo que compras", tipo: .barra(BarraDoble(partes: 5, arriba: .kilos, porArriba: 2, porAbajo: 30, meta: 3)),
                      guia: "Cada parte son 2 kilos y cuesta $30.", casi: "Casi. Cuenta de 30 en 30.", bien: "Con $90 compras 6 kilos."),
            Ejercicio(instruccion: "Ahora pinta 8 kilos", tipo: .barra(BarraDoble(partes: 6, arriba: .kilos, porArriba: 2, porAbajo: 30, meta: 4)),
                      guia: "Cada parte son 2 kilos.", casi: "Casi. Cuenta de 2 en 2.", bien: "8 kilos cuestan $120."),
            Ejercicio(instruccion: "¿Cuál es proporcional?", tipo: .elegir(["Edad y estatura", "Hora y temperatura", "Kilos y precio"], correcta: 2),
                      guia: "Si una se duplica, ¿la otra también?", casi: "Casi. Piensa qué pasa si una se duplica.", bien: "El doble de kilos cuesta el doble."),
            Ejercicio(instruccion: "3 jugos cuestan $24. ¿Cuánto cuestan estos?", tipo: .escribir([Cuenta("6 jugos: $", 48), Cuenta("9 jugos: $", 72), Cuenta("30 jugos: $", 240)]),
                      guia: "6 es el doble de 3.", casi: "Casi. ¿Cuántas veces cabe 3?", bien: "$48, $72 y $240."),
            Ejercicio(instruccion: "2 de arroz llevan 4 de agua. ¿Cuánta agua va?", tipo: .escribir([Cuenta("Para 4 de arroz:", 8), Cuenta("Para 6 de arroz:", 12), Cuenta("Para 10 de arroz:", 20)]),
                      guia: "Son tazas. Multiplica las dos por lo mismo.", casi: "Casi. Si el arroz se duplica, el agua también.", bien: "¡Listo! 8, 12 y 20 tazas de agua."),
        ],
        apunte: Apunte(
            trazos: [.texto("2 kg", 96, 50, 34), .texto("$30", 238, 50, 34), .texto("6 kg", 96, 116, 34, .amarillo), .texto("$90", 238, 116, 34, .amarillo), .flecha(40, 40, 40, 108, .rosa), .texto("× 3", 292, 84, 30, .rosa), .flecha(166, 104, 196, 104, .gis), .flecha(166, 38, 196, 38, .gis)],
            descripcion: "2 kilos cuestan 30 pesos. Por 3: 6 kilos cuestan 90.",
            ideas: [.init(titulo: "Si una se duplica, la otra también.", detalle: "2 kg, $30; 4 kg, $60"), .init(titulo: "Multiplica las dos por lo mismo.", detalle: "Por 3: 6 kg cuestan $90")],
            errorComun: "Sumar lo mismo en vez de multiplicar."),
        sigue: "Sigue: ¿y si quieres comprar menos?")

    static let elValorDeUno = Leccion(
        titulo: "El valor de uno",
        saludo: "Hoy vas a ser quien mejor compre en la tienda.",
        promesa: "Vas a calcular cualquier precio buscando primero el de una pieza.",
        idea: "Busca cuánto vale uno y luego multiplica.",
        pasos: [
            Paso(frases: [
                Frase("*5 conchas* cuestan ~40 pesos~.", Trazo.barraDoble(y: 110, partes: 5, llenas: 5, arriba: ["", "", "", "", "5"], abajo: ["", "", "", "", "$40"], tam: 34).fijos, ve: "Una barra de 5 partes, toda pintada: 5 arriba, 40 pesos abajo."),
                Frase("Solo quiero *3*. ¿Cuánto pago?", [.texto("3", 188, 96, 34, .amarillo), .texto("¿?", 188, 206, 40, .rosa, en: 0.5)], ve: "En la tercera raya, un 3 y un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Reparto los 40 en 5: *cada una vale 8*.", juntar(Trazo.barraDoble(y: 80, partes: 5, llenas: 1, arriba: ["1"], abajo: ["$8"], tam: 34), [.texto("40 ÷ 5 = 8", 171, 250, 56, .amarillo, en: 1.4)]), ve: "La barra con una parte pintada: 1 concha, 8 pesos. Abajo, 40 ÷ 5 = 8."),
                Frase("Y 3 conchas son ~3 veces 8~.", [.texto("3 × 8 = 24", 171, 350, 64, .rosa)], ve: "3 × 8 = 24."),
            ]),
            Paso(frases: [
                Frase("Lo que vale una pieza se llama *valor unitario*.", [.texto("valor", 171, 170, 72, .amarillo), .texto("unitario", 171, 256, 72, .amarillo, en: 0.3)], ve: "Valor unitario."),
            ]),
            Paso(frases: [
                Frase("Sirve para comparar. *6 jugos por $48*: a 8 cada uno.", [.texto("6 por $48", 104, 120, 44, .amarillo), .flecha(210, 106, 248, 106, .gis, en: 0.5), .texto("$8", 294, 120, 52, .amarillo, en: 0.8)], ve: "6 por 48 pesos: 8 pesos."),
                Frase("Y ~8 jugos por $56~: a 7. ¡Convienen más!", [.texto("8 por $56", 104, 250, 44, .rosa), .flecha(210, 236, 248, 236, .gis, en: 0.5), .texto("$7", 294, 250, 52, .rosa, en: 0.8), .encerrar(x: 294, y: 232, .rosa, en: 1.2)], ve: "8 por 56 pesos: 7 pesos, encerrado."),
            ]),
            Paso(frases: [
                Frase("4 boletos cuestan $100. ¿Cuánto cuesta *uno*? Tócalo.", juntar(
                    [.texto("4 boletos: $100", 171, 78, 44, .amarillo)],
                    zip(["$96", "$25", "$400"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 54, en: 0.5 + Double($1) * 0.2) }), ve: "4 boletos, 100 pesos. Abajo, 96, 25 y 400 pesos."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 162), (246, 246), (246, 330)], correcto: 1, marca: "uno",
                              bien: "¡Eso! 100 entre 4 son 25.", casi: "Casi. Reparte los 100 pesos entre los 4 boletos.")),
            Paso(voz: .estela, frases: [
                Frase("El paquete grande cuesta más. Mejor compro el chico, ¿no?", [.texto("chico: $48", 171, 160, 56), .texto("grande: $56", 171, 260, 56, .rosa, en: 0.5)], ve: "Chico, 48 pesos. Grande, 56 pesos."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Cuesta más porque *trae más*: 8 en vez de 6.", [.texto("48 ÷ 6 = 8", 171, 98, 56).comoFijo, .texto("56 ÷ 8 = 7", 171, 176, 56, .amarillo, en: 0.6)], ve: "48 ÷ 6 = 8 y 56 ÷ 8 = 7."),
                Frase("Compara ~el precio de uno~, no el del paquete.", [.texto("7 < 8", 171, 274, 72, .rosa)], ve: "7 es menor que 8."),
                Frase("Cada jugo sale en 7, no en 8: *conviene el grande*.", [.texto("el grande", 171, 362, 60, .amarillo)], ve: "El grande."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "5 conchas son $40. Pinta 3", tipo: .barra(BarraDoble(partes: 5, arriba: .piezas, porArriba: 1, porAbajo: 8, meta: 3)),
                      guia: "40 entre 5: cada parte vale $8.", casi: "Casi. Cada parte es una concha.", bien: "3 conchas cuestan $24."),
            Ejercicio(instruccion: "6 lápices cuestan $42. ¿Y estos?", tipo: .escribir([Cuenta("1 lápiz: $", 7), Cuenta("4 lápices: $", 28)]),
                      guia: "Primero, cuánto cuesta uno.", casi: "Casi. Divide 42 entre 6 y luego multiplica.", bien: "$7 cada uno, y 4 cuestan $28."),
            Ejercicio(instruccion: "¿Qué paquete conviene más?", tipo: .elegir(["3 por $30", "5 por $40", "2 por $24"], correcta: 1),
                      guia: "Busca el precio de uno en cada paquete.", casi: "Casi. Divide el precio entre las piezas.", bien: "A $8 cada uno. Los otros salen a $10 y $12."),
            Ejercicio(instruccion: "Un coche avanza 180 km en 3 horas", tipo: .escribir([Cuenta("En 1 hora, km:", 60), Cuenta("En 5 horas, km:", 300)]),
                      guia: "También sirve con kilómetros: ¿cuánto en una hora?", casi: "Casi. Divide entre 3 y luego multiplica por 5.", bien: "60 km cada hora. En 5 horas, 300."),
            Ejercicio(instruccion: "¿Cuánto cuesta uno?", tipo: .escribir([Cuenta("4 por $20: $", 5), Cuenta("10 por $90: $", 9), Cuenta("8 por $96: $", 12)]),
                      guia: "Reparte el precio entre las piezas.", casi: "Casi. Divide el precio entre las piezas.", bien: "¡Listo! Ya sabes comparar precios."),
        ],
        apunte: Apunte(
            trazos: [.texto("5 conchas: $40", 167, 40, 32), .texto("40 ÷ 5 = 8", 88, 88, 30, .amarillo), .texto("una", 90, 124, 26, .amarillo), .texto("3 × 8 = 24", 250, 88, 30, .rosa), .texto("tres", 250, 124, 26, .rosa)],
            descripcion: "5 conchas cuestan 40 pesos. Una: 40 ÷ 5 = 8. Tres: 3 × 8 = 24.",
            ideas: [.init(titulo: "Primero busca cuánto vale uno.", detalle: "5 cuestan $40: uno, 40 ÷ 5 = $8"), .init(titulo: "Para comparar, usa el precio de uno.", detalle: "6 por $48 es más caro que 8 por $56")],
            errorComun: "Comparar paquetes sin ver cuántas piezas traen."),
        sigue: "Sigue: el signo % y las ofertas.")

    static let deCadaCien = Leccion(
        titulo: "De cada cien",
        saludo: "El signo % está en todos lados: la pila, las ofertas…",
        promesa: "Vas a calcular porcentajes sin calculadora.",
        idea: "El 10 % es una de 10 partes iguales.",
        pasos: [
            Paso(frases: [
                Frase("Toda la barra es *el 100 %*. Aquí, ~200 pesos~.", Trazo.barraDoble(y: 110, partes: 10, llenas: 10, arriba: Array(repeating: "", count: 9) + ["100 %"], abajo: Array(repeating: "", count: 9) + ["$200"]).fijos, ve: "Una barra de 10 partes, toda pintada: 100 por ciento arriba, 200 pesos abajo."),
                Frase("¿Cuánto es ~el 30 %~?", [.texto("30 % = ¿?", 171, 320, 66, .rosa)], ve: "30 por ciento, y un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Son 10 partes. *Cada una es el 10 %*: 20 pesos.", Trazo.barraDoble(y: 110, partes: 10, llenas: 1, arriba: ["10 %"], abajo: ["$20"]).fijos, ve: "La barra con una parte pintada: 10 por ciento, 20 pesos."),
                Frase("El 30 % son 3 partes: ~60 pesos~.", juntar([Trazo(forma: .relleno("M55 112h50v52h-50z"), tinta: .rosa, duracion: 0.4), .linea("M80 110v56", grosor: 2.5, en: 0.3, dura: 0.1)], [.texto("3 × 20 = 60", 171, 320, 58, .rosa, en: 0.6)]), ve: "Otras 2 partes pintadas. 3 × 20 = 60."),
            ]),
            Paso(frases: [
                Frase("*Por ciento* quiere decir ~de cada cien~.", [.texto("30 %", 171, 140, 92, .amarillo), .texto("30 de cada 100", 171, 260, 48, .rosa, en: 0.6)], ve: "30 por ciento: 30 de cada 100."),
            ]),
            Paso(frases: [
                Frase("Hay atajos. *El 50 %* es la mitad…", Trazo.barraDoble(y: 74, partes: 2, llenas: 1, arriba: ["50 %"], abajo: ["$100"], tam: 32).fijos, ve: "La barra en 2 partes, con una pintada: 50 por ciento, 100 pesos."),
                Frase("…y ~el 25 %~, la cuarta parte.", Trazo.barraDoble(y: 254, partes: 4, llenas: 1, arriba: ["25 %"], abajo: ["$50"], tam: 32, .rosa), ve: "La barra en 4 partes, con una pintada: 25 por ciento, 50 pesos."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto es *el 10 % de 80*? Tócalo.", juntar(
                    [.texto("10 % de 80", 171, 78, 54, .amarillo)],
                    zip(["10", "70", "8"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "10 por ciento de 80. Abajo, 10, 70 y 8."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 162), (236, 246), (236, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! 80 entre 10 son 8.", casi: "Casi. Parte el 80 en 10 pedazos iguales.")),
            Paso(voz: .estela, frases: [
                Frase("Entonces el 20 % siempre son 20 pesos, ¿no?", [.texto("20 % = $20", 171, 220, 58, .rosa)], ve: "20 por ciento = 20 pesos."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Depende del total. *De 100* sí son 20…", [.texto("20 % de 100", 122, 130, 42, .amarillo), .texto("= 20", 288, 130, 46, .amarillo, en: 0.5)], ve: "20 por ciento de 100 = 20."),
                Frase("…pero ~de 50~ son solo 10.", [.texto("20 % de 50", 116, 260, 42, .rosa), .texto("= 10", 282, 260, 46, .rosa, en: 0.5)], ve: "20 por ciento de 50 = 10."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Pinta el 30 % de $200", tipo: .barra(BarraDoble(arriba: .porciento, porArriba: 10, porAbajo: 20, meta: 3)),
                      guia: "Cada parte es el 10 %.", casi: "Casi. Cuenta las partes de 10 en 10.", bien: "El 30 % de $200 son $60."),
            Ejercicio(instruccion: "Pinta el 70 % de $50", tipo: .barra(BarraDoble(arriba: .porciento, porArriba: 10, porAbajo: 5, meta: 7)),
                      guia: "Ahora el total es otro: cada parte vale $5.", casi: "Casi. Cuenta las partes de 10 en 10.", bien: "El 70 % de $50 son $35."),
            Ejercicio(instruccion: "¿Qué es el 25 % de algo?", tipo: .elegir(["La mitad", "La cuarta parte", "25 pesos"], correcta: 1),
                      guia: "¿Cuántas veces cabe 25 en 100?", casi: "Casi. 25 cabe 4 veces en 100.", bien: "4 partes de 25 hacen 100."),
            Ejercicio(instruccion: "Saca primero el 10 % y luego los demás", tipo: .escribir([Cuenta("10 % de 60 =", 6), Cuenta("20 % de 60 =", 12), Cuenta("40 % de 60 =", 24)]),
                      guia: "El 20 % son dos veces el 10 %.", casi: "Casi. El 10 % es dividir entre 10.", bien: "6, 12 y 24."),
            Ejercicio(instruccion: "¿Cuánto es?", tipo: .escribir([Cuenta("50 % de 90 =", 45), Cuenta("25 % de 80 =", 20), Cuenta("30 % de 300 =", 90)]),
                      guia: "Usa los atajos: mitad, cuarta parte o de 10 en 10.", casi: "Casi. 50 % es la mitad; 25 %, la cuarta parte.", bien: "¡Listo! Y sin calculadora."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.barra(x: 20, y: 48, ancho: 180, alto: 34, partes: 10, llenas: 3), [.texto("30 %", 74, 40, 28, .amarillo), .texto("$60", 74, 112, 28, .rosa), .texto("100 %", 190, 40, 24), .texto("$200", 190, 110, 24), .texto("10 %", 284, 66, 34, .amarillo), .texto("entre 10", 284, 102, 24)]),
            descripcion: "Una barra de 200 pesos en 10 partes. 3 partes son el 30 por ciento: 60 pesos.",
            ideas: [.init(titulo: "El 10 % es dividir entre 10.", detalle: "10 % de 200 = 20, y 30 % = 60"), .init(titulo: "50 % es la mitad; 25 %, un cuarto.", detalle: "50 % de 90 = 45")],
            errorComun: "Creer que 20 % siempre son 20 pesos."),
        sigue: "Sigue: ¿y el 5 % o el 15 %?")

    static let losDescuentos = Leccion(
        titulo: "Los descuentos",
        saludo: "Hoy vas a saber cuánto pagas de verdad en una oferta.",
        promesa: "Vas a calcular cuánto te quitan y cuánto pagas.",
        idea: "Si quitan el 20 %, pagas el 80 %.",
        pasos: [
            Paso(frases: [
                Frase("Unos tenis de *500 pesos* tienen ~20 % de descuento~.", juntar(Trazo.barraDoble(y: 110, partes: 10, llenas: 10, arriba: [], abajo: Array(repeating: "", count: 9) + [""]), [.texto("$500", 171, 96, 44, .amarillo, en: 0.7), .texto("- 20 %", 171, 240, 60, .rosa, en: 1.2)]), ve: "Una barra de 10 partes, toda pintada: 500 pesos. Abajo, menos 20 por ciento."),
            ]),
            Paso(frases: [
                Frase("Cada parte vale 50. Me quitan ~2 partes: 100~.", juntar(Trazo.barra(x: 26, y: 110, ancho: 270, alto: 56, partes: 10, llenas: 0), [Trazo(forma: .relleno("M244 112h50v52h-50z"), tinta: .rosa, inicio: 0.6), .linea("M269 110v56", grosor: 2.5, en: 0.9, dura: 0.1), .texto("- $100", 262, 96, 32, .rosa, en: 0.9)]).fijos, ve: "La barra con las 2 últimas partes en rosa: menos 100 pesos."),
                Frase("Pago las otras *8 partes*: 400 pesos.", [Trazo(forma: .relleno("M28 112h212v52h-212z"), tinta: .amarillo, duracion: 0.5), .linea((1..<8).map { "M\(26 + $0 * 27) 110v56" }.joined(), grosor: 2.5, en: 0.4, dura: 0.1), .texto("8 × 50 = 400", 171, 320, 52, .amarillo, en: 0.6)], ve: "Las 8 primeras partes en amarillo. 8 × 50 = 400."),
            ]),
            Paso(frases: [
                Frase("El atajo: si quitan 20, *pago el 80 %*.", [.texto("100 % - 20 %", 171, 150, 52), .texto("= 80 %", 171, 250, 78, .amarillo, en: 0.6)], ve: "100 por ciento menos 20 por ciento = 80 por ciento."),
            ]),
            Paso(frases: [
                Frase("Con *15 %* es igual. De $200 me quitan ~30~…", [Trazo.texto("15 % de 200", 171, 110, 52).comoFijo, .texto("= 30", 171, 180, 60, .rosa, en: 0.6)], ve: "15 por ciento de 200 = 30."),
                Frase("…y pago *lo que queda*: 170.", [.texto("200 - 30 = 170", 171, 300, 52, .amarillo)], ve: "200 − 30 = 170."),
            ]),
            Paso(frases: [
                Frase("Con *30 % de descuento*, ¿qué porcentaje pagas? Tócalo.", juntar(
                    [.texto("- 30 %", 171, 78, 58, .amarillo)],
                    zip(["70 %", "30 %", "130 %"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 54, en: 0.5 + Double($1) * 0.2) }), ve: "Menos 30 por ciento. Abajo, 70, 30 y 130 por ciento."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(250, 162), (250, 246), (250, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 100 menos 30 son 70: pagas el 70 %.", casi: "Casi. Quítale el 30 al 100.")),
            Paso(voz: .estela, frases: [
                Frase("El 20 % de 500 son 100. ¡Entonces pago 100!", [.texto("20 % de 500", 171, 160, 54), .texto("¿pago $100?", 171, 280, 56, .rosa, en: 0.6)], ve: "20 por ciento de 500. ¿Pago 100 pesos?"),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Esos 100 son ~lo que te quitan~.", [.texto("quitan: $100", 171, 130, 54, .rosa)], ve: "Quitan: 100 pesos."),
                Frase("Pagas *lo que queda*: 500 menos 100, 400.", [.texto("pagas: $400", 171, 260, 58, .amarillo), .texto("500 - 100", 171, 330, 46, en: 0.5)], ve: "Pagas: 400 pesos. 500 − 100."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Quitan 30 % a $200. Pinta lo que pagas", tipo: .barra(BarraDoble(arriba: .porciento, porArriba: 10, porAbajo: 20, meta: 7)),
                      guia: "Del 100 % te quitan el 30 %.", casi: "Casi. Pinta lo que pagas, no lo que te quitan.", bien: "Pagas el 70 %: $140."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Con 40 % de descuento en $50, pagué $20.", dibujo: ("proporciones", TemaProporciones.v(4, 5, porciento: true)), error: "Pagó lo que le descontaban", otras: ["Sumó el descuento", "Calculó el 4 %"],
                arregla: "Ahora arréglalo: pinta lo que paga", .barra(BarraDoble(arriba: .porciento, porArriba: 10, porAbajo: 5, meta: 6)), guia: "¡Eso fue! Pinta lo que sí se paga.")),
                      guia: "Solo hay un error. ¿Qué son esos $20?", casi: "Casi. El 40 % de $50 sí son $20.", bien: "Le quitan $20 y paga $30."),
            Ejercicio(instruccion: "Quitan el 15 %. ¿Cuánto pagas?", tipo: .elegir(["El 15 %", "El 85 %", "El 115 %"], correcta: 1),
                      guia: "Todo es el 100 %.", casi: "Casi. Quítale 15 al 100.", bien: "100 menos 15 son 85."),
            Ejercicio(instruccion: "Mochila de $300, con 20 % menos", tipo: .escribir([Cuenta("Te quitan: $", 60), Cuenta("Pagas: $", 240)]),
                      guia: "Primero, cuánto es el 20 % de 300.", casi: "Casi. El 10 % de 300 son 30.", bien: "Te quitan $60 y pagas $240."),
            Ejercicio(instruccion: "Con descuento, ¿cuánto pagas?", tipo: .escribir([Cuenta("$80, menos 50 %: $", 40), Cuenta("$200, menos 15 %: $", 170), Cuenta("$60, menos 10 %: $", 54)]),
                      guia: "Primero cuánto quitan; luego, réstalo.", casi: "Casi. Escribe lo que pagas, no lo que te quitan.", bien: "¡Listo! Ya sabes cuánto pagas de verdad."),
        ],
        apunte: Apunte(
            trazos: [.texto("$500 - 20 %", 167, 46, 40), .texto("quitan $100", 88, 98, 28, .rosa), .texto("pagas $400", 246, 98, 30, .amarillo), .texto("20 %", 88, 130, 24, .rosa), .texto("80 %", 246, 130, 24, .amarillo)],
            descripcion: "500 pesos menos 20 por ciento: quitan 100 y pagas 400, el 80 por ciento.",
            ideas: [.init(titulo: "Descuento: pagas lo que queda.", detalle: "Quitan 30 %: pagas el 70 %"), .init(titulo: "Primero cuánto quitan; luego, resta.", detalle: "15 % de 200 = 30, pagas 170")],
            errorComun: "Confundir lo que te quitan con lo que pagas."),
        sigue: "Sigue: ¿y si el precio sube?")

    // MARK: Dibujos

    /// Dos renglones: kilos a la izquierda y pesos a la derecha.
    private static func tabla(_ kilos: [String], _ pesos: [String]) -> [Trazo] {
        zip(kilos, pesos).enumerated().flatMap { i, r -> [Trazo] in
            let y = 114 + Double(i) * 70, cuando = Double(i) * 0.4
            return [.texto(r.0, 112, y, 54, en: cuando), .texto(r.1, 236, y, 54, en: cuando + 0.2)]
        }
    }
}
