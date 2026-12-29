import Foundation

// Del español al álgebra, clases 1 a 4.
extension Leccion {
    static let elNumeroEscondido = Leccion(
        titulo: "El número escondido",
        saludo: "Escondí un número en esta caja. ¿Lo quieres descubrir?",
        promesa: "Vas a usar una letra para hablar de un número que no conoces.",
        idea: "𝒙 es un número que todavía no conoces.",
        pasos: [
            Paso(frases: [
                Frase("En la caja hay *un número*, pero no lo podemos ver.", Trazo.caja(x: 116, y: 130, lado: 110, "?").fijos, ve: "Una caja con un signo de interrogación."),
                Frase("Mientras lo descubro, le pongo de nombre ~𝒙~.", [.flecha(171, 340, 171, 262, .rosa), .texto("𝒙", 171, 396, 60, .rosa, en: 0.5)], ve: "Una flecha señala la caja. Dice x."),
            ]),
            Paso(frases: [
                Frase("Si afuera hay *3 fichas* más…", juntar(Trazo.caja(x: 60, y: 90, lado: 90, "𝒙", .rosa), Trazo.bolitas(3, x: 200, y: 136, r: 15, paso: 42, en: 0.9)).fijos, ve: "La caja con una x y 3 fichas."),
                Frase("…todo junto se escribe ~así~.", [.texto("𝒙 + 3", 171, 310, 88, .rosa)], ve: "x + 3."),
            ]),
            Paso(frases: [
                Frase("¡Abrí la caja! Adentro había un *5*.", [Trazo.texto("𝒙 = 5", 171, 110, 72, .amarillo)].fijos, ve: "x = 5."),
                Frase("Entonces cambio la 𝒙 ~por un 5~, y da 8.", [.texto("𝒙 + 3", 171, 220, 60), .texto("5 + 3 = 8", 171, 320, 66, .rosa, en: 0.7)], ve: "x + 3. Abajo, 5 + 3 = 8."),
            ]),
            Paso(frases: [
                Frase("Si hay *2 cajas iguales*, son 2 veces 𝒙.", juntar(Trazo.caja(x: 70, y: 80, lado: 84, "𝒙"), Trazo.caja(x: 190, y: 80, lado: 84, "𝒙", en: 0.5)).fijos, ve: "Dos cajas con una x."),
                Frase("Se escribe ~pegado~, sin ×, para no confundirlo con la 𝒙.", [.texto("2𝒙", 171, 310, 110, .rosa)], ve: "2x."),
            ]),
            Paso(frases: [
                Frase("Si *𝒙 = 4*, ¿cuánto es 2𝒙? Tócalo.", juntar(
                    [.texto("𝒙 = 4", 171, 78, 56, .amarillo)],
                    zip([24, 8, 6], 0...).map { .texto("\($0)", 110, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "x = 4. Abajo, 24, 8 y 6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 1, marca: "2𝒙",
                              bien: "¡Eso! 2𝒙 es 2 por 4: son 8.", casi: "Casi. 2𝒙 quiere decir 2 veces lo que hay en la caja.")),
            Paso(voz: .vale, frases: [
                Frase("Si 𝒙 es 4, yo digo que 2𝒙 es 24. Nomás los junto, ¿no?", [.texto("2𝒙", 100, 230, 92), .flecha(160, 204, 200, 204, en: 0.5), .texto("24", 266, 230, 92, .rosa, en: 0.8)], ve: "2x, una flecha y 24."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("2𝒙 son *dos cajas*, y en cada una hay un 4.", juntar(Trazo.caja(x: 70, y: 80, lado: 84, "4"), Trazo.caja(x: 190, y: 80, lado: 84, "4", en: 0.5)).fijos, ve: "Dos cajas con un 4."),
                Frase("Por eso se multiplica: ~2 por 4~.", [.texto("2 × 4 = 8", 171, 310, 76, .rosa)], ve: "2 × 4 = 8."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Guarda un número para que dé 8", tipo: .caja(Caja(veces: 1, mas: 3, meta: 8)),
                      guia: "Cambia lo que hay en la caja y mira la cuenta.", casi: "Casi. Fíjate en cuánto da la cuenta.", bien: "Con un 5 en la caja, 𝒙 + 3 da 8."),
            Ejercicio(instruccion: "Si 𝒙 = 5, ¿cuánto es?", tipo: .escribir([Cuenta("𝒙 + 2 =", 7), Cuenta("𝒙 − 1 =", 4), Cuenta("2𝒙 =", 10)]),
                      guia: "Pon un 5 donde veas la 𝒙.", casi: "Casi. Cambia la 𝒙 por 5 y haz la cuenta.", bien: "7, 4 y 10."),
            Ejercicio(instruccion: "3 cajas iguales y 4 fichas. ¿Cómo se escribe?", tipo: .elegir(["3𝒙 + 4", "𝒙 + 3 + 4", "4𝒙 + 3"], correcta: 0),
                      guia: "3 cajas iguales son 3 veces 𝒙.", casi: "Casi. El número pegado a la 𝒙 dice cuántas cajas hay.", bien: "3𝒙 son las cajas, y + 4, las fichas."),
            Ejercicio(instruccion: "Ahora con 2 cajas: que dé 9", tipo: .caja(Caja(veces: 2, mas: 1, meta: 9)),
                      guia: "Las dos cajas guardan el mismo número.", casi: "Casi. Prueba con otro número.", bien: "2 × 4 + 1 = 9. En cada caja va un 4."),
            Ejercicio(instruccion: "Si 𝒙 = 10, ¿cuánto es?", tipo: .escribir([Cuenta("3𝒙 =", 30), Cuenta("𝒙 + 8 =", 18), Cuenta("2𝒙 + 1 =", 21)]),
                      guia: "Acuérdate: 3𝒙 es 3 por lo que vale 𝒙.", casi: "Casi. Un número pegado a la 𝒙 multiplica.", bien: "¡Listo! Ya sabes usar la 𝒙."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.caja(x: 24, y: 34, lado: 52, "𝒙"), Trazo.caja(x: 94, y: 34, lado: 52, "𝒙"), Trazo.bolitas(3, x: 178, y: 62, r: 9, paso: 24, .rosa), [.texto("2𝒙", 238, 124, 38, .amarillo), .texto("+ 3", 292, 124, 38, .rosa), .texto("se escribe", 120, 122, 26)]),
            descripcion: "Dos cajas con x y 3 fichas se escriben 2x + 3.",
            ideas: [.init(titulo: "𝒙 es un número que no conoces.", detalle: "Si 𝒙 = 5, 𝒙 + 3 es 8"), .init(titulo: "2𝒙 quiere decir 2 veces 𝒙.", detalle: "Si 𝒙 = 4, 2𝒙 es 8")],
            errorComun: "Pegar los números: si 𝒙 = 4, 2𝒙 no es 24."),
        sigue: "Sigue: traducir frases completas.")

    static let dePalabrasASimbolos = Leccion(
        titulo: "De palabras a símbolos",
        saludo: "Hoy vas a ser traductor: de español a matemáticas.",
        promesa: "Vas a convertir una frase en una cuenta con 𝒙, parte por parte.",
        idea: "Traduce la frase por partes.",
        pasos: [
            Paso(frases: [
                Frase("Esta es la frase. Tiene *3 partes*.", renglones.fijos, ve: "El doble de, un número, más 3."),
                Frase("¿Cómo la escribo ~con símbolos~?", [.texto("¿?", 280, 220, 84, .rosa)], ve: "Un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("*El doble* es 2 veces: pongo un 2.", juntar(renglones.map { t in
                    var t = t.comoFijo
                    t.inicio = 0
                    t.duracion = 0.1
                    return t
                }, [.texto("2", 280, 120, 68, .amarillo, en: 0.6)]), ve: "El doble de: 2."),
                Frase("El número no lo conozco: es ~𝒙~.", [.texto("𝒙", 280, 210, 68, .rosa)], ve: "Un número: x."),
                Frase("Y *más 3* se queda igual.", [.texto("+ 3", 280, 300, 62, .amarillo)], ve: "Más 3: + 3."),
            ]),
            Paso(frases: [
                Frase("Lo junto todo y *queda así*.", [Trazo.texto("2𝒙 + 3", 171, 150, 96, .amarillo)].fijos, ve: "2x + 3."),
                Frase("Pruebo con el 5: el doble es 10, ~más 3, 13~.", [.texto("2 × 5 + 3 = 13", 171, 300, 54, .rosa)], ve: "2 × 5 + 3 = 13."),
            ]),
            Paso(frases: [
                Frase("*La mitad* es dividir entre 2.", [.texto("la mitad de", 171, 80, 42), .texto("un número", 171, 124, 42), .texto("𝒙 ÷ 2", 171, 196, 60, .amarillo, en: 0.6)], ve: "La mitad de un número: x ÷ 2."),
                Frase("Y ~5 menos que un número~ es quitarle 5.", [.texto("5 menos que", 171, 270, 42), .texto("un número", 171, 314, 42), .texto("𝒙 - 5", 171, 386, 60, .rosa, en: 0.6)], ve: "5 menos que un número: x − 5."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *el triple de un número*? Tócalo.", juntar(
                    [.texto("el triple", 171, 78, 52, .amarillo)],
                    zip(["𝒙 + 3", "3𝒙", "𝒙 ÷ 3"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 54, en: 0.5 + Double($1) * 0.2) }), ve: "El triple. Abajo, x + 3, 3x y x ÷ 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(250, 162), (250, 246), (250, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! El triple es 3 veces: 3𝒙.", casi: "Casi. El triple quiere decir 3 veces el número.")),
            Paso(voz: .vale, frases: [
                Frase("«5 menos que un número» empieza con 5. ¿No es 5 menos 𝒙?", [.texto("5 - 𝒙", 171, 230, 96, .rosa)], ve: "5 − x."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("Prueba con el 8: *5 menos que 8* son 3.", [.texto("8 - 5 = 3", 171, 130, 70, .amarillo)], ve: "8 − 5 = 3."),
                Frase("Los 5 se le quitan ~al número~. Por eso va primero.", [.texto("𝒙 - 5", 171, 300, 90, .rosa)], ve: "x − 5."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["El doble de", "un número,", "más 3"], [("2", 0), ("𝒙", 1), ("+ 3", 2)], otras: ["3", "+ 2", "− 3"], prueba: "2 × 5 + 3 = 13")),
                      guia: "Toca el símbolo de la parte marcada.", casi: "Casi. Lee otra vez la parte marcada.", bien: "Se escribe 2𝒙 + 3. Con el 5 da 13."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["La mitad de", "un número,", "menos 1"], [("𝒙", 1), ("÷ 2", 0), ("− 1", 2)], otras: ["2", "+ 1", "− 2"], prueba: "8 ÷ 2 − 1 = 3")),
                      guia: "Para sacar la mitad, primero necesitas el número.", casi: "Casi. La mitad es dividir entre 2.", bien: "Se escribe 𝒙 ÷ 2 − 1. Con el 8 da 3."),
            Ejercicio(instruccion: "¿Qué frase dice 𝒙 + 6?", tipo: .elegir(["6 veces un número", "Un número más 6", "El doble de 6"], correcta: 1),
                      guia: "Lee cada parte: 𝒙, y luego + 6.", casi: "Casi. El signo + quiere decir más.", bien: "𝒙 es un número, y + 6 es «más 6»."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["7 menos que", "el triple de", "un número"], [("3", 1), ("𝒙", 2), ("− 7", 0)], otras: ["7", "+ 3", "÷ 3"], prueba: "3 × 4 − 7 = 5")),
                      guia: "¿A quién se le quitan los 7? Eso va primero.", casi: "Casi. Los 7 se quitan al final.", bien: "Se escribe 3𝒙 − 7. Con el 4 da 5."),
            Ejercicio(instruccion: "Un número vale 4. ¿Cuánto es…", tipo: .escribir([Cuenta("su doble?", 8), Cuenta("su triple, más 1?", 13), Cuenta("su mitad?", 2)]),
                      guia: "Traduce primero y luego haz la cuenta.", casi: "Casi. Doble: por 2. Triple: por 3. Mitad: entre 2.", bien: "¡Listo! Ya traduces del español."),
        ],
        apunte: Apunte(
            trazos: [.texto("el doble", 86, 42, 28), .texto("2𝒙", 86, 82, 36, .amarillo), .texto("el triple", 86, 114, 24), .texto("3𝒙", 156, 116, 30, .amarillo), .linea("M184 16V128", .rosa), .texto("la mitad", 258, 42, 28), .texto("𝒙 ÷ 2", 258, 82, 36, .amarillo), .texto("5 menos: 𝒙 - 5", 258, 116, 22)],
            descripcion: "El doble es 2x, el triple es 3x, la mitad es x ÷ 2 y 5 menos es x − 5.",
            ideas: [.init(titulo: "Traduce la frase por partes.", detalle: "El doble de un número, más 3: 2𝒙 + 3"), .init(titulo: "Pruébala con un número.", detalle: "Si es 5: 2 × 5 + 3 = 13")],
            errorComun: "Traducir en orden sin leer la frase completa."),
        sigue: "Sigue: dos frases que se parecen mucho.")

    static let elOrdenImporta = Leccion(
        titulo: "El orden importa",
        saludo: "Dos frases casi iguales pueden decir cosas muy distintas.",
        promesa: "Vas a usar paréntesis para traducir frases con «la suma de».",
        idea: "«La suma de» se escribe con paréntesis.",
        pasos: [
            Paso(frases: [
                Frase("El doble de un número, *más 3*. Esa ya la conoces.", juntar(Trazo.caja(x: 34, y: 80, lado: 70, "𝒙"), Trazo.caja(x: 128, y: 80, lado: 70, "𝒙", en: 0.3), Trazo.bolitas(3, x: 234, y: 116, r: 13, paso: 34, en: 0.9), [.texto("2𝒙 + 3", 171, 208, 52, .amarillo, en: 1.5)]), ve: "Dos cajas y 3 fichas: 2x + 3."),
                Frase("¿Y el doble de ~la suma de un número y 3~?", [.texto("¿?", 171, 340, 90, .rosa)], ve: "Un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Aquí primero *se juntan* el número y el 3.", grupo(y: 70, .amarillo).fijos, ve: "Una caja y 3 fichas, encerradas juntas."),
                Frase("Y ~todo eso~ va 2 veces.", grupo(y: 220, .rosa), ve: "Otro grupo igual: una caja y 3 fichas."),
            ]),
            Paso(frases: [
                Frase("Como va junto, lleva *paréntesis*.", [Trazo.texto("2(𝒙 + 3)", 171, 150, 88, .amarillo)].fijos, ve: "2(x + 3)."),
                Frase("El 2 pegado al paréntesis ~multiplica~ a todo.", [.texto("2 × (𝒙 + 3)", 171, 300, 64, .rosa)], ve: "2 × (x + 3)."),
            ]),
            Paso(frases: [
                Frase("Prueba las dos con el 5. La primera da *13*.", [.texto("2𝒙 + 3", 171, 90, 54), .texto("2 × 5 + 3 = 13", 171, 156, 48, .amarillo, en: 0.7)], ve: "2x + 3: 2 × 5 + 3 = 13."),
                Frase("La segunda da ~16~. ¡No son iguales!", [.texto("2(𝒙 + 3)", 171, 270, 54), .texto("2 × 8 = 16", 171, 336, 48, .rosa, en: 0.7)], ve: "2(x + 3): 2 × 8 = 16."),
            ]),
            Paso(frases: [
                Frase("*El triple de la suma* de un número y 2, ¿cuál es? Tócalo.",
                      zip(["3𝒙 + 2", "3(𝒙 + 2)", "𝒙 + 6"], 0...).map { .texto($0, 124, 110 + Double($1) * 100, 52, en: Double($1) * 0.25) }, ve: "3x + 2, 3(x + 2) y x + 6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(276, 92), (276, 192), (276, 292)], correcto: 1, marca: "sí",
                              bien: "¡Eso! Primero la suma, y luego 3 veces todo.", casi: "Casi. «La suma de» va junta: necesita paréntesis.")),
            Paso(voz: .vale, frases: [
                Frase("¿Y si escribo 2𝒙 + 6? También me da 16 con el 5.", [.texto("2𝒙 + 6", 171, 170, 84), .texto("2 × 5 + 6 = 16", 171, 290, 50, .amarillo, en: 0.8)], ve: "2x + 6. 2 × 5 + 6 = 16."),
            ], cara: .sorpresa, pose: .baja, boton: "¿Se vale?", valeSonrie: true),
            Paso(frases: [
                Frase("¡Sí! Son *2 cajas* y ~6 fichas~: 3 de cada grupo.", juntar(Trazo.caja(x: 60, y: 70, lado: 66, "𝒙"), Trazo.caja(x: 150, y: 70, lado: 66, "𝒙", en: 0.3), Trazo.bolitas(3, x: 246, y: 88, r: 12, paso: 32, .rosa, en: 0.8), Trazo.bolitas(3, x: 246, y: 124, r: 12, paso: 32, .rosa, en: 1.2)), ve: "Dos cajas y 6 fichas."),
                Frase("Es lo mismo, *acomodado* de otra forma.", [.texto("2(𝒙 + 3)", 171, 240, 62, .amarillo), .texto("= 2𝒙 + 6", 171, 330, 62, .amarillo, en: 0.6)], ve: "2(x + 3) = 2x + 6."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["El doble de", "la suma de un número y 3"], [("2", 0), ("(𝒙 + 3)", 1)], otras: ["𝒙 + 3", "(𝒙 − 3)", "3"], prueba: "2 × (5 + 3) = 16")),
                      guia: "«La suma de» va junta.", casi: "Casi. ¿Qué parte tiene que ir junta?", bien: "Se escribe 2(𝒙 + 3). Con el 5 da 16."),
            Ejercicio(instruccion: "¿Cuál es el triple de un número, más 4?", tipo: .elegir(["3(𝒙 + 4)", "3𝒙 + 4", "4𝒙 + 3"], correcta: 1),
                      guia: "¿Dice «la suma de»? Fíjate bien.", casi: "Casi. Aquí el 4 se suma al final.", bien: "Primero el triple, y al final más 4."),
            Ejercicio(instruccion: "Si 𝒙 = 2, ¿cuánto es?", tipo: .escribir([Cuenta("2𝒙 + 3 =", 7), Cuenta("2(𝒙 + 3) =", 10), Cuenta("5(𝒙 − 1) =", 5)]),
                      guia: "Primero el paréntesis, si hay.", casi: "Casi. Pon un 2 en la 𝒙 y empieza por el paréntesis.", bien: "7, 10 y 5."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["La mitad de", "la suma de un número y 8"], [("(𝒙 + 8)", 1), ("÷ 2", 0)], otras: ["𝒙 + 8", "− 2", "2"], prueba: "(4 + 8) ÷ 2 = 6")),
                      guia: "Primero escribe lo que se va a partir.", casi: "Casi. Primero va la suma, con paréntesis.", bien: "Se escribe (𝒙 + 8) ÷ 2. Con el 4 da 6."),
            Ejercicio(instruccion: "¿Cuál vale lo mismo que 2(𝒙 + 5)?", tipo: .elegir(["2𝒙 + 5", "𝒙 + 10", "2𝒙 + 10"], correcta: 2),
                      guia: "Son 2 grupos, y cada uno tiene 𝒙 y 5 fichas.", casi: "Casi. Los 5 también van 2 veces.", bien: "2 veces 𝒙 y 2 veces 5: 2𝒙 + 10."),
        ],
        apunte: Apunte(
            trazos: [.texto("el doble, más 3", 88, 36, 24), .texto("2𝒙 + 3", 88, 92, 42, .amarillo), .linea("M176 16V128", .rosa), .texto("el doble de la suma", 256, 36, 18), .texto("2(𝒙 + 3)", 256, 92, 40, .rosa)],
            descripcion: "El doble, más 3: 2x + 3. El doble de la suma: 2(x + 3).",
            ideas: [.init(titulo: "«La suma de» lleva paréntesis.", detalle: "Doble de la suma de 𝒙 y 3: 2(𝒙 + 3)"), .init(titulo: "El número pegado multiplica a todo.", detalle: "2(𝒙 + 3) = 2𝒙 + 6")],
            errorComun: "Duplicar solo el número y olvidar lo demás."),
        sigue: "Sigue: hacer más cortas las expresiones.")

    static let juntarLasEquis = Leccion(
        titulo: "Cajas con cajas",
        saludo: "Hoy vamos a ordenar: cajas con cajas, fichas con fichas.",
        promesa: "Vas a hacer más corta una expresión sin cambiar lo que vale.",
        idea: "Cajas con cajas, fichas con fichas.",
        pasos: [
            Paso(frases: [
                Frase("Hay *2 cajas*, ~3 fichas~ y otra caja más.", juntar(
                    Trazo.caja(x: 24, y: 90, lado: 62, "𝒙"), Trazo.caja(x: 106, y: 90, lado: 62, "𝒙", en: 0.3), Trazo.bolitas(3, x: 192, y: 122, r: 9, paso: 22, .rosa, en: 0.8), Trazo.caja(x: 264, y: 90, lado: 62, "𝒙", en: 1.4)).fijos, ve: "Dos cajas, 3 fichas y otra caja."),
                Frase("Se escribe así, pero se puede *acortar*.", [.texto("2𝒙 + 3 + 𝒙", 171, 290, 66, .amarillo)], ve: "2x + 3 + x."),
            ]),
            Paso(frases: [
                Frase("Junto *las cajas*: 2 y 1 son 3.", [Trazo.texto("2𝒙 + 3 + 𝒙", 171, 100, 62).comoFijo, .subraya(66, 116, y: 118, en: 0.6), .subraya(244, 280, y: 118, en: 0.8), .texto("3𝒙", 110, 250, 84, .amarillo, en: 1.3)], ve: "En 2x + 3 + x, están subrayadas 2x y x. Abajo, 3x."),
                Frase("Y ~las fichas~ van aparte.", [.texto("+ 3", 236, 250, 84, .rosa)], ve: "3x + 3."),
            ]),
            Paso(frases: [
                Frase("Los que se pueden juntar *tienen nombre*.", [.texto("2𝒙 y 𝒙", 171, 90, 64), .texto("términos", 171, 180, 50, .amarillo, en: 0.7), .texto("semejantes", 171, 230, 50, .amarillo, en: 0.9)], ve: "2x y x son términos semejantes."),
                Frase("Ojo: una 𝒙 sola es ~una~, aunque el 1 no se escriba.", [.texto("𝒙 = 1𝒙", 171, 350, 72, .rosa)], ve: "x = 1x."),
            ]),
            Paso(frases: [
                Frase("¿Cómo queda más corta *4𝒙 + 2 + 3𝒙*? Tócala.", juntar(
                    [.texto("4𝒙 + 2 + 3𝒙", 171, 78, 50, .amarillo)],
                    zip(["9𝒙", "7𝒙 + 2", "7𝒙 + 5"], 0...).map { .texto($0, 122, 180 + Double($1) * 84, 52, en: 0.5 + Double($1) * 0.2) }), ve: "4x + 2 + 3x. Abajo, 9x, 7x + 2 y 7x + 5."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(262, 162), (262, 246), (262, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! 4 y 3 cajas son 7, y las 2 fichas van aparte.", casi: "Casi. Junta solo las que llevan 𝒙.")),
            Paso(voz: .vale, frases: [
                Frase("Entonces 3𝒙 + 3 son 6𝒙, ¿no? Porque 3 y 3 son 6.", [.texto("3𝒙 + 3", 171, 160, 84), .texto("6𝒙", 171, 300, 96, .rosa, en: 0.6)], ve: "3x + 3. Abajo, 6x."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("Prueba con un 2 en la caja. 3𝒙 + 3 da *9*.", [.texto("3 × 2 + 3 = 9", 171, 130, 58, .amarillo)], ve: "3 × 2 + 3 = 9."),
                Frase("Y 6𝒙 da ~12~. No es lo mismo: no se pueden juntar.", [.texto("6 × 2 = 12", 171, 260, 58, .rosa)], ve: "6 × 2 = 12."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "2 cajas, 3 fichas y 1 caja más. ¿Qué es?", tipo: .elegir(["6𝒙", "3𝒙 + 3", "2𝒙 + 4"], correcta: 1),
                      guia: "Cuenta las cajas por un lado y las fichas por otro.", casi: "Casi. Las fichas no se juntan con las cajas.", bien: "3 cajas y 3 fichas: 3𝒙 + 3."),
            Ejercicio(instruccion: "¿En qué se equivocó Vale?", tipo: .corregir(Correccion(
                dice: "Con 𝒙 = 4, hice 2(𝒙 + 3) y me salió 11.", dibujo: ("algebra", TemaAlgebra.v(4, 2, 3)), error: "Solo duplicó la 𝒙", otras: ["Se le olvidó el 3", "Puso otro número en la 𝒙"],
                arregla: "Ahora arréglalo: 2 × (4 + 3)", .reducir(Reduccion("2 × (4 + 3)")), guia: "¡Eso fue! Toca los signos en el orden correcto.")),
                      guia: "Solo hay un error. ¿Cuántas fichas debía haber?", casi: "Casi. El 2 multiplica a todo el paréntesis.", bien: "2 × 7 = 14. Eran 2 grupos completos."),
            Ejercicio(instruccion: "Junta las cajas", tipo: .escribir([Cuenta("2𝒙 + 5𝒙 =", 7, "𝒙"), Cuenta("6𝒙 − 2𝒙 =", 4, "𝒙"), Cuenta("𝒙 + 3𝒙 =", 4, "𝒙")]),
                      guia: "¿Cuántas cajas hay en total?", casi: "Casi. Una 𝒙 sola cuenta como 1.", bien: "7𝒙, 4𝒙 y 4𝒙."),
            Ejercicio(instruccion: "¿Cómo queda más corta 5𝒙 + 1 + 2𝒙?", tipo: .elegir(["8𝒙", "7𝒙 + 3", "7𝒙 + 1"], correcta: 2),
                      guia: "Primero junta las cajas.", casi: "Casi. El 1 es una ficha: va aparte.", bien: "5 y 2 cajas son 7, y 1 ficha."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["Un número,", "más su doble,", "más 4"], [("𝒙", 0), ("+ 2𝒙", 1), ("+ 4", 2)], otras: ["+ 2", "2𝒙", "+ 4𝒙"], prueba: "5 + 2 × 5 + 4 = 19")),
                      guia: "Su doble es 2 veces el mismo número.", casi: "Casi. Lee otra vez la parte marcada.", bien: "𝒙 + 2𝒙 + 4, o más corta: 3𝒙 + 4."),
        ],
        apunte: Apunte(
            trazos: [.texto("2𝒙 + 3 + 𝒙", 167, 50, 42), .subraya(96, 132, y: 64), .subraya(216, 244, y: 64), .texto("= 3𝒙", 134, 118, 42, .amarillo), .texto("+ 3", 212, 118, 42, .rosa)],
            descripcion: "2x + 3 + x = 3x + 3.",
            ideas: [.init(titulo: "Junta solo los que llevan 𝒙.", detalle: "2𝒙 + 𝒙 = 3𝒙"), .init(titulo: "Los números sueltos van aparte.", detalle: "4𝒙 + 2 + 3𝒙 = 7𝒙 + 2")],
            errorComun: "Juntar cajas con fichas: 3𝒙 + 3 no es 6𝒙."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    private static let renglones: [Trazo] = [.texto("el doble de", 116, 116, 44), .texto("un número", 116, 206, 44, en: 0.4), .texto("más 3", 116, 296, 44, en: 0.8)]

    /// Una caja y 3 fichas que van juntas.
    private static func grupo(y: Double, _ tinta: Trazo.Tinta) -> [Trazo] {
        juntar(Trazo.caja(x: 74, y: y + 22, lado: 70, "𝒙", tinta), Trazo.bolitas(3, x: 180, y: y + 58, r: 13, paso: 36, tinta, en: 0.6),
               [.linea("M50 \(y)H292Q304 \(y) 304 \(y + 12)V\(y + 104)Q304 \(y + 116) 292 \(y + 116)H50Q38 \(y + 116) 38 \(y + 104)V\(y + 12)Q38 \(y) 50 \(y)", en: 1.2)])
    }
}
