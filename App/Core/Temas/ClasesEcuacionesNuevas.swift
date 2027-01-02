import Foundation

// Ecuaciones lineales: las clases que se agregaron para no dar nada por sabido.
extension Leccion {
    static let deshacerUnaDivision = Leccion(
        titulo: "Deshacer una división",
        saludo: "Repartieron unas fichas y quiero saber cuántas eran.",
        promesa: "Vas a resolver ecuaciones que tienen una división.",
        idea: "Una división se deshace multiplicando.",
        pasos: [
            Paso(frases: [
                Frase("Repartí fichas entre *3 amigos*. A cada uno le tocaron ~5~.", montones.fijos, ve: "Tres montones de 5 fichas."),
                Frase("¿Cuántas eran? No lo sé: *𝒙 entre 3 es 5*.", [.texto("𝒙 ÷ 3 = 5", 171, 310, 76, .amarillo)], ve: "x ÷ 3 = 5."),
            ]),
            Paso(frases: [
                Frase("Para regresar, *junto los 3 montones*.", juntar(montones.fijos, [.linea("M20 44H322V204H20z", .amarillo, grosor: 5, en: 0.8)]), ve: "Un marco encierra los tres montones."),
                Frase("3 veces 5: ~eran 15~.", [.texto("3(5) = 15", 171, 310, 76, .rosa)], ve: "3 por 5 = 15."),
            ]),
            Paso(frases: [
                Frase("En la ecuación, multiplico por 3 *los dos lados*.", [Trazo.texto("𝒙 ÷ 3 = 5", 171, 110, 66).comoFijo, .texto("por 3", 104, 186, 42, .amarillo, en: 0.6), .texto("por 3", 268, 186, 42, .amarillo, en: 0.8)], ve: "x ÷ 3 = 5, con por 3 en cada lado."),
                Frase("Y la 𝒙 ~se queda sola~.", [.texto("𝒙 = 15", 171, 320, 78, .rosa)], ve: "x = 15."),
            ]),
            Paso(frases: [
                Frase("Compruebo: *15 entre 3* son 5.", [.texto("15 ÷ 3 = 5", 171, 110, 64, .amarillo), .palomita(171, 160, .amarillo, en: 0.7)], ve: "15 ÷ 3 = 5, con una palomita."),
                Frase("A veces viene ~como fracción~. Es lo mismo.", [.texto("𝒙", 110, 300, 60, .rosa), .linea("M74 316h72", .rosa, grosor: 5, en: 0.3, dura: 0.3), .texto("3", 110, 376, 60, .rosa, en: 0.5), .texto("= 5", 226, 338, 60, .rosa, en: 0.8)], ve: "x sobre 3 = 5."),
            ]),
            Paso(frases: [
                Frase("En *𝒙 ÷ 4 = 2*, ¿cuánto vale 𝒙? Tócalo.", juntar([.texto("𝒙 ÷ 4 = 2", 171, 78, 56, .amarillo)], opciones(["6", "2", "8"])), ve: "x ÷ 4 = 2. Abajo, 6, 2 y 8."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 2, marca: "𝒙",
                              bien: "¡Eso! 2 por 4 son 8, y 8 entre 4 son 2.", casi: "Casi. Junta 4 montones de 2.")),
            Paso(voz: .estela, frases: [
                Frase("Ahí dice entre 3. Entonces yo divido 5 entre 3, ¿no?", [.texto("𝒙 ÷ 3 = 5", 171, 160, 72), .texto("5 ÷ 3 = 1.666…", 171, 280, 50, .rosa, en: 0.6)], ve: "x ÷ 3 = 5. Abajo, 5 ÷ 3 = 1.666…"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Eso es ~repartir otra vez~, y tú quieres regresar.", [.texto("÷ 3", 100, 110, 64, .rosa), .texto("÷ 3", 240, 110, 64, .rosa, en: 0.4), .tacha(190, 290, y: 90, .gis, en: 0.9)], ve: "÷ 3 y otro ÷ 3, tachado."),
                Frase("Multiplicar y dividir son *contrarias*.", [.texto("por", 74, 234, 56, .amarillo), .flecha(126, 206, 190, 206, .gis, en: 0.4), .flecha(190, 234, 126, 234, .gis, en: 0.7), .texto("entre", 262, 234, 56, .amarillo, en: 0.9)], ve: "Por y entre, con flechas de ida y vuelta."),
                Frase("Entonces multiplicas: ~5 por 3 son 15~.", [.texto("𝒙 = 15", 171, 354, 78, .rosa)], ve: "x = 15."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cómo deshaces 𝒙 ÷ 4 = 6?", tipo: .elegir(["Dividir entre 4", "Multiplicar por 4", "Sumar 4"], correcta: 1),
                      guia: "Busca la contraria de dividir.", casi: "Casi. Si repartieron en 4, junta los 4 montones.", bien: "6 por 4 son 24: 𝒙 = 24."),
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("𝒙 ÷ 2 = 8, 𝒙 =", 16), Cuenta("𝒙 ÷ 5 = 3, 𝒙 =", 15), Cuenta("𝒙 ÷ 10 = 4, 𝒙 =", 40)]),
                      guia: "Junta otra vez los montones.", casi: "Casi. Comprueba: divide tu número.", bien: "16, 15 y 40."),
            Ejercicio(instruccion: "Reparten dulces entre 6 y tocan 7. ¿Cuál es?", tipo: .elegir(["6𝒙 = 7", "𝒙 − 6 = 7", "𝒙 ÷ 6 = 7"], correcta: 2),
                      guia: "Lo que no sabes es cuántos dulces eran.", casi: "Casi. Repartir es dividir.", bien: "𝒙 = 42 dulces."),
            Ejercicio(instruccion: "¿Cuáles NO son contrarias?", tipo: .elegir(["Sumar y multiplicar", "Sumar y restar", "Multiplicar y dividir"], correcta: 0),
                      guia: "Una contraria deshace a la otra.", casi: "Casi. Esas sí se deshacen entre ellas.", bien: "Sumar se deshace restando, no multiplicando."),
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("5𝒙 = 45, 𝒙 =", 9), Cuenta("𝒙 ÷ 3 = 6, 𝒙 =", 18), Cuenta("𝒙 − 3 = 6, 𝒙 =", 9)]),
                      guia: "¿Qué operación hay? Usa su contraria.", casi: "Casi. Comprueba: pon tu número en la 𝒙.", bien: "¡Listo! Ya sabes las cuatro contrarias."),
        ],
        apunte: Apunte(
            trazos: [.texto("+", 40, 62, 52, .amarillo), .flecha(66, 40, 112, 40), .flecha(112, 58, 66, 58), .texto("-", 136, 62, 52, .amarillo), .texto("por", 188, 58, 27, .rosa), .flecha(212, 40, 250, 40, .rosa), .flecha(250, 58, 212, 58, .rosa), .texto("entre", 287, 58, 27, .rosa), .texto("𝒙 ÷ 3 = 5, 𝒙 = 15", 167, 118, 34)],
            descripcion: "Más y menos son contrarias. Por y entre también. x ÷ 3 = 5, x = 15.",
            ideas: [.init(titulo: "Una división, multiplicando.", detalle: "𝒙 ÷ 3 = 5, por 3: 𝒙 = 15"), .init(titulo: "Cada operación tiene su contraria.", detalle: "+ con −, y por con entre")],
            errorComun: "Volver a dividir en vez de multiplicar."),
        sigue: "Sigue: dos pasos cuando hay una resta.")

    static let dosPasosConResta = Leccion(
        titulo: "Dos pasos con resta",
        saludo: "Hoy hay que deshacer dos cosas. ¿Por cuál empiezo?",
        promesa: "Vas a resolver ecuaciones como 2𝒙 − 3 = 11.",
        idea: "Primero deshaz lo último que pasó.",
        pasos: [
            Paso(frases: [
                Frase("Compré *2 boletos*, me descontaron ~3 pesos~ y pagué 11.", juntar(
                    [Trazo.linea("M40 60h104v60h-104zM118 60v60", .amarillo, en: 0), .texto("𝒙", 78, 104, 40, .amarillo, en: 0.3), .linea("M190 60h104v60h-104zM268 60v60", .amarillo, en: 0.5), .texto("𝒙", 228, 104, 40, .amarillo, en: 0.8)],
                    [.texto("- 3", 90, 200, 60, .rosa, en: 1.2), .texto("= 11", 236, 200, 60, en: 1.6)]).fijos, ve: "Dos boletos con una x, − 3 = 11."),
                Frase("Se escribe *así*.", [.texto("2𝒙 - 3 = 11", 171, 330, 72, .amarillo)], ve: "2x − 3 = 11."),
            ]),
            Paso(frases: [
                Frase("Esto fue lo que pasó: *por 2*, y luego *menos 3*.", [Trazo.texto("𝒙", 30, 190, 48), .flecha(52, 110, 142, 110, .amarillo, en: 0.3), .texto("por 2", 98, 88, 36, .amarillo, en: 0.6), .flecha(192, 110, 282, 110, .amarillo, en: 0.9), .texto("- 3", 238, 88, 42, .amarillo, en: 1.2), .texto("11", 308, 190, 48, en: 1.5)].fijos, ve: "De x, por 2 y menos 3, se llega a 11."),
                Frase("De regreso, empiezo por lo último: ~más 3~, y ~entre 2~.", [.flecha(282, 270, 192, 270, .rosa), .texto("+ 3", 238, 248, 42, .rosa, en: 0.4), .flecha(142, 270, 52, 270, .rosa, en: 0.8), .texto("÷ 2", 98, 248, 42, .rosa, en: 1.2)], ve: "De regreso: más 3 y entre 2."),
            ]),
            Paso(frases: [
                Frase("Sumo 3 *a los dos lados*: 11 más 3 son 14.", [Trazo.texto("2𝒙 - 3 = 11", 171, 100, 60).comoFijo, .texto("2𝒙 = 14", 171, 210, 66, .amarillo, en: 0.7)], ve: "2x − 3 = 11. Abajo, 2x = 14."),
                Frase("Y ~divido entre 2~: cada boleto cuesta 7.", [.texto("𝒙 = 7", 171, 330, 78, .rosa)], ve: "x = 7."),
            ]),
            Paso(frases: [
                Frase("Compruebo: *2 por 7* son 14, ~menos 3~, 11.", [.texto("2(7)", 82, 190, 50, .amarillo), .texto("- 3", 184, 190, 50, .rosa, en: 0.5), .texto("= 11", 278, 190, 50, en: 0.9), .palomita(171, 300, en: 1.3)], ve: "2 por 7 − 3 = 11, con una palomita."),
            ]),
            Paso(frases: [
                Frase("En *3𝒙 − 6 = 9*, ¿qué haces primero? Tócalo.", juntar([.texto("3𝒙 - 6 = 9", 171, 78, 56, .amarillo)], opciones(["+ 6", "÷ 3", "- 6"])), ve: "3x − 6 = 9. Abajo, más 6, entre 3 y menos 6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 162), (236, 246), (236, 330)], correcto: 0, marca: "1.º",
                              bien: "¡Eso! Queda 3𝒙 = 15, y la 𝒙 vale 5.", casi: "Casi. ¿Qué fue lo último que pasó? Deshazlo.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si primero divido entre 2? 11 entre 2 me da 5.5…", [.texto("2𝒙 - 3 = 11", 171, 150, 64), .texto("11 ÷ 2 = 5.5", 171, 270, 58, .rosa, en: 0.6)], ve: "2x − 3 = 11. 11 ÷ 2 = 5.5."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Se vale, pero ~también tienes que dividir el 3~. ¡Qué lío!", [.texto("𝒙 - 1.5 = 5.5", 171, 140, 58, .rosa)], ve: "x − 1.5 = 5.5."),
                Frase("Más fácil: *primero lo suelto*, y luego repartes.", [.texto("1.º", 60, 270, 42, .amarillo), .texto("+ 3", 150, 274, 54, .amarillo, en: 0.3), .texto("2.º", 60, 360, 42, en: 0.6), .texto("÷ 2", 150, 364, 54, en: 0.8)], ve: "Primero, más 3. Segundo, entre 2."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Resuelve 2𝒙 − 3 = 11", tipo: .escribir([Cuenta("2𝒙 =", 14), Cuenta("𝒙 =", 7)]),
                      guia: "Primero deshaz la resta.", casi: "Casi. La contraria de restar es sumar.", bien: "2(7) − 3 = 11. ¡Sí da!"),
            Ejercicio(instruccion: "En 4𝒙 − 5 = 15, ¿qué va primero?", tipo: .elegir(["Restar 5", "Dividir entre 4", "Sumar 5"], correcta: 2),
                      guia: "Lo suelto va primero. ¿Cómo deshaces una resta?", casi: "Casi. El 5 está suelto y se restó.", bien: "Queda 4𝒙 = 20, y 𝒙 = 5."),
            Ejercicio(instruccion: "Resuelve 5𝒙 − 2 = 18", tipo: .escribir([Cuenta("5𝒙 =", 20), Cuenta("𝒙 =", 4)]),
                      guia: "Un paso por renglón.", casi: "Casi. Suma 2 y luego divide entre 5.", bien: "5(4) − 2 = 18. ¡Sí da!"),
            Ejercicio(instruccion: "Resuelve por pasos 𝒙 ÷ 2 + 1 = 5", tipo: .escribir([Cuenta("𝒙 ÷ 2 =", 4), Cuenta("𝒙 =", 8)]),
                      guia: "Primero quita el 1, que está suelto.", casi: "Casi. Luego deshaz la división: multiplica.", bien: "8 ÷ 2 + 1 = 5. ¡Sí da!"),
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("3𝒙 − 4 = 8, 𝒙 =", 4), Cuenta("2𝒙 − 10 = 6, 𝒙 =", 8), Cuenta("6𝒙 − 1 = 29, 𝒙 =", 5)]),
                      guia: "Primero lo suelto, luego reparte.", casi: "Casi. Comprueba: pon tu número en la 𝒙.", bien: "¡Listo! Ya deshaces dos pasos."),
        ],
        apunte: Apunte(
            trazos: [.texto("2𝒙 - 3 = 11", 100, 44, 32), .texto("2𝒙 = 14", 100, 84, 32, .amarillo), .texto("𝒙 = 7", 100, 124, 32, .rosa), .texto("sumo 3", 256, 84, 28, .amarillo), .texto("entre 2", 256, 124, 28, .rosa)],
            descripcion: "2x − 3 = 11. Sumo 3: 2x = 14. Divido entre 2: x = 7.",
            ideas: [.init(titulo: "Primero deshaz lo último que pasó.", detalle: "2𝒙 − 3 = 11, sumo 3: 2𝒙 = 14"), .init(titulo: "Luego reparte.", detalle: "2𝒙 = 14, entre 2: 𝒙 = 7")],
            errorComun: "Restar otra vez el 3 en vez de sumarlo."),
        sigue: "Sigue: cajas en los dos lados.")

    static let historiasConEquis = Leccion(
        titulo: "Historias con 𝒙",
        saludo: "Las ecuaciones sirven para resolver cosas de verdad.",
        promesa: "Vas a convertir una historia en una ecuación.",
        idea: "La 𝒙 es lo que te preguntan.",
        pasos: [
            Paso(frases: [
                Frase("Compraste *3 jugos* iguales y un pan de 10. Pagaste 40.", juntar((0..<3).flatMap { jugo(x: 30 + Double($0) * 66, en: Double($0) * 0.3) }, [.texto("pan $10", 278, 130, 30, .rosa, en: 1.1), .texto("total $40", 171, 230, 44, en: 1.5)]).fijos, ve: "Tres jugos, un pan de 10 pesos y un total de 40."),
                Frase("¿Cuánto cuesta ~cada jugo~?", [.texto("¿?", 171, 350, 90, .rosa)], ve: "Un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Primero: *¿qué es lo que no sabes?* Esa es la 𝒙.", [.texto("un jugo: 𝒙", 171, 120, 60, .amarillo)], ve: "Un jugo: x."),
                Frase("Si uno cuesta 𝒙, ~los 3 cuestan 3𝒙~.", [.texto("3 jugos: 3𝒙", 171, 230, 56, .rosa)], ve: "3 jugos: 3x."),
            ]),
            Paso(frases: [
                Frase("Luego la escribes *como la cuentas*: jugos, más pan…", [Trazo.texto("3𝒙", 58, 180, 58, .amarillo).comoFijo, Trazo.texto("+ 10", 156, 180, 50, .amarillo, en: 0.6).comoFijo], ve: "3x + 10."),
                Frase("…~son 40~.", [.texto("= 40", 274, 180, 50, .rosa)], ve: "= 40."),
            ]),
            Paso(frases: [
                Frase("Quito el pan: los jugos solos cuestan *30*.", [Trazo.texto("3𝒙 + 10 = 40", 171, 100, 56).comoFijo, .texto("3𝒙 = 30", 171, 200, 66, .amarillo, en: 0.6)], ve: "3x + 10 = 40. Abajo, 3x = 30."),
                Frase("Reparto entre 3: cada jugo cuesta ~10 pesos~.", [.texto("𝒙 = 10", 171, 320, 78, .rosa)], ve: "x = 10."),
            ]),
            Paso(frases: [
                Frase("Al final, *regresa a la historia*: 3 jugos de 10 son 30…", [.texto("3(10) = 30", 171, 130, 58, .amarillo)], ve: "3 por 10 = 30."),
                Frase("…y con el pan, ~40~. ¡Sí es lo que pagaste!", [.texto("30 + 10 = 40", 171, 230, 58, .rosa), .palomita(171, 310, en: 0.7)], ve: "30 + 10 = 40, con una palomita."),
            ]),
            Paso(frases: [
                Frase("Ana tiene 𝒙 años y *en 5 años tendrá 17*. ¿Cuál es? Tócala.", juntar([.texto("en 5 años: 17", 171, 78, 48, .amarillo)], opciones(["𝒙 + 5 = 17", "𝒙 - 5 = 17", "5𝒙 = 17"], tam: 46, x: 126)), ve: "En 5 años: 17. Abajo, x + 5 = 17, x − 5 = 17 y 5x = 17."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(276, 164), (276, 248), (276, 332)], correcto: 0, marca: "sí",
                              bien: "¡Eso! Su edad más 5 son 17: tiene 12.", casi: "Casi. En 5 años va a tener 5 más.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y por qué la 𝒙 no es el total?", [.texto("¿𝒙 = 40?", 171, 220, 84, .rosa)], ve: "¿x = 40?"),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Porque el total ~ya lo sabes~: 40.", [.texto("total: 40", 171, 120, 60, .rosa), .palomita(171, 160, en: 0.5)], ve: "Total: 40, con una palomita."),
                Frase("La 𝒙 se guarda para *lo que te preguntan*.", [.texto("¿cada jugo? 𝒙", 171, 310, 52, .amarillo)], ve: "¿Cada jugo? x."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Traduce la historia a símbolos", tipo: .traducir(Traduccion(["2 tacos", "y un agua de 15", "cuestan 55"], [("2𝒙", 0), ("+ 15", 1), ("= 55", 2)], otras: ["𝒙 + 2", "15", "= 15"], prueba: "2(20) + 15 = 55")),
                      guia: "No sabes lo que cuesta un taco: es 𝒙.", casi: "Casi. Lee otra vez la parte marcada.", bien: "2𝒙 + 15 = 55. Ahora a resolverla."),
            Ejercicio(instruccion: "¿Cuánto cuesta un taco? 2𝒙 + 15 = 55", tipo: .escribir([Cuenta("2𝒙 =", 40), Cuenta("𝒙 =", 20)]),
                      guia: "Primero quita el agua.", casi: "Casi. Quita 15 y luego reparte entre 2.", bien: "Cada taco cuesta 20 pesos."),
            Ejercicio(instruccion: "Luis ahorra 𝒙 por semana. En 4 juntó 80", tipo: .elegir(["𝒙 + 4 = 80", "4𝒙 = 80", "80𝒙 = 4"], correcta: 1),
                      guia: "Son 4 semanas iguales.", casi: "Casi. 4 veces lo mismo se escribe 4𝒙.", bien: "80 entre 4: ahorra 20 por semana."),
            Ejercicio(instruccion: "Traduce la historia a símbolos", tipo: .traducir(Traduccion(["El doble de mi edad", "menos 4", "es 20"], [("2𝒙", 0), ("− 4", 1), ("= 20", 2)], otras: ["𝒙 + 2", "+ 4", "= 4"], prueba: "2(12) − 4 = 20")),
                      guia: "Mi edad es lo que no sabes.", casi: "Casi. Lee otra vez la parte marcada.", bien: "2𝒙 − 4 = 20. Tengo 12 años."),
            Ejercicio(instruccion: "Ahora resuélvelas: ¿cuánto vale cada 𝒙?", tipo: .escribir([Cuenta("4𝒙 = 80, 𝒙 =", 20), Cuenta("2𝒙 − 4 = 20, 𝒙 =", 12), Cuenta("𝒙 + 5 = 17, 𝒙 =", 12)]),
                      guia: "Primero lo suelto y luego reparte.", casi: "Casi. Comprueba: pon tu número en la 𝒙.", bien: "¡Listo! De la historia a la respuesta."),
        ],
        apunte: Apunte(
            trazos: [.texto("3 jugos y pan de 10: 40", 167, 40, 28), .texto("3𝒙 + 10 = 40", 167, 84, 38, .amarillo), .texto("𝒙 = 10", 167, 126, 34, .rosa)],
            descripcion: "3 jugos y un pan de 10 son 40: 3x + 10 = 40. x = 10.",
            ideas: [.init(titulo: "La 𝒙 es lo que te preguntan.", detalle: "¿Cuánto cuesta cada jugo? 𝒙"), .init(titulo: "Al final, regresa a la historia.", detalle: "3 jugos de 10, más el pan: 40")],
            errorComun: "Ponerle 𝒙 a un número que ya conoces."),
        sigue: "Sigue: respuestas negativas o con punto.")

    static let respuestasInesperadas = Leccion(
        titulo: "Respuestas que no esperas",
        saludo: "No siempre sale un número bonito. ¡Y está bien!",
        promesa: "Vas a resolver ecuaciones con respuesta negativa o con punto.",
        idea: "Si al comprobar sí da, está bien.",
        pasos: [
            Paso(frases: [
                Frase("Subió *5 grados* y quedó en ~3~. ¿En cuánto estaba?", [Trazo.texto("𝒙 + 5 = 3", 171, 150, 76, .amarillo)].fijos, ve: "x + 5 = 3."),
                Frase("Quito 5 de los dos lados: *3 menos 5*.", [.texto("𝒙 = 3 - 5", 171, 280, 72)], ve: "x = 3 − 5."),
            ]),
            Paso(frases: [
                Frase("Salgo del 3 y *bajo 5 lugares*.", juntar(Trazo.recta(x: 100, cero: 210, paso: 56, -2...3).fijos, Trazo.saltos(5, x: 114, desde: 42, paso: 56, en: 1.1, cada: 0.4)), ve: "En la recta, cinco saltos hacia abajo, del 3 al −2."),
                Frase("La 𝒙 vale ~menos 2~: estaba bajo cero.", [.encerrar(x: 70, y: 322, .rosa, en: 0), .texto("𝒙 = -2", 246, 230, 60, .rosa, en: 0.6)], ve: "El −2 encerrado. x = −2."),
            ]),
            Paso(frases: [
                Frase("¿Estará bien? Compruebo: *−2 más 5 son 3*.", [.texto("-2 + 5 = 3", 171, 170, 70, .amarillo), .palomita(171, 270, en: 0.8)], ve: "−2 + 5 = 3, con una palomita."),
            ]),
            Paso(frases: [
                Frase("Ahora, 5 panes para *2 personas*, en partes iguales.", [Trazo.texto("2𝒙 = 5", 171, 110, 76, .amarillo)].fijos, ve: "2x = 5."),
                Frase("5 entre 2 no da entero: *2.5*.", [.texto("𝒙 = 2.5", 171, 230, 76, .amarillo)], ve: "x = 2.5."),
                Frase("Compruebo: ~2 por 2.5 son 5~.", [.texto("2(2.5) = 5", 171, 340, 56, .rosa)], ve: "2 por 2.5 = 5."),
            ]),
            Paso(frases: [
                Frase("Y si reparto *una deuda*, sigue siendo deuda.", [Trazo.texto("2𝒙 = -8", 171, 120, 72), .texto("𝒙 = -4", 171, 220, 76, .amarillo, en: 0.7)].fijos, ve: "2x = −8. Abajo, x = −4."),
                Frase("Compruebo: ~2 por −4 son −8~.", [.texto("2(-4) = -8", 171, 330, 52, .rosa)], ve: "2 por −4 = −8."),
            ]),
            Paso(frases: [
                Frase("Con dos pasos es igual. *Quito 12*: 6 menos 12 es −6.", [Trazo.texto("3𝒙 + 12 = 6", 171, 90, 58), .texto("3𝒙 = -6", 171, 180, 62, .amarillo, en: 0.7)].fijos, ve: "3x + 12 = 6. Abajo, 3x = −6."),
                Frase("Reparto −6 entre 3: ~𝒙 = −2~.", [Trazo.texto("𝒙 = -2", 171, 270, 66, .rosa)].fijos, ve: "x = −2."),
                Frase("Compruebo: 3 por −2 son −6, *más 12, 6*. ¡Sí da!", [.texto("-6 + 12 = 6", 171, 360, 50, .amarillo)], ve: "−6 + 12 = 6."),
            ]),
            Paso(frases: [
                Frase("En *𝒙 + 7 = 4*, ¿cuánto vale 𝒙? Tócalo.", juntar([.texto("𝒙 + 7 = 4", 171, 78, 56, .amarillo)], opciones(["11", "3", "-3"])), ve: "x + 7 = 4. Abajo, 11, 3 y −3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 2, marca: "𝒙",
                              bien: "¡Eso! 4 menos 7 son −3, y −3 más 7 son 4.", casi: "Casi. Es 4 menos 7. ¿Cruzas el cero?")),
            Paso(voz: .estela, frases: [
                Frase("Me salió 𝒙 = −2. Seguro me equivoqué, ¿verdad?", [.texto("𝒙 = -2", 171, 200, 90, .rosa), .texto("¿mal?", 171, 310, 60, en: 0.6)], ve: "x = −2. ¿Mal?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No: *compruébala*. Si da, está bien.", [.texto("-2 + 5 = 3", 171, 130, 66, .amarillo), .palomita(171, 180, .amarillo, en: 0.6)], ve: "−2 + 5 = 3, con una palomita."),
                Frase("Y piensa en la historia: ~no hay 2.5 personas~.", [.texto("2.5 personas", 171, 310, 50, .rosa), .tacha(50, 292, y: 294, .gis, en: 0.6)], ve: "2.5 personas, tachado."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánto vale 𝒙?", tipo: .escribir([Cuenta("𝒙 + 5 = 2, 𝒙 =", -3), Cuenta("𝒙 + 9 = 4, 𝒙 =", -5), Cuenta("𝒙 + 1 = 0, 𝒙 =", -1)]),
                      guia: "Quita de los dos lados, aunque cruces el cero.", casi: "Casi. Es el de la derecha menos el que quitas.", bien: "−3, −5 y −1."),
            Ejercicio(instruccion: "2𝒙 = 7. ¿Cuánto vale 𝒙?", tipo: .elegir(["3", "3.5", "14"], correcta: 1),
                      guia: "7 entre 2. ¿Sale exacto?", casi: "Casi. Comprueba: 2 por tu número debe dar 7.", bien: "2(3.5) = 7."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En 𝒙 + 6 = 2 me salió 𝒙 = 4.", dibujo: nil, error: "Restó al revés: 6 − 2", otras: ["Se le olvidó quitar el 6", "Sumó en vez de restar"],
                arregla: "Ahora arréglalo: 𝒙 + 6 = 2", .escribir([Cuenta("𝒙 =", -4)]), guia: "¡Eso fue! Ahora sí: 2 menos 6.")),
                      guia: "Solo hay un error. Comprueba con el 4.", casi: "Casi. Hizo 6 − 2, y era 2 − 6.", bien: "−4 + 6 = 2. Estela ya no se equivoca."),
            Ejercicio(instruccion: "¿Cuánto vale cada 𝒙? Estas llevan punto", tipo: .escribir([Cuenta("2𝒙 = 3, 𝒙 =", decimal: 1.5), Cuenta("4𝒙 = 10, 𝒙 =", decimal: 2.5), Cuenta("2𝒙 + 1 = 10, 𝒙 =", decimal: 4.5)]),
                      guia: "Divide aunque no salga exacto.", casi: "Casi. Haz la división con punto.", bien: "1.5, 2.5 y 4.5."),
            Ejercicio(instruccion: "¿Cuánto vale cada 𝒙? Salen negativas", tipo: .escribir([Cuenta("2𝒙 = −8, 𝒙 =", -4), Cuenta("5𝒙 = −10, 𝒙 =", -2), Cuenta("3𝒙 + 9 = 0, 𝒙 =", -3)]),
                      guia: "Son los mismos pasos. Cuida los signos.", casi: "Casi. Comprueba: pon tu número en la 𝒙.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.texto("𝒙 + 5 = 3", 88, 48, 34), .texto("𝒙 = -2", 88, 104, 38, .amarillo), .linea("M168 16V128", .rosa), .texto("2𝒙 = 5", 252, 48, 34), .texto("𝒙 = 2.5", 252, 104, 38, .amarillo)],
            descripcion: "x + 5 = 3, x = −2. 2x = 5, x = 2.5.",
            ideas: [.init(titulo: "Puede salir negativa o con punto.", detalle: "𝒙 + 5 = 3: 𝒙 = −2"), .init(titulo: "Compruébala y sabrás.", detalle: "−2 + 5 = 3. ¡Sí da!")],
            errorComun: "Voltear la resta para que no salga negativa."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    private static func opciones(_ textos: [String], tam: Double = 58, x: Double = 112) -> [Trazo] {
        var r: [Trazo] = []
        for (i, t) in textos.enumerated() { r.append(.texto(t, x, 180 + Double(i) * 84, tam, en: 0.5 + Double(i) * 0.2)) }
        return r
    }

    /// Tres montones de 5 fichas.
    private static let montones: [Trazo] = {
        var r: [Trazo] = []
        for i in 0..<3 {
            let x = 40 + Double(i) * 100, t = Double(i) * 0.4
            r += Trazo.bolitas(3, x: x, y: 130, r: 13, paso: 32, .rosa, en: t)
            r += Trazo.bolitas(2, x: x + 16, y: 98, r: 13, paso: 32, .rosa, en: t + 0.2)
        }
        return r
    }()

    /// Un jugo sin precio.
    private static func jugo(x: Double, en inicio: Double) -> [Trazo] {
        [.linea("M\(x) 80h44v70h-44zM\(x + 28) 80L\(x + 36) 58", en: inicio, dura: 0.4), .texto("𝒙", x + 22, 128, 34, .amarillo, en: inicio + 0.3)]
    }
}
