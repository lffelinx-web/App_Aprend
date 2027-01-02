import Foundation

// Del español al álgebra: las clases que se agregaron para no dar nada por sabido.
extension Leccion {
    static let variasCajas = Leccion(
        titulo: "Varias cajas iguales",
        saludo: "¿Y si en lugar de una caja tengo muchas?",
        promesa: "Vas a escribir y a calcular varias veces 𝒙.",
        idea: "2𝒙 quiere decir 2 veces 𝒙.",
        pasos: [
            Paso(frases: [
                Frase("Si hay *2 cajas iguales*, son 2 veces 𝒙.", juntar(Trazo.caja(x: 70, y: 80, lado: 84, "𝒙"), Trazo.caja(x: 190, y: 80, lado: 84, "𝒙", en: 0.5)).fijos, ve: "Dos cajas con una x."),
                Frase("Se escribe ~pegado~, sin ×, para no confundirlo con la 𝒙.", [.texto("2𝒙", 171, 310, 110, .rosa)], ve: "2x."),
            ]),
            Paso(frases: [
                Frase("En las listas escribías *n × 4*. También se acorta.", [.texto("n × 4", 90, 170, 64), .flecha(166, 150, 210, 150, .gis, en: 0.5), .texto("4n", 268, 170, 76, .amarillo, en: 0.8)], ve: "n × 4 se escribe 4n."),
                Frase("El número va ~adelante de la letra~.", [.texto("número y letra", 171, 300, 46, .rosa)], ve: "Número y letra."),
            ]),
            Paso(frases: [
                Frase("Abro 3 cajas. En cada una hay *un 5*.", juntar(Trazo.caja(x: 34, y: 80, lado: 74, "5"), Trazo.caja(x: 134, y: 80, lado: 74, "5", en: 0.4), Trazo.caja(x: 234, y: 80, lado: 74, "5", en: 0.8)).fijos, ve: "Tres cajas con un 5."),
                Frase("Cambio la 𝒙 por *el 5*, entre paréntesis.", [.texto("3𝒙", 86, 250, 66), .flecha(140, 228, 186, 228, .gis, en: 0.4), .texto("3(5)", 254, 250, 66, .amarillo, en: 0.7)], ve: "3x se vuelve 3 y, entre paréntesis, 5."),
                Frase("Pegado también multiplica: ~3 por 5 son 15~.", [.texto("3(5) = 15", 171, 356, 72, .rosa)], ve: "3 por 5 = 15."),
            ]),
            Paso(frases: [
                Frase("Ahora 2 cajas *y 3 fichas*: 2𝒙 + 3.", juntar(Trazo.caja(x: 34, y: 60, lado: 70, "𝒙"), Trazo.caja(x: 128, y: 60, lado: 70, "𝒙", en: 0.3), Trazo.bolitas(3, x: 234, y: 96, r: 13, paso: 34, en: 0.8), [.texto("2𝒙 + 3", 171, 210, 64, .amarillo, en: 1.3)]).fijos, ve: "Dos cajas y 3 fichas: 2x + 3."),
                Frase("Si 𝒙 es 4: ~primero el paquete~, 2 por 4. Luego más 3.", [.texto("2(4) + 3", 171, 300, 54, .rosa), .texto("= 8 + 3 = 11", 171, 370, 54, .rosa, en: 0.7)], ve: "2 por 4 + 3 = 8 + 3 = 11."),
            ]),
            Paso(frases: [
                Frase("Si *𝒙 = 4*, ¿cuánto es 2𝒙? Tócalo.", juntar([.texto("𝒙 = 4", 171, 78, 56, .amarillo)], opciones(["8", "24", "6"], tam: 58, x: 110)), ve: "x = 4. Abajo, 8, 24 y 6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 0, marca: "2𝒙",
                              bien: "¡Eso! 2𝒙 es 2 por 4: son 8.", casi: "Casi. 2𝒙 quiere decir 2 veces lo que hay en la caja.")),
            Paso(voz: .estela, frases: [
                Frase("Si 𝒙 es 4, yo digo que 2𝒙 es 24. Nomás los junto, ¿no?", [.texto("2𝒙", 100, 230, 92), .flecha(160, 204, 200, 204, en: 0.5), .texto("24", 266, 230, 92, .rosa, en: 0.8)], ve: "2x, una flecha y 24."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("2𝒙 son *dos cajas*, y en cada una hay un 4.", juntar(Trazo.caja(x: 70, y: 80, lado: 84, "4"), Trazo.caja(x: 190, y: 80, lado: 84, "4", en: 0.5)).fijos, ve: "Dos cajas con un 4."),
                Frase("Para eso va el paréntesis: 2(4) no es 24, ~es 2 por 4~.", [.texto("2(4) = 8", 171, 310, 80, .rosa)], ve: "2 por 4 = 8."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "3 cajas iguales y 4 fichas. ¿Cómo se escribe?", tipo: .elegir(["3𝒙 + 4", "𝒙 + 3 + 4", "4𝒙 + 3"], correcta: 0),
                      guia: "3 cajas iguales son 3 veces 𝒙.", casi: "Casi. El número pegado a la 𝒙 dice cuántas cajas hay.", bien: "3𝒙 son las cajas, y + 4, las fichas."),
            Ejercicio(instruccion: "Guarda un número en las 2 cajas: que dé 9", tipo: .caja(Caja(veces: 2, mas: 1, meta: 9)),
                      guia: "Las dos cajas guardan el mismo número.", casi: "Casi. Prueba con otro número.", bien: "2(4) + 1 = 9. En cada caja va un 4."),
            Ejercicio(instruccion: "¿Cómo se escribe más corto n × 6?", tipo: .elegir(["n + 6", "n6", "6n"], correcta: 2),
                      guia: "El número va adelante de la letra.", casi: "Casi. Es 6 veces n.", bien: "6n: 6 veces n."),
            Ejercicio(instruccion: "Si 𝒙 = 4, 3𝒙 se vuelve 3(4). ¿Cuánto es?", tipo: .elegir(["34", "12", "7"], correcta: 1),
                      guia: "Un número pegado al paréntesis multiplica.", casi: "Casi. Son 3 cajas con un 4 cada una.", bien: "3(4) es 3 por 4: 12."),
            Ejercicio(instruccion: "Si 𝒙 = 10, ¿cuánto es?", tipo: .escribir([Cuenta("3𝒙 =", 30), Cuenta("5𝒙 =", 50), Cuenta("2𝒙 + 1 =", 21)]),
                      guia: "Acuérdate: 3𝒙 es 3 por lo que vale 𝒙.", casi: "Casi. Un número pegado a la 𝒙 multiplica.", bien: "¡Listo! Ya calculas varias veces 𝒙."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.caja(x: 24, y: 34, lado: 52, "𝒙"), Trazo.caja(x: 94, y: 34, lado: 52, "𝒙"), Trazo.bolitas(3, x: 178, y: 62, r: 9, paso: 24, .rosa), [.texto("2𝒙", 238, 124, 38, .amarillo), .texto("+ 3", 292, 124, 38, .rosa), .texto("se escribe", 120, 122, 26)]),
            descripcion: "Dos cajas con x y 3 fichas se escriben 2x + 3.",
            ideas: [.init(titulo: "2𝒙 quiere decir 2 veces 𝒙.", detalle: "Si 𝒙 = 4: 2(4) = 8"), .init(titulo: "El número va adelante, pegado.", detalle: "n × 4 se escribe 4n")],
            errorComun: "Pegar los números: si 𝒙 = 4, 2𝒙 no es 24."),
        sigue: "Sigue: traducir frases completas.")

    static let menosQueYMitad = Leccion(
        titulo: "«Menos que» y «la mitad»",
        saludo: "Hay frases tramposas. Hoy las vas a descubrir.",
        promesa: "Vas a traducir «la mitad», «la tercera parte» y «menos que».",
        idea: "Con «menos que», el número va primero.",
        pasos: [
            Paso(frases: [
                Frase("La mitad de un número es *𝒙 entre 2*.", [.texto("la mitad de", 171, 70, 40), .texto("un número", 171, 112, 40), .texto("𝒙 ÷ 2", 171, 196, 72, .amarillo, en: 0.7)], ve: "La mitad de un número: x ÷ 2."),
                Frase("También se escribe *como fracción*: la raya divide.", juntar([.texto("=", 84, 334, 56, en: 0)], sobre("2", x: 190, y: 316, en: 0.3)), ve: "= x sobre 2."),
            ]),
            Paso(frases: [
                Frase("La *tercera* parte es entre 3…", [.texto("tercera parte", 110, 120, 34), .texto("𝒙 ÷ 3", 270, 124, 48, .amarillo, en: 0.5)], ve: "Tercera parte: x ÷ 3."),
                Frase("…y la ~cuarta~ parte, entre 4.", [.texto("cuarta parte", 110, 230, 34), .texto("𝒙 ÷ 4", 270, 234, 48, .rosa, en: 0.5)], ve: "Cuarta parte: x ÷ 4."),
            ]),
            Paso(frases: [
                Frase("Yo tengo *8 dulces*, y tú tienes ~5 menos que yo~.", juntar(Trazo.bolitas(8, x: 38, y: 100, r: 15, paso: 38), [.texto("5 menos", 171, 210, 56, .rosa, en: 1.5)]).fijos, ve: "8 dulces. 5 menos."),
                Frase("A *mis 8* les quitas 5: tienes 3.", juntar((3..<8).map { Trazo.linea("M\(24 + $0 * 38) 116L\(52 + $0 * 38) 84", .rosa, grosor: 5, en: Double($0 - 3) * 0.2, dura: 0.2) }, [.texto("8 - 5 = 3", 171, 330, 72, .amarillo, en: 1.2)]), ve: "5 dulces tachados. 8 − 5 = 3."),
            ]),
            Paso(frases: [
                Frase("Si no sabes cuántos tengo, *son 𝒙*.", [.texto("5 menos que 𝒙", 171, 130, 52, .amarillo)], ve: "5 menos que x."),
                Frase("A la 𝒙 ~le quitas 5~.", [.texto("𝒙 - 5", 171, 280, 96, .rosa)], ve: "x − 5."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *3 menos que el doble* de un número? Tócalo.", juntar([.texto("3 menos que el doble", 171, 78, 36, .amarillo)], opciones(["2𝒙 - 3", "3 - 2𝒙", "2𝒙 + 3"], tam: 54, x: 120)), ve: "3 menos que el doble. Abajo, 2x − 3, 3 − 2x y 2x + 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(262, 162), (262, 246), (262, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! Al doble, que es 2𝒙, le quitas 3.", casi: "Casi. ¿A quién se le quitan los 3?")),
            Paso(voz: .estela, frases: [
                Frase("«5 menos que un número» empieza con 5. ¿No es 5 menos 𝒙?", [.texto("5 - 𝒙", 171, 230, 96, .rosa)], ve: "5 − x."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Eso sería «5 menos un número», ~sin el «que»~.", [.texto("5 menos un número", 171, 80, 38), .texto("5 - 𝒙", 171, 150, 64, .rosa, en: 0.5)], ve: "5 menos un número: 5 − x."),
                Frase("Con *«menos que»*, el número va primero.", [.texto("5 menos que un número", 171, 260, 32), .texto("𝒙 - 5", 171, 340, 76, .amarillo, en: 0.5)], ve: "5 menos que un número: x − 5."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["La mitad de", "un número,", "menos 1"], [("𝒙", 1), ("÷ 2", 0), ("− 1", 2)], otras: ["2", "+ 1", "− 2"], prueba: "8 ÷ 2 − 1 = 3")),
                      guia: "Para sacar la mitad, primero necesitas el número.", casi: "Casi. La mitad es dividir entre 2.", bien: "Se escribe 𝒙 ÷ 2 − 1. Con el 8 da 3."),
            Ejercicio(instruccion: "¿Cuál es la tercera parte de un número?", tipo: .elegir(["3𝒙", "𝒙 − 3", "𝒙 ÷ 3"], correcta: 2),
                      guia: "Partir en tres partes iguales.", casi: "Casi. 3𝒙 es el triple, no la tercera parte.", bien: "𝒙 ÷ 3: se reparte entre 3."),
            Ejercicio(instruccion: "Luis tiene 𝒙 años. ¿Y Ana, con 4 menos?", tipo: .elegir(["4 − 𝒙", "𝒙 − 4", "𝒙 + 4"], correcta: 1),
                      guia: "Si Luis tuviera 10, ¿cuántos tendría Ana?", casi: "Casi. A los años de Luis les quitas 4.", bien: "𝒙 − 4: si Luis tiene 10, Ana tiene 6."),
            Ejercicio(instruccion: "Traduce la frase a símbolos", tipo: .traducir(Traduccion(["7 menos que", "el triple de", "un número"], [("3", 1), ("𝒙", 2), ("− 7", 0)], otras: ["7", "+ 3", "÷ 3"], prueba: "3(4) − 7 = 5")),
                      guia: "¿A quién se le quitan los 7? Eso va primero.", casi: "Casi. Los 7 se quitan al final.", bien: "Se escribe 3𝒙 − 7. Con el 4 da 5."),
            Ejercicio(instruccion: "Un número vale 12. ¿Cuánto es…", tipo: .escribir([Cuenta("su mitad?", 6), Cuenta("su tercera parte?", 4), Cuenta("5 menos que él?", 7)]),
                      guia: "Traduce primero y luego haz la cuenta.", casi: "Casi. Mitad: entre 2. Tercera parte: entre 3.", bien: "¡Listo! Ya no te engañan las frases."),
        ],
        apunte: Apunte(
            trazos: [.texto("la mitad", 84, 40, 28), .texto("𝒙 ÷ 2", 84, 100, 44, .amarillo), .linea("M166 16V128", .rosa), .texto("5 menos que 𝒙", 250, 40, 24), .texto("𝒙 - 5", 250, 100, 44, .amarillo)],
            descripcion: "La mitad es x ÷ 2. 5 menos que x es x − 5.",
            ideas: [.init(titulo: "La mitad es entre 2.", detalle: "𝒙 ÷ 2 también se escribe con raya"), .init(titulo: "«Menos que»: el número va primero.", detalle: "5 menos que un número: 𝒙 − 5")],
            errorComun: "Escribir 5 − 𝒙 cuando dice «5 menos que»."),
        sigue: "Sigue: ahora al revés, de símbolos a palabras.")

    static let deSimbolosAPalabras = Leccion(
        titulo: "De símbolos a palabras",
        saludo: "Hoy el juego va al revés: tú le pones las palabras.",
        promesa: "Vas a leer una expresión y a contar qué dice.",
        idea: "Empieza por la 𝒙 y ve agregando.",
        pasos: [
            Paso(frases: [
                Frase("Aquí están *los símbolos*. ¿Qué dicen?", [Trazo.texto("2𝒙 + 3", 171, 190, 104, .amarillo)].fijos, ve: "2x + 3."),
            ]),
            Paso(frases: [
                Frase("Empieza por la 𝒙: es *un número*.", [.texto("𝒙", 60, 110, 64, .amarillo), .texto("un número", 214, 106, 40, en: 0.5)], ve: "x: un número."),
                Frase("El 2 pegado quiere decir ~el doble~.", [.texto("2𝒙", 60, 220, 64, .rosa), .texto("el doble de", 214, 196, 36, en: 0.5), .texto("un número", 214, 236, 36, en: 0.7)], ve: "2x: el doble de un número."),
                Frase("Y al final, *más 3*.", [.texto("+ 3", 60, 336, 58, .amarillo), .texto("más 3", 214, 334, 40, en: 0.5)], ve: "+ 3: más 3."),
            ]),
            Paso(frases: [
                Frase("Queda: ~el doble de un número, más 3~.", [Trazo.texto("2𝒙 + 3", 171, 110, 76).comoFijo, .texto("el doble de", 171, 220, 46, .rosa, en: 0.5), .texto("un número,", 171, 276, 46, .rosa, en: 0.8), .texto("más 3", 171, 332, 46, .rosa, en: 1.1)], ve: "2x + 3: el doble de un número, más 3."),
            ]),
            Paso(frases: [
                Frase("También puedes contar *una historia*.", [Trazo.texto("2𝒙 + 3", 171, 100, 76).comoFijo, .linea("M40 170h104v60h-104zM118 170v60", .amarillo, en: 0.5), .texto("𝒙", 78, 214, 40, .amarillo, en: 0.8), .linea("M190 170h104v60h-104zM268 170v60", .amarillo, en: 1), .texto("𝒙", 228, 214, 40, .amarillo, en: 1.3)], ve: "Dos boletos con una x."),
                Frase("2 boletos de 𝒙 pesos, y ~3 pesos más~ de dulces.", Trazo.bolitas(3, x: 121, y: 320, r: 17, paso: 50, .rosa), ve: "Tres monedas."),
            ]),
            Paso(frases: [
                Frase("¿Qué dice *𝒙 − 6*? Tócalo.", juntar([.texto("𝒙 - 6", 171, 78, 60, .amarillo)], opciones(["6 menos 𝒙", "6 más que 𝒙", "6 menos que 𝒙"], tam: 34, x: 134)), ve: "x − 6. Abajo, 6 menos x, 6 más que x y 6 menos que x."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(296, 164), (296, 248), (296, 332)], correcto: 2, marca: "sí",
                              bien: "¡Eso! A la 𝒙 se le quitan 6: 6 menos que 𝒙.", casi: "Casi. ¿A quién se le quitan los 6?")),
            Paso(voz: .estela, frases: [
                Frase("Yo dije «un número por 2, más 3». ¿También está bien?", [.texto("un número por 2,", 171, 180, 40), .texto("más 3", 171, 236, 40), .texto("2𝒙 + 3", 171, 350, 64, .amarillo, en: 0.7)], ve: "Un número por 2, más 3. 2x + 3."),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Sí! *Por 2* y ~el doble~ son lo mismo.", [.texto("por 2", 74, 140, 48, .amarillo), .texto("=", 156, 138, 46, en: 0.4), .texto("el doble", 256, 140, 42, .rosa, en: 0.6)], ve: "Por 2 es igual a el doble."),
                Frase("Hay varias formas de decirlo, si *no falta ningún símbolo*.", [.texto("2", 90, 290, 80), .texto("𝒙", 160, 290, 80), .texto("+ 3", 262, 290, 80), .palomita(171, 350, .amarillo, en: 0.6)], ve: "2x + 3, con una palomita."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué frase dice 𝒙 + 6?", tipo: .elegir(["6 veces un número", "Un número más 6", "El doble de 6"], correcta: 1),
                      guia: "Lee cada parte: 𝒙, y luego + 6.", casi: "Casi. El signo + quiere decir más.", bien: "𝒙 es un número, y + 6 es «más 6»."),
            Ejercicio(instruccion: "¿Qué frase dice 3𝒙 − 2?", tipo: .elegir(["El triple de un número, menos 2", "Un número más 3, menos 2", "2 menos el triple de un número"], correcta: 0),
                      guia: "Empieza por 3𝒙. ¿Cómo se llama 3 veces?", casi: "Casi. 3𝒙 es el triple, y luego se quitan 2.", bien: "3𝒙 es el triple; − 2, menos 2."),
            Ejercicio(instruccion: "¿Cuál es «la mitad de un número, más 5»?", tipo: .elegir(["2𝒙 + 5", "5 ÷ 2 + 𝒙", "𝒙 ÷ 2 + 5"], correcta: 2),
                      guia: "Primero la mitad de la 𝒙.", casi: "Casi. ¿Qué se parte a la mitad?", bien: "𝒙 ÷ 2, y luego más 5."),
            Ejercicio(instruccion: "¿Qué historia cuenta 2𝒙 + 10?", tipo: .elegir(["10 jugos de 𝒙 pesos, y $2 más", "2 jugos de 𝒙 pesos, y $10 más", "2 jugos de $10, y 𝒙 pesos más"], correcta: 1),
                      guia: "El 2 está pegado a la 𝒙.", casi: "Casi. 2𝒙 son 2 cosas que cuestan 𝒙.", bien: "2 jugos son 2𝒙, y + 10 aparte."),
            Ejercicio(instruccion: "Si 𝒙 = 6, ¿cuánto es?", tipo: .escribir([Cuenta("El doble, más 1:", 13), Cuenta("La mitad, más 4:", 7), Cuenta("3𝒙 − 8 =", 10)]),
                      guia: "Traduce, cambia la 𝒙 por 6 y haz la cuenta.", casi: "Casi. Primero el doble o la mitad, luego lo demás.", bien: "¡Listo! Ya hablas los dos idiomas."),
        ],
        apunte: Apunte(
            trazos: [.texto("2𝒙", 116, 60, 46, .rosa), .texto("+ 3", 236, 60, 46, .amarillo), .texto("el doble de un número,", 128, 114, 22, .rosa), .texto("más 3", 284, 114, 22, .amarillo)],
            descripcion: "2x + 3: el doble de un número, más 3.",
            ideas: [.init(titulo: "Empieza por la 𝒙 y ve agregando.", detalle: "𝒙, el doble de 𝒙, más 3"), .init(titulo: "Hay varias formas de decirlo.", detalle: "«Por 2» es lo mismo que «el doble»")],
            errorComun: "Leer 𝒙 − 6 como «6 menos 𝒙»."),
        sigue: "Sigue: dos frases que se parecen mucho.")

    static let abrirElParentesis = Leccion(
        titulo: "Abrir el paréntesis",
        saludo: "¿Te acuerdas de repartir el ×? Hoy lo haces con letras.",
        promesa: "Vas a quitar un paréntesis sin cambiar lo que vale.",
        idea: "El de afuera multiplica a todos los de adentro.",
        pasos: [
            Paso(frases: [
                Frase("2(𝒙 + 3) son *2 grupos iguales*.", juntar(Trazo.grupoDeCaja(y: 40, .amarillo), Trazo.grupoDeCaja(y: 176, .amarillo)).fijos, ve: "Dos grupos: cada uno con una caja y 3 fichas."),
                Frase("¿Cuántas cajas y ~cuántas fichas~ hay en total?", [.texto("¿?", 171, 382, 72, .rosa)], ve: "Un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Hay *2 cajas*…", juntar(Trazo.caja(x: 36, y: 60, lado: 70, "𝒙", .amarillo), Trazo.caja(x: 126, y: 60, lado: 70, "𝒙", .amarillo, en: 0.3), [.texto("2𝒙", 120, 220, 72, .amarillo, en: 0.9)]).fijos, ve: "Dos cajas: 2x."),
                Frase("…y ~3 fichas de cada grupo~: 6.", juntar(Trazo.bolitas(3, x: 246, y: 80, r: 12, paso: 32, .rosa), Trazo.bolitas(3, x: 246, y: 116, r: 12, paso: 32, .rosa, en: 0.4), [.texto("+ 6", 246, 220, 72, .rosa, en: 0.9)]), ve: "Seis fichas: + 6."),
            ]),
            Paso(frases: [
                Frase("Entonces *2(𝒙 + 3) es 2𝒙 + 6*.", [Trazo.texto("2(𝒙 + 3)", 171, 150, 72), .texto("= 2𝒙 + 6", 171, 250, 64, .amarillo, en: 0.6)].fijos, ve: "2(x + 3) = 2x + 6."),
                Frase("El 2 ~le toca a cada uno~ de adentro.", [.linea("M78 88Q112 48 154 84M138 78l16 6 0-17", .rosa, grosor: 5), .linea("M78 88Q150 4 238 82M221 76l17 6-1-18", .rosa, grosor: 5, en: 0.6)], ve: "Dos flechas salen del 2: una llega a la x y otra al 3."),
            ]),
            Paso(frases: [
                Frase("Compruébalo con un 5. Con paréntesis: *16*.", [.texto("2(5 + 3)", 171, 90, 54), .texto("= 2(8) = 16", 171, 156, 50, .amarillo, en: 0.6)], ve: "2 por 5 + 3 = 2 por 8 = 16."),
                Frase("Ya abierto: ~también 16~.", [.texto("2(5) + 6", 171, 270, 54), .texto("= 10 + 6 = 16", 171, 336, 50, .rosa, en: 0.6)], ve: "2 por 5 + 6 = 10 + 6 = 16."),
            ]),
            Paso(frases: [
                Frase("¿Para qué abrirlo? Aquí *no puedes juntar* el 6 con el 4…", [Trazo.texto("2(𝒙 + 3) + 4", 171, 100, 58)].fijos, ve: "2(x + 3) + 4."),
                Frase("…pero abierto, ~sí~: 6 más 4 son 10.", [Trazo.texto("2𝒙 + 6 + 4", 171, 200, 56), .texto("2𝒙 + 10", 171, 290, 64, .rosa, en: 0.7)].fijos, ve: "2x + 6 + 4 es 2x + 10."),
                Frase("Queda más corta, y así *resuelves ecuaciones*.", [.texto("más corta", 171, 370, 40, .amarillo)], ve: "Más corta."),
            ]),
            Paso(frases: [
                Frase("Con una resta es igual: el 3 les toca *a los dos*.", [Trazo.texto("3(𝒙 - 2)", 171, 130, 80).comoFijo], ve: "3(x − 2)."),
                Frase("Queda ~3𝒙 menos 6~.", [.texto("= 3𝒙 - 6", 171, 270, 76, .rosa)], ve: "= 3x − 6."),
            ]),
            Paso(frases: [
                Frase("¿Cuál vale lo mismo que *4(𝒙 + 2)*? Tócala.", juntar([.texto("4(𝒙 + 2)", 171, 78, 56, .amarillo)], opciones(["4𝒙 + 8", "4𝒙 + 2", "𝒙 + 8"], tam: 54, x: 120)), ve: "4(x + 2). Abajo, 4x + 8, 4x + 2 y x + 8."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(262, 162), (262, 246), (262, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 4 por 𝒙, y 4 por 2.", casi: "Casi. El 4 les toca a los dos de adentro.")),
            Paso(voz: .estela, frases: [
                Frase("Yo puse 2(𝒙 + 3) = 2𝒙 + 3. ¿Qué me faltó?", [.texto("2(𝒙 + 3)", 171, 170, 68), .texto("= 2𝒙 + 3", 171, 280, 64, .rosa, en: 0.6)], ve: "2(x + 3) = 2x + 3."),
            ], cara: .piensa, pose: .barbilla, boton: "Explícame"),
            Paso(frases: [
                Frase("Te faltaron ~las 3 fichas del otro grupo~.", juntar(Trazo.caja(x: 40, y: 70, lado: 66, "𝒙"), Trazo.caja(x: 124, y: 70, lado: 66, "𝒙", en: 0.2), Trazo.bolitas(3, x: 224, y: 88, r: 12, paso: 32, en: 0.4), (0..<3).map { .linea(Trazo.circulo(224 + Double($0) * 32, 124, 11), .rosa, en: 1 + Double($0) * 0.2, dura: 0.3) }), ve: "Dos cajas, 3 fichas y 3 huecos."),
                Frase("Son 3 y 3: *más 6*.", [.texto("2𝒙 + 6", 171, 280, 84, .amarillo)], ve: "2x + 6."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánto falta sumar?", tipo: .escribir([Cuenta("2(𝒙 + 5) = 2𝒙 +", 10), Cuenta("3(𝒙 + 4) = 3𝒙 +", 12), Cuenta("5(𝒙 + 1) = 5𝒙 +", 5)]),
                      guia: "El de afuera también multiplica al número.", casi: "Casi. Multiplica el de afuera por el número de adentro.", bien: "10, 12 y 5."),
            Ejercicio(instruccion: "¿Cuál vale lo mismo que 6(𝒙 + 2)?", tipo: .elegir(["6𝒙 + 2", "𝒙 + 12", "6𝒙 + 12"], correcta: 2),
                      guia: "Son 6 grupos, y cada uno tiene 𝒙 y 2 fichas.", casi: "Casi. Las fichas también van 6 veces.", bien: "6 veces 𝒙 y 6 veces 2."),
            Ejercicio(instruccion: "Ahora con resta. ¿Cuánto se quita?", tipo: .escribir([Cuenta("4(𝒙 − 2) = 4𝒙 −", 8), Cuenta("2(𝒙 − 7) = 2𝒙 −", 14), Cuenta("3(𝒙 − 1) = 3𝒙 −", 3)]),
                      guia: "Es igual: el de afuera les toca a los dos.", casi: "Casi. Multiplica, y deja el signo menos.", bien: "8, 14 y 3."),
            Ejercicio(instruccion: "¿De cuál sale 3𝒙 + 6?", tipo: .elegir(["3(𝒙 + 2)", "3(𝒙 + 6)", "6(𝒙 + 3)"], correcta: 0),
                      guia: "Abre cada paréntesis y compara.", casi: "Casi. ¿3 por cuánto da 6?", bien: "3 por 𝒙 y 3 por 2."),
            Ejercicio(instruccion: "Si 𝒙 = 4, ¿cuáles dan lo mismo?", tipo: .escribir([Cuenta("2(𝒙 + 3) =", 14), Cuenta("2𝒙 + 6 =", 14), Cuenta("2𝒙 + 3 =", 11)]),
                      guia: "Cambia la 𝒙 por 4 en cada una.", casi: "Casi. Si hay paréntesis, resuélvelo primero.", bien: "¡Listo! Las dos primeras valen igual."),
        ],
        apunte: Apunte(
            trazos: [.texto("2(𝒙 + 3)", 100, 84, 40), .linea("M50 48Q72 24 92 46M78 40l14 6 1-15", .rosa), .linea("M50 48Q92 -4 140 44M126 38l14 6 0-15", .rosa), .texto("= 2𝒙 + 6", 248, 84, 38, .amarillo)],
            descripcion: "2(x + 3) = 2x + 6. El 2 multiplica a los dos.",
            ideas: [.init(titulo: "El de afuera multiplica a todos.", detalle: "2(𝒙 + 3) = 2𝒙 + 6"), .init(titulo: "Con resta es igual.", detalle: "3(𝒙 − 2) = 3𝒙 − 6")],
            errorComun: "Multiplicar solo la 𝒙: 2(𝒙 + 3) no es 2𝒙 + 3."),
        sigue: "Sigue: hacer más cortas las expresiones.")

    static let perimetroConLetras = Leccion(
        titulo: "El perímetro con letras",
        saludo: "Hoy vamos a medir figuras aunque falte un lado.",
        promesa: "Vas a escribir el perímetro de una figura con 𝒙.",
        idea: "El perímetro es la suma de todos los lados.",
        pasos: [
            Paso(frases: [
                Frase("El *perímetro* es todo el contorno: sumas los lados.", Trazo.rectangulo(x: 86, y: 80, ancho: 170, alto: 96, ["5", "3", "5", "3"]).fijos, ve: "Un rectángulo con lados de 5, 3, 5 y 3."),
                Frase("5, 3, 5 y 3 son ~16~.", [.texto("5 + 3 + 5 + 3 = 16", 171, 310, 38, .rosa)], ve: "5 + 3 + 5 + 3 = 16."),
            ]),
            Paso(frases: [
                Frase("¿Y si no sabes cuánto mide un lado? *Se llama 𝒙*.", Trazo.rectangulo(x: 116, y: 70, ancho: 110, alto: 110, ["𝒙", "𝒙", "𝒙", "𝒙"], .amarillo).fijos, ve: "Un cuadrado. Cada lado mide x."),
                Frase("Un cuadrado son 4 lados iguales: ~4𝒙~.", [.texto("𝒙 + 𝒙 + 𝒙 + 𝒙", 171, 290, 48), .texto("= 4𝒙", 171, 370, 72, .rosa, en: 0.6)], ve: "x + x + x + x = 4x."),
            ]),
            Paso(frases: [
                Frase("En un rectángulo, los lados *de enfrente* miden igual.", Trazo.rectangulo(x: 86, y: 70, ancho: 170, alto: 90, ["𝒙", "3", "𝒙", "3"], .amarillo, .rosa).fijos, ve: "Un rectángulo con lados x, 3, x y 3."),
                Frase("Las 𝒙 van juntas, y ~los números, aparte~.", [.texto("𝒙 + 3 + 𝒙 + 3", 171, 270, 48), .texto("= 2𝒙 + 6", 171, 356, 66, .amarillo, en: 0.7)], ve: "x + 3 + x + 3 = 2x + 6."),
            ]),
            Paso(frases: [
                Frase("Si luego mides y *𝒙 = 5*, ya puedes calcularlo.", [.texto("𝒙 = 5", 171, 110, 66, .amarillo)], ve: "x = 5."),
                Frase("2 por 5 son 10, más 6: ~16~.", [.texto("2(5) + 6", 171, 220, 60), .texto("= 16", 171, 320, 84, .rosa, en: 0.6)], ve: "2 por 5 + 6 = 16."),
            ]),
            Paso(frases: [
                Frase("Este triángulo mide *𝒙, 𝒙 y 4*. ¿Su perímetro? Tócalo.", juntar(triangulo, opciones(["𝒙 + 4", "2𝒙 + 4", "6𝒙"], tam: 50, x: 120, y: 206, paso: 78)), ve: "Un triángulo con lados x, x y 4. Abajo, x + 4, 2x + 4 y 6x."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(262, 190), (262, 268), (262, 346)], correcto: 1, marca: "sí",
                              bien: "¡Eso! Dos lados de 𝒙 y uno de 4.", casi: "Casi. ¿Cuántos lados miden 𝒙?")),
            Paso(voz: .estela, frases: [
                Frase("Yo sumé un largo y un ancho, y lo dupliqué: 2(𝒙 + 3).", juntar(Trazo.rectangulo(x: 96, y: 60, ancho: 150, alto: 80, ["𝒙", "3", "", ""], .amarillo, .rosa), [.texto("2(𝒙 + 3)", 171, 290, 76, .amarillo, en: 1.2)]), ve: "Un rectángulo con un largo x y un ancho 3. 2(x + 3)."),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Sí! Abre el paréntesis: *2𝒙 + 6*. ¡Es el mismo!", [.texto("2(𝒙 + 3) = 2𝒙 + 6", 171, 150, 42, .amarillo)], ve: "2(x + 3) = 2x + 6."),
                Frase("Dos caminos, ~un solo perímetro~.", [.palomita(171, 260)], ve: "Una palomita."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Un cuadrado de lado 𝒙. ¿Su perímetro?", tipo: .elegir(["𝒙 + 4", "2𝒙", "4𝒙"], correcta: 2),
                      guia: "¿Cuántos lados iguales tiene?", casi: "Casi. Son 4 lados, y cada uno mide 𝒙.", bien: "𝒙 + 𝒙 + 𝒙 + 𝒙 = 4𝒙."),
            Ejercicio(instruccion: "Escribe el perímetro de cada rectángulo", tipo: .escribir([Cuenta("Lados 𝒙 y 5: 2𝒙 +", 10), Cuenta("Lados 𝒙 y 8: 2𝒙 +", 16), Cuenta("Lados 𝒙 y 1: 2𝒙 +", 2)]),
                      guia: "Cada lado está dos veces.", casi: "Casi. El lado que sí conoces también va dos veces.", bien: "5 + 5, 8 + 8 y 1 + 1."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Un rectángulo mide 𝒙 y 4. Su perímetro es 𝒙 + 4.", dibujo: nil, error: "Solo sumó dos lados", otras: ["Se le olvidó el 4", "Multiplicó los lados"],
                arregla: "Arréglalo: si 𝒙 = 6", .escribir([Cuenta("2𝒙 + 8 =", 20)]), guia: "¡Eso fue! Son 4 lados: 2𝒙 + 8.")),
                      guia: "Solo hay un error. ¿Cuántos lados tiene?", casi: "Casi. Cuenta los lados que sumó.", bien: "6 + 4 + 6 + 4 = 20."),
            Ejercicio(instruccion: "Triángulo de lados 𝒙 + 1. ¿Su perímetro?", tipo: .elegir(["3𝒙 + 1", "3𝒙 + 3", "𝒙 + 4"], correcta: 1),
                      guia: "Son 3 veces 𝒙 + 1.", casi: "Casi. El 1 también va 3 veces.", bien: "3(𝒙 + 1) = 3𝒙 + 3."),
            Ejercicio(instruccion: "Si 𝒙 = 7, ¿cuánto mide el perímetro?", tipo: .escribir([Cuenta("4𝒙 =", 28), Cuenta("2𝒙 + 6 =", 20), Cuenta("3𝒙 + 3 =", 24)]),
                      guia: "Cambia la 𝒙 por 7 y haz la cuenta.", casi: "Casi. Primero multiplica, luego suma.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.rectangulo(x: 38, y: 36, ancho: 90, alto: 54, ["𝒙", "3", "𝒙", "3"], .amarillo, .rosa, tam: 26), [.texto("𝒙 + 3 + 𝒙 + 3", 240, 60, 26), .texto("= 2𝒙 + 6", 240, 108, 36, .amarillo)]),
            descripcion: "Un rectángulo de lados x y 3: x + 3 + x + 3 = 2x + 6.",
            ideas: [.init(titulo: "Suma todos los lados.", detalle: "Rectángulo de 𝒙 y 3: 2𝒙 + 6"), .init(titulo: "Lados iguales se juntan.", detalle: "Cuadrado de lado 𝒙: 4𝒙")],
            errorComun: "Sumar solo los lados que tienen letrero."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    private static func opciones(_ textos: [String], tam: Double, x: Double, y: Double = 180, paso: Double = 84) -> [Trazo] {
        var r: [Trazo] = []
        for (i, t) in textos.enumerated() { r.append(.texto(t, x, y + Double(i) * paso, tam, en: 0.5 + Double(i) * 0.2)) }
        return r
    }

    /// La 𝒙 sobre un número, con su raya.
    private static func sobre(_ abajo: String, x: Double, y: Double, en inicio: Double) -> [Trazo] {
        [.texto("𝒙", x, y - 8, 56, .amarillo, en: inicio), .linea("M\(x - 34) \(y + 10)h68", .amarillo, grosor: 5, en: inicio + 0.3, dura: 0.3), .texto(abajo, x, y + 62, 56, .amarillo, en: inicio + 0.5)]
    }

    private static let triangulo: [Trazo] = [
        .linea("M171 20L94 118H248z", grosor: 5), .texto("𝒙", 108, 68, 36, .amarillo, en: 0.5), .texto("𝒙", 234, 68, 36, .amarillo, en: 0.7), .texto("4", 171, 152, 32, .rosa, en: 0.9),
    ]
}

extension Trazo {
    /// Una caja y 3 fichas que van juntas.
    static func grupoDeCaja(y: Double, _ tinta: Tinta) -> [Trazo] {
        juntar(caja(x: 74, y: y + 22, lado: 70, "𝒙", tinta), bolitas(3, x: 180, y: y + 58, r: 13, paso: 36, tinta, en: 0.6),
               [linea("M50 \(y)H292Q304 \(y) 304 \(y + 12)V\(y + 104)Q304 \(y + 116) 292 \(y + 116)H50Q38 \(y + 116) 38 \(y + 104)V\(y + 12)Q38 \(y) 50 \(y)", en: 1.2)])
    }

    /// Un rectángulo con el letrero de cada lado: arriba, derecha, abajo e izquierda. Un letrero vacío no se escribe.
    static func rectangulo(x: Double, y: Double, ancho: Double, alto: Double, _ lados: [String], _ largo: Tinta = .amarillo, _ corto: Tinta? = nil, tam: Double = 42, en inicio: Double = 0) -> [Trazo] {
        let lugares = [(x + ancho / 2, y - tam * 0.3), (x + ancho + tam * 0.6, y + alto / 2 + tam * 0.3), (x + ancho / 2, y + alto + tam), (x - tam * 0.6, y + alto / 2 + tam * 0.3)]
        var r = [linea("M\(x) \(y)h\(ancho)v\(alto)h-\(ancho)z", grosor: 5, en: inicio, dura: 0.6)]
        for (i, lado) in lados.enumerated() where !lado.isEmpty {
            r.append(texto(lado, lugares[i].0, lugares[i].1, tam, i.isMultiple(of: 2) ? largo : corto ?? largo, en: inicio + 0.6 + Double(i) * 0.2))
        }
        return r
    }
}
