import Foundation

// Ecuaciones lineales, clases 1 a 4.
extension Leccion {
    static let laBalanza = Leccion(
        titulo: "La balanza",
        saludo: "Esta balanza esconde un número. ¿Lo encontramos?",
        promesa: "Vas a descubrir cuánto vale 𝒙 sin adivinar.",
        idea: "Lo que hagas de un lado, hazlo también del otro.",
        pasos: [
            Paso(frases: [
                Frase("De un lado hay *una caja* y 3 fichas.", juntar(Trazo.balanza(y: 220), Trazo.caja(x: 40, y: 154, lado: 62, "𝒙", en: 0.6), Trazo.monton(3, x: 118, y: 217, columnas: 2, .amarillo, en: 1.2)).fijos, ve: "Una balanza. A la izquierda, una caja con una x y 3 fichas."),
                Frase("Del otro, ~8 fichas~. Pesan lo mismo.", Trazo.monton(8, x: 212, y: 217), ve: "A la derecha, 8 fichas. La balanza está derecha."),
            ]),
            Paso(frases: [
                Frase("Con números se escribe *así*.", [Trazo.texto("𝒙 + 3 = 8", 171, 150, 84, .amarillo)].fijos, ve: "x + 3 = 8."),
                Frase("Se llama ~ecuación~: dos lados que valen lo mismo.", [.texto("ecuación", 171, 300, 72, .rosa)], ve: "Ecuación."),
            ]),
            Paso(frases: [
                Frase("¿Y si quito las 3 fichas *solo de un lado*?", juntar(Trazo.balanza(y: 200, cae: 26), Trazo.caja(x: 46, y: 117, lado: 62, "𝒙", en: 0.6), Trazo.monton(8, x: 212, y: 205, en: 0.6)), ve: "La balanza se va de lado: la caja quedó más arriba que las 8 fichas."),
                Frase("Se va de lado. ~Ya no es verdad~.", [.texto("𝒙 = 8", 171, 360, 72), .tacha(80, 262, y: 338, en: 0.5)], ve: "x = 8, tachado."),
            ]),
            Paso(frases: [
                Frase("Quito 3 *de los dos lados*. ¡Sigue en equilibrio!", juntar(Trazo.balanza(y: 200), Trazo.caja(x: 56, y: 134, lado: 62, "𝒙", en: 0.6), Trazo.monton(5, x: 226, y: 197, columnas: 3, .amarillo, en: 0.6)), ve: "La balanza derecha: de un lado la caja y del otro 5 fichas."),
                Frase("La caja quedó sola: guarda ~un 5~.", [.texto("𝒙 = 5", 171, 350, 84, .rosa)], ve: "x = 5."),
            ]),
            Paso(frases: [
                Frase("En *𝒙 + 2 = 9*, ¿cuánto vale 𝒙? Tócalo.", juntar(
                    [.texto("𝒙 + 2 = 9", 171, 78, 56, .amarillo)],
                    zip([11, 7, 2], 0...).map { .texto("\($0)", 110, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "x + 2 = 9. Abajo, 11, 7 y 2."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 1, marca: "𝒙",
                              bien: "¡Eso! Quito 2 de cada lado: 9 menos 2 son 7.", casi: "Casi. Quita 2 de los dos lados.")),
            Paso(voz: .vale, frases: [
                Frase("¿Y cómo sé que está bien, si no puedo abrir la caja?", juntar(Trazo.caja(x: 116, y: 90, lado: 110, "𝒙"), [.texto("¿5?", 171, 320, 90, .rosa, en: 0.7)]), ve: "La caja cerrada. Abajo, 5 entre signos de pregunta."),
            ], cara: .sorpresa, pose: .baja, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Pon *el 5* donde estaba la 𝒙.", [.texto("𝒙 + 3 = 8", 171, 110, 60), .texto("5", 85, 210, 72, .amarillo, en: 0.6), .texto("+ 3 = 8", 200, 210, 60, en: 0.9)], ve: "x + 3 = 8. Abajo, 5 + 3 = 8."),
                Frase("5 más 3 son 8. ~¡Está bien!~", [.palomita(171, 310)], ve: "Una palomita."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Deja sola la 𝒙", tipo: .balanza(Balanza(cajas: 1, fichas: 3, igualA: 8)),
                      guia: "Quita fichas sin que se vaya de lado.", casi: "Casi. Si quitas de un lado, quita también del otro.", bien: "𝒙 = 5. Quitaste 3 de cada lado."),
            Ejercicio(instruccion: "Otra vez: deja sola la 𝒙", tipo: .balanza(Balanza(cajas: 1, fichas: 4, igualA: 10)),
                      guia: "¿Cuántas fichas acompañan a la caja?", casi: "Casi. Quita lo mismo de los dos lados.", bien: "𝒙 = 6, porque 10 menos 4 son 6."),
            Ejercicio(instruccion: "¿Qué haces en 𝒙 + 7 = 12?", tipo: .elegir(["Quitar 7 de los dos lados", "Quitar 7 de un lado", "Sumar 7 a los dos lados"], correcta: 0),
                      guia: "Quieres que la 𝒙 se quede sola.", casi: "Casi. Tiene que irse el 7 sin perder el equilibrio.", bien: "Queda 𝒙 = 5."),
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("𝒙 + 2 = 6, 𝒙 =", 4), Cuenta("𝒙 + 5 = 14, 𝒙 =", 9), Cuenta("𝒙 + 8 = 20, 𝒙 =", 12)]),
                      guia: "Quita de los dos lados lo que acompaña a la 𝒙.", casi: "Casi. Comprueba: pon tu número en la 𝒙.", bien: "4, 9 y 12."),
            Ejercicio(instruccion: "Pon un 6 en la 𝒙. ¿Cuánto da?", tipo: .escribir([Cuenta("𝒙 + 3 =", 9), Cuenta("𝒙 + 10 =", 16), Cuenta("2𝒙 =", 12)]),
                      guia: "Así se comprueba una ecuación.", casi: "Casi. Cambia la 𝒙 por 6 y haz la cuenta.", bien: "¡Listo! Ya sabes resolver y comprobar."),
        ],
        apunte: Apunte(
            trazos: [.texto("𝒙 + 3 = 8", 100, 60, 38), .flecha(190, 48, 226, 48), .texto("𝒙 = 5", 282, 60, 38, .amarillo), .texto("- 3 en los dos lados", 167, 116, 30, .rosa)],
            descripcion: "x + 3 = 8. Quito 3 de los dos lados y queda x = 5.",
            ideas: [.init(titulo: "Haz lo mismo en los dos lados.", detalle: "𝒙 + 3 = 8, quito 3: 𝒙 = 5"), .init(titulo: "Comprueba tu respuesta.", detalle: "5 + 3 = 8. ¡Sí da!")],
            errorComun: "Quitar las fichas de un solo lado."),
        sigue: "Sigue: ¿y si hay más de una caja?")

    static let masDeUnaCaja = Leccion(
        titulo: "Más de una caja",
        saludo: "¿Y si hay 2 cajas iguales? Hace falta un paso más.",
        promesa: "Vas a resolver ecuaciones como 2𝒙 + 3 = 11 en dos pasos.",
        idea: "Primero quita lo suelto y luego reparte.",
        pasos: [
            Paso(frases: [
                Frase("*Dos cajas* y 3 fichas pesan lo mismo que ~11~.", juntar(Trazo.balanza(y: 170), Trazo.caja(x: 28, y: 116, lado: 50, "𝒙", en: 0.6), Trazo.caja(x: 90, y: 116, lado: 50, "𝒙", en: 0.8), Trazo.monton(3, x: 160, y: 167, columnas: 1, r: 7, .gis, en: 1.2), Trazo.monton(11, x: 206, y: 167, en: 1.6)).fijos, ve: "Una balanza derecha: 2 cajas y 3 fichas a la izquierda, 11 fichas a la derecha."),
                Frase("Con números, *así*.", [.texto("2𝒙 + 3 = 11", 171, 320, 72, .amarillo)], ve: "2x + 3 = 11."),
            ]),
            Paso(frases: [
                Frase("Quito *las 3 sueltas* de los dos lados. Quedan 8.", juntar(Trazo.balanza(y: 170), Trazo.caja(x: 34, y: 110, lado: 56, "𝒙", en: 0.6), Trazo.caja(x: 106, y: 110, lado: 56, "𝒙", en: 0.8), Trazo.monton(4, x: 206, y: 167, columnas: 2, .gis, en: 1.2), Trazo.monton(4, x: 268, y: 167, columnas: 2, .gis, en: 1.4)).fijos, ve: "La balanza con 2 cajas de un lado y 8 fichas del otro, en dos grupos de 4."),
                Frase("Reparto: a cada caja le tocan ~4~.", [.texto("𝒙 = 4", 171, 330, 84, .rosa)], ve: "x = 4."),
            ]),
            Paso(frases: [
                Frase("En números es igual. Primero *quito 3*…", [Trazo.texto("2𝒙 + 3 = 11", 171, 100, 60).comoFijo, .texto("2𝒙 = 8", 171, 210, 66, .amarillo, en: 0.7)], ve: "2x + 3 = 11. Abajo, 2x = 8."),
                Frase("…y luego ~divido entre 2~.", [.texto("𝒙 = 4", 171, 330, 78, .rosa)], ve: "x = 4."),
            ]),
            Paso(frases: [
                Frase("Compruebo: *2 por 4* son 8, y ~más 3~, 11.", [.texto("2 × 4", 82, 190, 50, .amarillo), .texto("+ 3", 184, 190, 50, .rosa, en: 0.5), .texto("= 11", 278, 190, 50, en: 0.9), .palomita(171, 300, en: 1.3)], ve: "2 × 4 + 3 = 11, con una palomita."),
            ]),
            Paso(frases: [
                Frase("En *3𝒙 + 2 = 14*, ¿qué se quita primero? Tócalo.", juntar(
                    [.texto("3𝒙 + 2 = 14", 171, 78, 56, .amarillo)],
                    zip(["el 3", "el 2", "el 14"], 0...).map { .texto($0, 110, 180 + Double($1) * 84, 54, en: 0.5 + Double($1) * 0.2) }), ve: "3x + 2 = 14. Abajo, el 3, el 2 y el 14."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 162), (236, 246), (236, 330)], correcto: 1, marca: "1.º",
                              bien: "¡Eso! Queda 3𝒙 = 12, y cada 𝒙 vale 4.", casi: "Casi. Primero se quita lo que está suelto.")),
            Paso(voz: .vale, frases: [
                Frase("2𝒙 = 8. ¿Le quito el 2 y me queda 𝒙 = 6?", [.texto("2𝒙 = 8", 171, 160, 76), .texto("𝒙 = 6", 171, 280, 84, .rosa, en: 0.6)], ve: "2x = 8. Abajo, x = 6."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("2𝒙 son *dos cajas*. No hay un 2 suelto que quitar.", juntar(Trazo.caja(x: 70, y: 70, lado: 84, "𝒙"), Trazo.caja(x: 190, y: 70, lado: 84, "𝒙", en: 0.4)).fijos, ve: "Dos cajas con una x."),
                Frase("Se reparten las 8: ~4 para cada una~.", [.texto("8 ÷ 2 = 4", 171, 310, 76, .rosa)], ve: "8 ÷ 2 = 4."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Deja sola una 𝒙", tipo: .balanza(Balanza(cajas: 2, fichas: 3, igualA: 11)),
                      guia: "Primero las fichas sueltas. Luego reparte.", casi: "Casi. ¿Todavía hay fichas sueltas con las cajas?", bien: "2𝒙 = 8, y 𝒙 = 4."),
            Ejercicio(instruccion: "Ahora con 3 cajas", tipo: .balanza(Balanza(cajas: 3, fichas: 2, igualA: 11)),
                      guia: "Quita lo suelto y luego reparte entre 3.", casi: "Casi. ¿Todavía hay fichas sueltas con las cajas?", bien: "3𝒙 = 9, y 𝒙 = 3."),
            Ejercicio(instruccion: "5𝒙 = 20. ¿Qué haces?", tipo: .elegir(["Restar 5", "Dividir entre 5", "Multiplicar por 5"], correcta: 1),
                      guia: "5𝒙 son 5 cajas iguales.", casi: "Casi. No hay un 5 suelto: son 5 veces 𝒙.", bien: "20 entre 5 son 4: 𝒙 = 4."),
            Ejercicio(instruccion: "Resuelve 2𝒙 + 5 = 17", tipo: .escribir([Cuenta("2𝒙 =", 12), Cuenta("𝒙 =", 6)]),
                      guia: "Un paso por renglón. ¿Qué queda sin el 5?", casi: "Casi. Primero quita 5 y luego divide entre 2.", bien: "2 × 6 + 5 = 17. ¡Sí da!"),
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("4𝒙 = 28, 𝒙 =", 7), Cuenta("3𝒙 + 1 = 16, 𝒙 =", 5), Cuenta("2𝒙 + 9 = 29, 𝒙 =", 10)]),
                      guia: "Primero lo suelto, luego reparte.", casi: "Casi. Comprueba: pon tu número en la 𝒙.", bien: "¡Listo! Ya puedes con dos pasos."),
        ],
        apunte: Apunte(
            trazos: [.texto("2𝒙 + 3 = 11", 100, 44, 32), .texto("2𝒙 = 8", 100, 84, 32, .amarillo), .texto("𝒙 = 4", 100, 124, 32, .rosa), .texto("quito 3", 256, 84, 28, .amarillo), .texto("entre 2", 256, 124, 28, .rosa)],
            descripcion: "2x + 3 = 11. Quito 3: 2x = 8. Divido entre 2: x = 4.",
            ideas: [.init(titulo: "Primero quita lo suelto.", detalle: "2𝒙 + 3 = 11, quito 3: 2𝒙 = 8"), .init(titulo: "Luego reparte.", detalle: "2𝒙 = 8, entre 2: 𝒙 = 4")],
            errorComun: "Restar el 2 de 2𝒙 en vez de dividir."),
        sigue: "Sigue: deshacer una resta o una división.")

    static let deRegreso = Leccion(
        titulo: "De regreso",
        saludo: "Si algo se hizo, casi siempre se puede deshacer.",
        promesa: "Vas a deshacer restas y divisiones con la operación contraria.",
        idea: "Cada operación se deshace con su contraria.",
        pasos: [
            Paso(frases: [
                Frase("Tenía dinero, *gasté 4* y me quedaron ~6 pesos~.", juntar(Trazo.caja(x: 24, y: 90, lado: 74, "𝒙", .gis), [.flecha(114, 128, 226, 128, en: 0.7), .texto("- 4", 168, 106, 48, .amarillo, en: 1), .texto("6", 272, 152, 78, .rosa, en: 1.4)]).fijos, ve: "Una caja con una x, una flecha que dice menos 4 y un 6."),
                Frase("¿Cuánto tenía? Se escribe *así*.", [.texto("𝒙 - 4 = 6", 171, 310, 78, .amarillo)], ve: "x − 4 = 6."),
            ]),
            Paso(frases: [
                Frase("Para regresar, *sumo los 4* que gasté.", juntar(Trazo.caja(x: 24, y: 90, lado: 74, "𝒙", .gis).fijos, [Trazo.flecha(114, 112, 226, 112, .gis, en: 0.4).comoFijo, Trazo.texto("- 4", 168, 92, 44, en: 0.6).comoFijo, Trazo.texto("6", 272, 152, 78, en: 0.8).comoFijo, .flecha(226, 156, 114, 156, en: 1.4), .texto("+ 4", 168, 214, 48, .amarillo, en: 1.7)]), ve: "Otra flecha va de regreso, del 6 a la caja. Dice más 4."),
                Frase("6 más 4: tenía ~10 pesos~.", [.texto("𝒙 = 10", 171, 340, 84, .rosa)], ve: "x = 10."),
            ]),
            Paso(frases: [
                Frase("En la ecuación, *sumo 4* a los dos lados.", [Trazo.texto("𝒙 - 4 = 6", 171, 110, 66).comoFijo, .texto("+ 4", 106, 186, 46, .amarillo, en: 0.6), .texto("+ 4", 270, 186, 46, .amarillo, en: 0.8)], ve: "x − 4 = 6, con + 4 en cada lado."),
                Frase("Y la 𝒙 ~se queda sola~.", [.texto("𝒙 = 10", 171, 320, 78, .rosa)], ve: "x = 10."),
            ]),
            Paso(frases: [
                Frase("Sumar y restar son *contrarias*.", [.texto("+", 84, 146, 96, .amarillo), .flecha(130, 104, 214, 104, .gis, en: 0.4), .flecha(214, 134, 130, 134, .gis, en: 0.7), .texto("-", 262, 146, 96, .amarillo, en: 0.9)], ve: "Más y menos, con flechas de ida y vuelta."),
                Frase("Multiplicar y dividir, ~también~.", [.texto("×", 84, 320, 90, .rosa), .flecha(130, 280, 214, 280, .gis, en: 0.4), .flecha(214, 310, 130, 310, .gis, en: 0.7), .texto("÷", 262, 320, 90, .rosa, en: 0.9)], ve: "Por y entre, con flechas de ida y vuelta."),
            ]),
            Paso(frases: [
                Frase("¿Qué deshace la división en *𝒙 ÷ 3 = 5*? Tócalo.", juntar(
                    [.texto("𝒙 ÷ 3 = 5", 171, 78, 56, .amarillo)],
                    zip(["÷ 3", "× 3", "- 3"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "x ÷ 3 = 5. Abajo, entre 3, por 3 y menos 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 162), (236, 246), (236, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! 5 por 3 son 15: la 𝒙 vale 15.", casi: "Casi. ¿Cuál es la contraria de dividir?")),
            Paso(voz: .vale, frases: [
                Frase("En 𝒙 − 4 = 6 dice menos. Entonces le quito 4 al 6 y da 2, ¿no?", [.texto("𝒙 - 4 = 6", 171, 160, 72), .texto("𝒙 = 2", 171, 280, 84, .rosa, en: 0.6)], ve: "x − 4 = 6. Abajo, x = 2."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("Comprueba con ~el 2~: 2 menos 4 no da 6.", [.texto("2 - 4 = 6", 171, 130, 66, .rosa), .tacha(66, 276, y: 110, .gis, en: 0.7)], ve: "2 − 4 = 6, tachado."),
                Frase("Con *el 10* sí: 10 menos 4 son 6.", [.texto("10 - 4 = 6", 171, 270, 66, .amarillo), .palomita(171, 340, .amarillo, en: 0.6)], ve: "10 − 4 = 6, con una palomita."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cómo deshaces 𝒙 − 5 = 9?", tipo: .elegir(["Sumar 5", "Restar 5", "Restar 9"], correcta: 0),
                      guia: "Busca la contraria de restar.", casi: "Casi. Si quitaron 5, hay que regresarlos.", bien: "9 más 5 son 14: 𝒙 = 14."),
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("𝒙 − 5 = 9, 𝒙 =", 14), Cuenta("𝒙 − 2 = 10, 𝒙 =", 12), Cuenta("𝒙 − 8 = 1, 𝒙 =", 9)]),
                      guia: "Regresa lo que se quitó.", casi: "Casi. Comprueba: pon tu número en la 𝒙.", bien: "14, 12 y 9."),
            Ejercicio(instruccion: "Traduce la historia a símbolos", tipo: .traducir(Traduccion(["Tenía dinero,", "gasté 7", "y quedaron 5"], [("𝒙", 0), ("− 7", 1), ("= 5", 2)], otras: ["+ 7", "7", "= 7"], prueba: "12 − 7 = 5")),
                      guia: "El dinero que tenía no lo sabes: es 𝒙.", casi: "Casi. Lee otra vez la parte marcada.", bien: "𝒙 − 7 = 5. Tenía 12 pesos."),
            Ejercicio(instruccion: "Resuelve 2𝒙 − 3 = 11", tipo: .escribir([Cuenta("2𝒙 =", 14), Cuenta("𝒙 =", 7)]),
                      guia: "Primero deshaz la resta.", casi: "Casi. La contraria de restar es sumar.", bien: "2 × 7 − 3 = 11. ¡Sí da!"),
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("𝒙 ÷ 2 = 8, 𝒙 =", 16), Cuenta("5𝒙 = 45, 𝒙 =", 9), Cuenta("3𝒙 − 4 = 8, 𝒙 =", 4)]),
                      guia: "¿Qué operación hay? Usa su contraria.", casi: "Casi. Comprueba: pon tu número en la 𝒙.", bien: "¡Listo! Ya sabes deshacer una cuenta."),
        ],
        apunte: Apunte(
            trazos: [.texto("+", 40, 62, 52, .amarillo), .flecha(66, 40, 112, 40), .flecha(112, 58, 66, 58), .texto("-", 136, 62, 52, .amarillo), .texto("×", 200, 62, 52, .rosa), .flecha(224, 40, 270, 40, .rosa), .flecha(270, 58, 224, 58, .rosa), .texto("÷", 296, 62, 52, .rosa), .texto("𝒙 - 4 = 6, 𝒙 = 10", 167, 118, 34)],
            descripcion: "Más y menos son contrarias. Por y entre también. x − 4 = 6, x = 10.",
            ideas: [.init(titulo: "Una resta se deshace sumando.", detalle: "𝒙 − 4 = 6, sumo 4: 𝒙 = 10"), .init(titulo: "Una división, multiplicando.", detalle: "𝒙 ÷ 3 = 5, por 3: 𝒙 = 15")],
            errorComun: "Repetir la operación en vez de deshacerla."),
        sigue: "Sigue: cajas en los dos lados.")

    static let cajasEnLosDosLados = Leccion(
        titulo: "Cajas en los dos lados",
        saludo: "¿Y si hay cajas en los dos lados? También se puede.",
        promesa: "Vas a juntar las 𝒙 de un solo lado y a resolver historias.",
        idea: "También puedes quitar 𝒙 de los dos lados.",
        pasos: [
            Paso(frases: [
                Frase("Aquí hay *3 cajas* y 1 ficha…", juntar(Trazo.balanza(y: 200), (0..<3).flatMap { Trazo.caja(x: 26 + Double($0) * 44, y: 162, lado: 34, "𝒙", en: 0.6 + Double($0) * 0.2) }, Trazo.monton(1, x: 164, y: 197, r: 7, .amarillo, en: 1.4)).fijos, ve: "Una balanza. A la izquierda, 3 cajas y 1 ficha."),
                Frase("…y acá, ~1 caja~ y 7 fichas.", juntar(Trazo.caja(x: 194, y: 162, lado: 34, "𝒙", .rosa), Trazo.monton(7, x: 248, y: 197, r: 7, en: 0.4)), ve: "A la derecha, 1 caja y 7 fichas."),
            ]),
            Paso(frases: [
                Frase("Quito *una caja* de cada lado.", [Trazo.texto("3𝒙 + 1 = 𝒙 + 7", 171, 90, 54).comoFijo, .texto("2𝒙 + 1 = 7", 171, 180, 60, .amarillo, en: 0.7)], ve: "3x + 1 = x + 7. Abajo, 2x + 1 = 7."),
                Frase("Y ya es ~como las de antes~.", [.texto("2𝒙 = 6", 171, 270, 60, .rosa), .texto("𝒙 = 3", 171, 360, 66, .rosa, en: 0.7)], ve: "2x = 6 y x = 3."),
            ]),
            Paso(frases: [
                Frase("Ahora una historia: *3 jugos* y un pan de 10…", [Trazo.texto("3𝒙", 58, 180, 58, .amarillo).comoFijo, Trazo.texto("+ 10", 156, 180, 50, en: 0.6).comoFijo], ve: "3x + 10."),
                Frase("…cuestan ~40 pesos~ en total.", [.texto("= 40", 274, 180, 50, .rosa)], ve: "= 40."),
            ]),
            Paso(frases: [
                Frase("Quito el pan: los jugos solos cuestan *30*.", [Trazo.texto("3𝒙 + 10 = 40", 171, 100, 56).comoFijo, .texto("3𝒙 = 30", 171, 200, 66, .amarillo, en: 0.6)], ve: "3x + 10 = 40. Abajo, 3x = 30."),
                Frase("Reparto entre 3: cada jugo cuesta ~10 pesos~.", [.texto("𝒙 = 10", 171, 320, 78, .rosa)], ve: "x = 10."),
            ]),
            Paso(frases: [
                Frase("En *5𝒙 = 2𝒙 + 9*, ¿qué quitas de los dos lados? Tócalo.", juntar(
                    [.texto("5𝒙 = 2𝒙 + 9", 171, 78, 54, .amarillo)],
                    zip(["9", "2𝒙", "5𝒙"], 0...).map { .texto($0, 116, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "5x = 2x + 9. Abajo, 9, 2x y 5x."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 162), (236, 246), (236, 330)], correcto: 1, marca: "1.º",
                              bien: "¡Eso! Queda 3𝒙 = 9, y la 𝒙 vale 3.", casi: "Casi. Busca las 𝒙 que se repiten en los dos lados.")),
            Paso(voz: .vale, frases: [
                Frase("Yo voy probando: 1, luego 2, luego 3… hasta que salga.", [.texto("𝒙 = 1", 171, 120, 60), .tacha(100, 242, y: 102, en: 0.4), .texto("𝒙 = 2", 171, 220, 60, en: 0.8), .tacha(100, 242, y: 202, en: 1.2), .texto("𝒙 = 3", 171, 330, 72, .amarillo, en: 1.6)], ve: "x = 1 y x = 2, tachados. Abajo, x = 3."),
            ], cara: .sorpresa, pose: .baja, boton: "¿Se vale?", valeSonrie: true),
            Paso(frases: [
                Frase("Se vale, y así también *compruebas*.", [.texto("3 × 3 + 1 = 10", 171, 90, 52, .amarillo), .texto("3 + 7 = 10", 171, 160, 52, .amarillo, en: 0.6)], ve: "3 × 3 + 1 = 10 y 3 + 7 = 10."),
                Frase("Pero si la 𝒙 vale ~127~, ¡te vas a tardar!", [.texto("𝒙 = 127", 171, 310, 80, .rosa)], ve: "x = 127."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Deja sola una 𝒙", tipo: .balanza(Balanza(cajas: 3, fichas: 1, igualA: 7, cajasDerecha: 1)),
                      guia: "Quita lo que se repite en los dos lados.", casi: "Casi. Primero quita la caja y la ficha repetidas.", bien: "2𝒙 = 6, y 𝒙 = 3."),
            Ejercicio(instruccion: "¿En qué se equivocó Vale?", tipo: .corregir(Correccion(
                dice: "En 2𝒙 + 3 = 11 me salió 𝒙 = 8.", dibujo: ("ecuaciones", TemaEcuaciones.v(8, 2, 3, 11)), error: "Se le olvidó repartir entre 2", otras: ["Se le olvidó quitar el 3", "Sumó en vez de restar"],
                arregla: "Ahora arréglalo: deja sola una 𝒙", .balanza(Balanza(cajas: 2, fichas: 3, igualA: 11)), guia: "¡Eso fue! Primero lo suelto y luego reparte.")),
                      guia: "Solo hay un error. ¿Qué paso le faltó?", casi: "Casi. Quitar el 3 sí lo hizo: 11 menos 3 son 8.", bien: "2𝒙 = 8, y 𝒙 = 4. Vale ya no se equivoca."),
            Ejercicio(instruccion: "Traduce la historia a símbolos", tipo: .traducir(Traduccion(["2 tacos", "y un agua de 15", "cuestan 55"], [("2𝒙", 0), ("+ 15", 1), ("= 55", 2)], otras: ["𝒙 + 2", "15", "= 15"], prueba: "2 × 20 + 15 = 55")),
                      guia: "No sabes lo que cuesta un taco: es 𝒙.", casi: "Casi. Lee otra vez la parte marcada.", bien: "2𝒙 + 15 = 55. Cada taco cuesta 20."),
            Ejercicio(instruccion: "Resuelve 4𝒙 + 2 = 𝒙 + 14", tipo: .escribir([Cuenta("3𝒙 + 2 =", 14), Cuenta("3𝒙 =", 12), Cuenta("𝒙 =", 4)]),
                      guia: "Ya quitamos una 𝒙 de cada lado. ¿Qué queda?", casi: "Casi. Haz un solo paso por renglón.", bien: "Con el 4 da 18 de los dos lados."),
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("5𝒙 = 3𝒙 + 8, 𝒙 =", 4), Cuenta("3𝒙 + 10 = 40, 𝒙 =", 10), Cuenta("2𝒙 + 1 = 𝒙 + 9, 𝒙 =", 8)]),
                      guia: "Primero quita lo que se repite.", casi: "Casi. Comprueba los dos lados con tu número.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.texto("3𝒙 + 1 = 𝒙 + 7", 116, 44, 30), .texto("2𝒙 + 1 = 7", 116, 84, 30, .amarillo), .texto("𝒙 = 3", 116, 124, 30, .rosa), .texto("quito 𝒙", 278, 84, 28, .amarillo)],
            descripcion: "3x + 1 = x + 7. Quito una x: 2x + 1 = 7. Y x = 3.",
            ideas: [.init(titulo: "Junta las 𝒙 de un solo lado.", detalle: "5𝒙 = 2𝒙 + 9, quito 2𝒙: 3𝒙 = 9"), .init(titulo: "Lo que no sabes es la 𝒙.", detalle: "3 jugos y un pan de 10: 3𝒙 + 10")],
            errorComun: "Quitar la 𝒙 de un solo lado."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")
}
