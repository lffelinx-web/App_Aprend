import Foundation

// Del español al álgebra: la 𝒙, las frases, los paréntesis y juntar. Las demás están en ClasesAlgebraNuevas.swift.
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
                Frase("Si le ~quitas 2~ a lo que hay en la caja…", juntar(Trazo.caja(x: 128, y: 70, lado: 84, "𝒙"), [.flecha(222, 112, 292, 112, .rosa, en: 0.6), .texto("2", 312, 128, 50, .rosa, en: 0.9)]).fijos, ve: "Una caja con una x. Una flecha saca 2."),
                Frase("…escribes *𝒙 − 2*. Con el 5, quedan 3.", [.texto("𝒙 - 2", 171, 240, 72, .amarillo), .texto("5 - 2 = 3", 171, 340, 60, .amarillo, en: 0.7)], ve: "x − 2. 5 − 2 = 3."),
            ]),
            Paso(frases: [
                Frase("Si *𝒙 = 4*, ¿cuánto es 𝒙 + 3? Tócalo.", juntar(
                    [.texto("𝒙 = 4", 171, 78, 56, .amarillo)],
                    zip([43, 12, 7], 0...).map { .texto("\($0)", 110, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "x = 4. Abajo, 43, 12 y 7."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! Cambias la 𝒙 por 4: 4 más 3 son 7.", casi: "Casi. Quita la 𝒙, pon un 4 y suma.")),
            Paso(voz: .estela, frases: [
                Frase("Hace rato 𝒙 valía 5 y ahora 4. ¿No valía siempre 5?", [.texto("𝒙 = 5", 171, 150, 72), .texto("𝒙 = 4", 171, 270, 72, .rosa, en: 0.6)], ve: "x = 5 y x = 4."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("En cada problema, la caja guarda *otro número*.", juntar(Trazo.caja(x: 60, y: 70, lado: 84, "5"), Trazo.caja(x: 200, y: 70, lado: 84, "4", en: 0.6)).fijos, ve: "Una caja con un 5 y otra con un 4."),
                Frase("Pero en el mismo problema, ~todas las 𝒙 valen igual~.", [.texto("𝒙 + 𝒙", 171, 260, 66), .texto("4 + 4", 171, 350, 66, .rosa, en: 0.6)], ve: "x + x. Abajo, 4 + 4."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Guarda un número para que dé 8", tipo: .caja(Caja(veces: 1, mas: 3, meta: 8)),
                      guia: "Cambia lo que hay en la caja y mira la cuenta.", casi: "Casi. Fíjate en cuánto da la cuenta.", bien: "Con un 5 en la caja, 𝒙 + 3 da 8."),
            Ejercicio(instruccion: "Si 𝒙 = 5, ¿cuánto es?", tipo: .escribir([Cuenta("𝒙 + 2 =", 7), Cuenta("𝒙 − 1 =", 4), Cuenta("𝒙 + 10 =", 15)]),
                      guia: "Pon un 5 donde veas la 𝒙.", casi: "Casi. Cambia la 𝒙 por 5 y haz la cuenta.", bien: "7, 4 y 15."),
            Ejercicio(instruccion: "Una caja y 4 fichas. ¿Cómo se escribe?", tipo: .elegir(["𝒙 + 4", "4 + 4", "𝒙 − 4"], correcta: 0),
                      guia: "Lo que hay en la caja se llama 𝒙.", casi: "Casi. Las fichas se suman a la caja.", bien: "𝒙 es la caja, y + 4, las fichas."),
            Ejercicio(instruccion: "Guarda otro número para que dé 12", tipo: .caja(Caja(veces: 1, mas: 5, meta: 12)),
                      guia: "Hay 5 fichas afuera. ¿Cuánto falta?", casi: "Casi. Prueba con otro número.", bien: "7 + 5 = 12: 𝒙 vale 7."),
            Ejercicio(instruccion: "Otro problema: si 𝒙 = 9, ¿cuánto es?", tipo: .escribir([Cuenta("𝒙 + 1 =", 10), Cuenta("𝒙 − 4 =", 5), Cuenta("𝒙 − 9 =", 0)]),
                      guia: "La caja ya guarda otro número: un 9.", casi: "Casi. Cambia la 𝒙 por 9.", bien: "¡Listo! Ya sabes usar la 𝒙."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.caja(x: 34, y: 28, lado: 56, "𝒙"), Trazo.bolitas(3, x: 122, y: 58, r: 10, paso: 26, .rosa), [.texto("𝒙 + 3", 96, 124, 36, .amarillo), .flecha(196, 58, 226, 58, .gis), .texto("𝒙 = 5", 276, 54, 34), .texto("5 + 3 = 8", 262, 108, 32, .rosa)]),
            descripcion: "Una caja con x y 3 fichas es x + 3. Si x = 5, da 8.",
            ideas: [.init(titulo: "𝒙 es un número que no conoces.", detalle: "Si 𝒙 = 5, 𝒙 + 3 es 8"), .init(titulo: "En cada problema puede ser otro.", detalle: "Ayer valía 5 y hoy vale 4")],
            errorComun: "Creer que 𝒙 siempre vale lo mismo."),
        sigue: "Sigue: ¿y si hay varias cajas iguales?")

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
                Frase("Pruebo con el 5: el doble es 10, ~más 3, 13~.", [.texto("2(5) + 3 = 13", 171, 300, 54, .rosa)], ve: "2 por 5 + 3 = 13."),
            ]),
            Paso(frases: [
                Frase("Otras palabras dicen lo mismo. *Aumentado en 5*: más 5.", [.texto("aumentado en 5", 124, 110, 34), .texto("+ 5", 290, 114, 48, .amarillo, en: 0.5)], ve: "Aumentado en 5: + 5."),
                Frase("~Disminuido en 2~: menos 2.", [.texto("disminuido en 2", 124, 210, 34), .texto("- 2", 290, 214, 48, .rosa, en: 0.5)], ve: "Disminuido en 2: − 2."),
                Frase("*El producto de 4 y un número*: 4𝒙.", [.texto("producto", 124, 310, 34), .texto("4𝒙", 290, 314, 48, .amarillo, en: 0.5)], ve: "Producto: 4x."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *el triple de un número*? Tócalo.", juntar(
                    [.texto("el triple", 171, 78, 52, .amarillo)],
                    zip(["𝒙 + 3", "3𝒙", "𝒙 ÷ 3"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 54, en: 0.5 + Double($1) * 0.2) }), ve: "El triple. Abajo, x + 3, 3x y x ÷ 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(250, 162), (250, 246), (250, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! El triple es 3 veces: 3𝒙.", casi: "Casi. El triple quiere decir 3 veces el número.")),
            Paso(voz: .estela, frases: [
                Frase("¿Cómo lo traduzco si no sé qué número es?", [.texto("un número…", 171, 170, 56), .texto("¿cuál?", 171, 290, 70, .rosa, en: 0.6)], ve: "Un número… ¿cuál?"),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("No necesitas saberlo: la 𝒙 *le guarda su lugar*.", juntar(Trazo.caja(x: 126, y: 50, lado: 90, "𝒙", .amarillo), [.texto("2𝒙 + 3", 171, 220, 60, en: 0.8)]), ve: "Una caja con una x. 2x + 3."),
                Frase("Si después te dicen que es 5, ~la cambias~.", [.texto("2(5) + 3 = 13", 171, 330, 54, .rosa)], ve: "2 por 5 + 3 = 13."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["El doble de", "un número,", "más 3"], [("2", 0), ("𝒙", 1), ("+ 3", 2)], otras: ["3", "+ 2", "− 3"], prueba: "2(5) + 3 = 13")),
                      guia: "Toca el símbolo de la parte marcada.", casi: "Casi. Lee otra vez la parte marcada.", bien: "Se escribe 2𝒙 + 3. Con el 5 da 13."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["El triple de", "un número,", "menos 4"], [("3", 0), ("𝒙", 1), ("− 4", 2)], otras: ["4", "+ 4", "+ 3"], prueba: "3(5) − 4 = 11")),
                      guia: "El triple es 3 veces.", casi: "Casi. Lee otra vez la parte marcada.", bien: "Se escribe 3𝒙 − 4. Con el 5 da 11."),
            Ejercicio(instruccion: "¿Cuál es «el producto de 6 y un número»?", tipo: .elegir(["𝒙 + 6", "6𝒙", "66"], correcta: 1),
                      guia: "Producto es el resultado de multiplicar.", casi: "Casi. Producto quiere decir por, no más.", bien: "6 por 𝒙 se escribe 6𝒙."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["Un número", "aumentado en 8"], [("𝒙", 0), ("+ 8", 1)], otras: ["8", "− 8", "8𝒙"], prueba: "5 + 8 = 13")),
                      guia: "Aumentar es sumar.", casi: "Casi. Lee otra vez la parte marcada.", bien: "Se escribe 𝒙 + 8. Con el 5 da 13."),
            Ejercicio(instruccion: "Un número vale 4. ¿Cuánto es…", tipo: .escribir([Cuenta("su doble?", 8), Cuenta("su triple, más 1?", 13), Cuenta("su doble, menos 3?", 5)]),
                      guia: "Traduce primero y luego haz la cuenta.", casi: "Casi. Doble: por 2. Triple: por 3.", bien: "¡Listo! Ya traduces del español."),
        ],
        apunte: Apunte(
            trazos: [.texto("el doble", 86, 42, 28), .texto("2𝒙", 86, 82, 36, .amarillo), .texto("el triple", 86, 114, 24), .texto("3𝒙", 156, 116, 30, .amarillo), .linea("M184 16V128", .rosa), .texto("aumentado", 246, 42, 21), .texto("+", 316, 44, 32, .amarillo), .texto("disminuido", 246, 80, 21), .texto("-", 316, 80, 32, .amarillo), .texto("producto", 246, 118, 21), .texto("por", 306, 118, 24, .amarillo)],
            descripcion: "El doble es 2x y el triple es 3x. Aumentado es más, disminuido es menos y producto es por.",
            ideas: [.init(titulo: "Traduce la frase por partes.", detalle: "El doble de un número, más 3: 2𝒙 + 3"), .init(titulo: "Pruébala con un número.", detalle: "Si es 5: 2(5) + 3 = 13")],
            errorComun: "Confundir el triple, 3𝒙, con 3 más, 𝒙 + 3."),
        sigue: "Sigue: frases tramposas.")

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
                Frase("Aquí primero *se juntan* el número y el 3.", Trazo.grupoDeCaja(y: 70, .amarillo).fijos, ve: "Una caja y 3 fichas, encerradas juntas."),
                Frase("Y ~todo eso~ va 2 veces.", Trazo.grupoDeCaja(y: 220, .rosa), ve: "Otro grupo igual: una caja y 3 fichas."),
            ]),
            Paso(frases: [
                Frase("Como va junto, lleva *paréntesis*.", [Trazo.texto("2(𝒙 + 3)", 171, 150, 88, .amarillo)].fijos, ve: "2(x + 3)."),
                Frase("El 2 pegado al paréntesis ~multiplica~ a todo.", [.texto("2 veces (𝒙 + 3)", 171, 300, 50, .rosa)], ve: "2 veces x + 3."),
            ]),
            Paso(frases: [
                Frase("Prueba las dos con el 5. La primera da *13*.", [.texto("2𝒙 + 3", 171, 90, 54), .texto("2(5) + 3 = 13", 171, 156, 48, .amarillo, en: 0.7)], ve: "2x + 3: 2 por 5 + 3 = 13."),
                Frase("La segunda da ~16~. ¡No son iguales!", [.texto("2(𝒙 + 3)", 171, 270, 54), .texto("2(8) = 16", 171, 336, 48, .rosa, en: 0.7)], ve: "2(x + 3): 2 por 8 = 16."),
            ]),
            Paso(frases: [
                Frase("¿Y la mitad de *la suma de un número y 8*? También va junta.", [Trazo.texto("(𝒙 + 8)", 124, 120, 68, .amarillo)].fijos, ve: "x + 8 entre paréntesis."),
                Frase("Primero la suma, y a todo eso ~entre 2~.", [Trazo.texto("÷ 2", 286, 120, 62, .rosa)].fijos, ve: "(x + 8) ÷ 2."),
                Frase("Con un 4: 4 más 8 son 12, y *la mitad es 6*.", [.texto("(4 + 8) ÷ 2", 171, 240, 54), .texto("12 ÷ 2 = 6", 171, 330, 60, .amarillo, en: 0.6)], ve: "(4 + 8) ÷ 2 es 12 ÷ 2 = 6."),
            ]),
            Paso(frases: [
                Frase("*El triple de la suma* de un número y 2, ¿cuál es? Tócalo.",
                      zip(["3𝒙 + 2", "3(𝒙 + 2)", "𝒙 + 6"], 0...).map { .texto($0, 124, 110 + Double($1) * 100, 52, en: Double($1) * 0.25) }, ve: "3x + 2, 3(x + 2) y x + 6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(276, 92), (276, 192), (276, 292)], correcto: 1, marca: "sí",
                              bien: "¡Eso! Primero la suma, y luego 3 veces todo.", casi: "Casi. «La suma de» va junta: necesita paréntesis.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si no pongo el paréntesis? Se entiende, ¿no?", [.texto("2𝒙 + 3", 171, 220, 90, .rosa)], ve: "2x + 3."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No: sin él, el 3 ~va una sola vez~.", juntar(Trazo.caja(x: 34, y: 50, lado: 62, "𝒙"), Trazo.caja(x: 112, y: 50, lado: 62, "𝒙", en: 0.3), Trazo.bolitas(3, x: 212, y: 82, r: 12, paso: 32, .rosa, en: 0.7), [.texto("2𝒙 + 3", 171, 166, 44, .rosa, en: 1.2)]).fijos, ve: "Dos cajas y 3 fichas: 2x + 3."),
                Frase("Con paréntesis, *el 3 va dos veces*.", juntar(Trazo.caja(x: 34, y: 230, lado: 62, "𝒙"), Trazo.caja(x: 112, y: 230, lado: 62, "𝒙", en: 0.3), Trazo.bolitas(3, x: 212, y: 246, r: 12, paso: 32, .amarillo, en: 0.7), Trazo.bolitas(3, x: 212, y: 280, r: 12, paso: 32, .amarillo, en: 1.1), [.texto("2(𝒙 + 3)", 171, 350, 44, .amarillo, en: 1.6)]), ve: "Dos cajas y 6 fichas: 2(x + 3)."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["El doble de", "la suma de un número y 3"], [("2", 0), ("(𝒙 + 3)", 1)], otras: ["𝒙 + 3", "(𝒙 − 3)", "3"], prueba: "2(5 + 3) = 16")),
                      guia: "«La suma de» va junta.", casi: "Casi. ¿Qué parte tiene que ir junta?", bien: "Se escribe 2(𝒙 + 3). Con el 5 da 16."),
            Ejercicio(instruccion: "¿Cuál es el triple de un número, más 4?", tipo: .elegir(["3(𝒙 + 4)", "3𝒙 + 4", "4𝒙 + 3"], correcta: 1),
                      guia: "¿Dice «la suma de»? Fíjate bien.", casi: "Casi. Aquí el 4 se suma al final.", bien: "Primero el triple, y al final más 4."),
            Ejercicio(instruccion: "Si 𝒙 = 2, ¿cuánto es?", tipo: .escribir([Cuenta("2𝒙 + 3 =", 7), Cuenta("2(𝒙 + 3) =", 10), Cuenta("5(𝒙 + 1) =", 15)]),
                      guia: "Primero el paréntesis, si hay.", casi: "Casi. Pon un 2 en la 𝒙 y empieza por el paréntesis.", bien: "7, 10 y 15."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["La mitad de", "la suma de un número y 8"], [("(𝒙 + 8)", 1), ("÷ 2", 0)], otras: ["𝒙 + 8", "− 2", "2"], prueba: "(4 + 8) ÷ 2 = 6")),
                      guia: "Primero escribe lo que se va a partir.", casi: "Casi. Primero va la suma, con paréntesis.", bien: "Se escribe (𝒙 + 8) ÷ 2. Con el 4 da 6."),
            Ejercicio(instruccion: "3 bolsas: cada una con 𝒙 dulces y 2 paletas", tipo: .elegir(["3𝒙 + 2", "3(𝒙 + 2)", "𝒙 + 6"], correcta: 1),
                      guia: "¿Las paletas están en una sola bolsa o en todas?", casi: "Casi. En cada bolsa van los dulces y las paletas.", bien: "3 veces todo lo de la bolsa: 3(𝒙 + 2)."),
        ],
        apunte: Apunte(
            trazos: [.texto("el doble, más 3", 88, 36, 24), .texto("2𝒙 + 3", 88, 92, 42, .amarillo), .linea("M176 16V128", .rosa), .texto("el doble de la suma", 256, 36, 18), .texto("2(𝒙 + 3)", 256, 92, 40, .rosa)],
            descripcion: "El doble, más 3: 2x + 3. El doble de la suma: 2(x + 3).",
            ideas: [.init(titulo: "«La suma de» lleva paréntesis.", detalle: "Doble de la suma de 𝒙 y 3: 2(𝒙 + 3)"), .init(titulo: "Sin paréntesis, dice otra cosa.", detalle: "Con el 5: 2𝒙 + 3 da 13; 2(𝒙 + 3) da 16")],
            errorComun: "Duplicar solo el número y olvidar lo demás."),
        sigue: "Sigue: quitar el paréntesis sin cambiar nada.")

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
                Frase("Junto *las cajas*: 2 y 1 son 3.", [Trazo.texto("2𝒙 + 3 + 𝒙", 171, 100, 62).comoFijo, .subraya(48, 104, y: 118, en: 0.6), .subraya(268, 298, y: 118, en: 0.8), .texto("3𝒙", 110, 250, 84, .amarillo, en: 1.3)], ve: "En 2x + 3 + x, están subrayadas 2x y x. Abajo, 3x."),
                Frase("Y ~las fichas~ van aparte.", [.texto("+ 3", 236, 250, 84, .rosa)], ve: "3x + 3."),
            ]),
            Paso(frases: [
                Frase("¿Para qué? Si 𝒙 = 20, en la larga haces *más cuentas*…", [Trazo.texto("2(20) + 3 + 20", 171, 90, 48), .texto("40 + 3 + 20 = 63", 171, 150, 44, .amarillo, en: 0.6)].fijos, ve: "2 por 20 + 3 + 20. Son 40 + 3 + 20 = 63."),
                Frase("…y en la corta, ~menos~. ¡Y da lo mismo!", [.texto("3(20) + 3", 171, 260, 48), .texto("60 + 3 = 63", 171, 320, 48, .rosa, en: 0.6)], ve: "3 por 20 + 3. Son 60 + 3 = 63."),
            ]),
            Paso(frases: [
                Frase("Los que se pueden juntar *tienen nombre*.", [.texto("2𝒙 y 𝒙", 171, 90, 64), .texto("términos", 171, 180, 50, .amarillo, en: 0.7), .texto("semejantes", 171, 230, 50, .amarillo, en: 0.9)], ve: "2x y x son términos semejantes."),
                Frase("Ojo: una 𝒙 sola es ~una~, aunque el 1 no se escriba.", [.texto("𝒙 = 1𝒙", 171, 350, 72, .rosa)], ve: "x = 1x."),
            ]),
            Paso(frases: [
                Frase("También se pueden *quitar*: de 5 cajas quito 2.", juntar((0..<5).flatMap { Trazo.caja(x: 16 + Double($0) * 65, y: 80, lado: 44, "𝒙", en: Double($0) * 0.15) }, [.linea("M206 130L260 74M206 74L260 130", .rosa, grosor: 6, en: 1.3, dura: 0.4), .linea("M271 130L325 74M271 74L325 130", .rosa, grosor: 6, en: 1.6, dura: 0.4)]).fijos, ve: "Cinco cajas, dos tachadas."),
                Frase("Quedan 3: ~5𝒙 − 2𝒙 = 3𝒙~.", [.texto("5𝒙 - 2𝒙 = 3𝒙", 171, 280, 58, .rosa)], ve: "5x − 2x = 3x."),
            ]),
            Paso(frases: [
                Frase("¿Cómo queda más corta *4𝒙 + 2 + 3𝒙*? Tócala.", juntar(
                    [.texto("4𝒙 + 2 + 3𝒙", 171, 78, 50, .amarillo)],
                    zip(["9𝒙", "7𝒙 + 5", "7𝒙 + 2"], 0...).map { .texto($0, 122, 180 + Double($1) * 84, 52, en: 0.5 + Double($1) * 0.2) }), ve: "4x + 2 + 3x. Abajo, 9x, 7x + 5 y 7x + 2."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(262, 162), (262, 246), (262, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! 4 y 3 cajas son 7, y las 2 fichas van aparte.", casi: "Casi. Junta solo las que llevan 𝒙.")),
            Paso(voz: .estela, frases: [
                Frase("Entonces 3𝒙 + 3 son 6𝒙, ¿no? Porque 3 y 3 son 6.", [.texto("3𝒙 + 3", 171, 160, 84), .texto("6𝒙", 171, 300, 96, .rosa, en: 0.6)], ve: "3x + 3. Abajo, 6x."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Prueba con un 2 en la caja. 3𝒙 + 3 da *9*.", [.texto("3(2) + 3 = 9", 171, 108, 58, .amarillo)], ve: "3 por 2 + 3 = 9."),
                Frase("Y 6𝒙 da ~12~. No es lo mismo: no se pueden juntar.", [.texto("6(2) = 12", 171, 210, 58, .rosa)], ve: "6 por 2 = 12."),
                Frase("Así que 3𝒙 + 3 *ya se queda así*.", [.texto("3𝒙 + 3", 171, 340, 84, .amarillo)], ve: "3x + 3."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "2 cajas, 3 fichas y 1 caja más. ¿Qué es?", tipo: .elegir(["6𝒙", "3𝒙 + 3", "2𝒙 + 4"], correcta: 1),
                      guia: "Cuenta las cajas por un lado y las fichas por otro.", casi: "Casi. Las fichas no se juntan con las cajas.", bien: "3 cajas y 3 fichas: 3𝒙 + 3."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "3𝒙 + 2 + 𝒙 me quedó en 6𝒙.", dibujo: nil, error: "Juntó las fichas con las cajas", otras: ["Se le olvidó una 𝒙", "Restó en vez de sumar"],
                arregla: "Ahora arréglalo: 3𝒙 + 2 + 𝒙", .escribir([Cuenta("Las cajas:", 4, "𝒙"), Cuenta("Las fichas: +", 2)]), guia: "¡Eso fue! Junta solo las que llevan 𝒙.")),
                      guia: "Solo hay un error. ¿De dónde sacó el 6?", casi: "Casi. Hizo 3 + 2 + 1. ¿El 2 es de cajas?", bien: "4𝒙 + 2. Estela ya no los revuelve."),
            Ejercicio(instruccion: "Junta las cajas", tipo: .escribir([Cuenta("2𝒙 + 5𝒙 =", 7, "𝒙"), Cuenta("6𝒙 − 2𝒙 =", 4, "𝒙"), Cuenta("𝒙 + 3𝒙 =", 4, "𝒙")]),
                      guia: "¿Cuántas cajas hay en total?", casi: "Casi. Una 𝒙 sola cuenta como 1.", bien: "7𝒙, 4𝒙 y 4𝒙."),
            Ejercicio(instruccion: "¿Cómo queda más corta 5𝒙 + 1 + 2𝒙?", tipo: .elegir(["8𝒙", "7𝒙 + 3", "7𝒙 + 1"], correcta: 2),
                      guia: "Primero junta las cajas.", casi: "Casi. El 1 es una ficha: va aparte.", bien: "5 y 2 cajas son 7, y 1 ficha."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["Un número,", "más su doble,", "más 4"], [("𝒙", 0), ("+ 2𝒙", 1), ("+ 4", 2)], otras: ["+ 2", "2𝒙", "+ 4𝒙"], prueba: "5 + 2(5) + 4 = 19")),
                      guia: "Su doble es 2 veces el mismo número.", casi: "Casi. Lee otra vez la parte marcada.", bien: "𝒙 + 2𝒙 + 4, o más corta: 3𝒙 + 4."),
        ],
        apunte: Apunte(
            trazos: [.texto("2𝒙 + 3 + 𝒙", 167, 50, 42), .subraya(84, 121, y: 64), .subraya(233, 254, y: 64), .texto("= 3𝒙", 134, 118, 42, .amarillo), .texto("+ 3", 212, 118, 42, .rosa)],
            descripcion: "2x + 3 + x = 3x + 3.",
            ideas: [.init(titulo: "Junta solo los que llevan 𝒙.", detalle: "2𝒙 + 𝒙 = 3𝒙"), .init(titulo: "Los números sueltos van aparte.", detalle: "4𝒙 + 2 + 3𝒙 = 7𝒙 + 2")],
            errorComun: "Juntar cajas con fichas: 3𝒙 + 3 no es 6𝒙."),
        sigue: "Sigue: medir figuras con letras.")

    // MARK: Dibujos

    private static let renglones: [Trazo] = [.texto("el doble de", 116, 116, 44), .texto("un número", 116, 206, 44, en: 0.4), .texto("más 3", 116, 296, 44, en: 0.8)]
}
